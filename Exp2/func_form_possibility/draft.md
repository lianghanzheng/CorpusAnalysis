功能模式的选取通常依赖专家的经验。得益于SGEMM程序拥有悠久的开发历史，已经有大量的指令模式被总结为论文或者研究报告，并公开可供检索。本文从已有的论文或者报告中选取了7个3-gram模式，见表4-1。
表4.1 本文选取的3-gram功能模式及其来源

模式	中心标签	3-gram模式	工程解释
COMPUTE_BURST	ARITH.VEC.FP	VFP→VFP→VFP	密集向量浮点计算（Wu et al., 2024; Su et al., 2017）
LOAD_COMPUTE	ARITH.VEC.FP	LDV→VFP→VFP	加载后转入密集计算（Wu et al., 2024; Su et al., 2017）
COMPUTE_STORE	ARITH.VEC.FP	VFP→VFP→STV	密集计算以存储结束（Hari et al., 2026）
FULL_PIPEINE	ARITH.VEC.FP	LDV→VFP→STV	典型的流水线序列（Xu et al., 2023）
DOUBLE_BUFFER	MEM.LD.VEC	VFP→LDV→VFP	在迭代中穿插一次加载（Wu et al., 2024; Su et al., 2017）
SPILL_RELOAD	MEM.LD.SCALAR	STS→LDS→LDS	标量寄存器溢出（Su et al., 2017）
LOOP_INC	CMP.INT	INT→CMP→BR	循环索引更新（Su et al., 2017）

然而，3-gram并非包含了所有有意义的功能模式。在OpenBLAS中，从加载指令到存储指令之间可能会插入100条以上的指令，其中包含多种模式的组合，并非简单的FULL_PIPELINE模式就能够描述；同理，真实的双缓冲模式中可能也会出现不止一条算术指令，因为一个迭代步内可能存在多个计算，这同样超出了现有DOUBLE_BUFFER的描述范畴。
根据对OpenBLAS手写汇编微内核的实证研究（见`temp_form_function_demo/pipeline_length.py`），LD→ST距离的P50在8×8内核中为9条指令、在4×4内核中为7条指令，综合约为6–9条；VFP burst长度的P50为2、P90为8，LD→ST跨度内的VFP数量P50为4。为覆盖典型的完整软件流水线，选择n=11（≈P50 LD→ST跨度+两侧各1条上下文）作为FULL_PIPELINE_LONG的观测窗口；为覆盖较长计算burst，选择n=9（≈P50 VFP burst+两侧上下文）作为扩展COMPUTE_BURST的窗口。因此额外补充两种模式：扩展FULL_PIPELINE的长窗口版本和扩展DOUBLE_BUFFER的宽窗口版本，见表4-2。

表4.2 基于OpenBLAS实证测量的扩展功能模式

| 模式 | 中心标签 | n-gram窗口 | 判定条件 | 工程解释 |
|------|----------|-----------|----------|----------|
| FULL_PIPELINE_LONG | ARITH.VEC.FP | n=11 | 中心位置为ARITH.VEC.FP，左侧5个位置内出现MEM.LD.VEC，右侧5个位置内出现MEM.ST.VEC | 覆盖典型完整LD→ST软件流水线（P50≈9，加两侧上下文） |
| DOUBLE_BUFFER_WIDE | MEM.LD.VEC | n=11 | 中心位置为MEM.LD.VEC，左侧5个位置内出现ARITH.VEC.FP，右侧5个位置内出现ARITH.VEC.FP | 加载指令被计算burst包围，表示迭代间数据预取 |

上述扩展模式的判定逻辑直接来自对OpenBLAS手写汇编微内核的静态测量。具体而言，OpenBLAS 8×8 NEON微内核中LD→ST距离的P50为9条指令，P90为70条指令；VFP burst长度的P50为2、P90为8。因此，n=11的窗口足以覆盖典型（P50）的完整LD→ST跨度，而n=9的窗口可覆盖P90附近的连续VFP burst。若需严格区分跨两轮迭代的真双缓冲，则需要n≥22的窗口（2×P50+4），当前实验以n=11作为可操作的近似。

表4-1中的LOOP_INC模式在3-gram下未被成功捕获（P≈0），原因在于循环索引更新（INT→CMP→BR）通常被循环体指令分隔，不构成相邻三元组。该模式需要n≥5或基本块级别的分析才能有效检测，本研究暂不将其纳入核心统计，仅作为方法局限说明。

需要强调的是，3-gram版本的FULL_PIPELINE和DOUBLE_BUFFER不应被理解为独立的“特征维度”，而应视为同一条软件流水线的不同切片：LOAD_COMPUTE和COMPUTE_STORE分别对应流水线的首尾端点，COMPUTE_BURST对应中间密集计算段，FULL_PIPELINE_LONG对应完整跨度，DOUBLE_BUFFER_WIDE则对应计算段中插入的下一次迭代加载。这种层级关系将在后续收敛分析中一并考虑。