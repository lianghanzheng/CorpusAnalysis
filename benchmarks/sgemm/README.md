# SGEMM 干预等级性能天梯

单核 SGEMM 在 4 个编译器干预等级（L0–L3）下的性能实验。共 8 个实现，
**15 种编译配置（3 编译器 × 5 配置）**，9 组问题规模。输出按编译器分面的
天梯图。

## 快速开始

```bash
# 1. 配置
cp config.mk.example config.mk
# 编辑 config.mk，确认 MCPU 和 OPENBLAS_ROOT 正确

# 2. 运行全部基准（15 编译配置 × 4 层级，约 30–60 分钟）
python3 run_ladder.py -o ladder.csv

# 3. 绘图
python3 plot_ladder.py ladder.csv -o sgemm_ladder.png
```

如果仓库中已有 `ladder.csv`，可跳过第 2 步直接绘图。

## 目录结构

```
benchmarks/sgemm/
├── config.mk / config.mk.example  # 共享编译配置
├── run_ladder.py                  # 一键编译+运行 → ladder.csv
├── plot_ladder.py                 # 按编译器分面的天梯图 → sgemm_ladder.png
├── plot_scaling.py                # 缩放折线图 1×3 → sgemm_scaling.png（旧 3 配置数据）
├── L0/  L1/  L2/  L3/            # 各层级 bench_sgemm.c + Makefile
└── ladder.csv                     # 预生成数据（如有）
```

## 8 个实现

| 标识 | 说明 | 源码 |
|------|------|------|
| L0a | polybench naive | `corpus/compiler/sources/L0/3_full_kernel/` |
| L0b | openblas fallback | 同上 |
| L1a | netlib axpy | `corpus/compiler/sources/L1/3_full_kernel/` |
| L1b | blocked no-pack | 同上 |
| L1c | blocked goto | 同上 |
| L2 | blis 8×12 driver | `corpus/compiler/sources/L2/3_full_kernel/` |
| L3a | blocked 8×8 | `corpus/compiler/sources/L3/3_full_kernel/` |
| L3b | blocked 6×16 | 同上 |

## 15 种编译配置

`run_ladder.py` 对以下 3 个编译器、5 种优化配置做全量测试：

| 编译器 | O0 | O2 | O2 (novec) | O3 fast | O3 fast (novec) |
|---|---|---|---|---|---|
| Apple Clang | `-O0` | `-O2` | `-O2 -fno-vectorize` | `-O3 -ffast-math` | `-O3 -ffast-math -fno-vectorize` |
| LLVM 22 | `-O0` | `-O2` | `-O2 -fno-vectorize` | `-O3 -ffast-math` | `-O3 -ffast-math -fno-vectorize` |
| GCC 16 | `-O0` | `-O2` | `-O2 -fno-tree-vectorize` | `-O3 -ffast-math` | `-O3 -ffast-math -fno-tree-vectorize` |

所有配置统一使用 `-mcpu=apple-m4`（可在 `config.mk` 中通过 `MCPU` 覆盖）。
`-ffast-math` 仅出现在 O3 配置；O0/O2 不启用。
未安装的编译器会被自动跳过。

## 依赖

- **OpenBLAS** — 用于数值验证
- **Python 3** + `matplotlib pandas numpy`
- **编译器**（至少一个即可）：
  - 系统 `clang`（Apple Clang）
  - `/opt/llvm22/bin/clang`（LLVM 22，可选）
  - `gcc-16` / `g++-16`（GCC 16，可选）

## 输出

`ladder.csv` 格式：
`compiler,compiler_label,config,config_label,level,impl,M,N,K,iters,sec,gflops,status`

测试规模 M=N=K：64, 96, 128, 192, 256, 384, 512, 768, 1024。
每个实现先以 OpenBLAS 验证正确性（max error < 1e-3），验证失败不输出。

天梯图取所有 9 个实现（含 `reference_openblas` 基线）在所有 `(compiler, config)`
组合下均有数据的最大尺寸，按编译器分为 3 张子图，每张图展示 5 种配置的天梯对比。

## 单独运行

```bash
make -C L2 all && OPENBLAS_NUM_THREADS=1 ./L2/bench_sgemm_l2
```

L3 另含独立对比实验（含 BLIS/ACL），见 `L3/README.md`。
