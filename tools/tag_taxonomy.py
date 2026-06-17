#!/usr/bin/env python3
"""
设计：纯语料句标签抽象和工具层，不包含业务逻辑。
"""

from dataclasses import dataclass, field
from pathlib import Path
from typing import Dict, List, Optional

import yaml

@dataclass(slots=True)
class TagNode:
    """标签树节点，封装层级关系与元数据"""
    name: str
    parent: Optional["TagNode"] = None
    description: str = ""
    examples: List[str] = field(default_factory=list)
    children: List["TagNode"] = field(default_factory=list, repr=False)

    # ---------- 层级查询 ----------
    def is_a(self, other_name: str) -> bool:
        """判断当前标签是否属于 other_name 的后代（含自身）。"""
        node = self
        while node is not None:
            if node.name == other_name:
                return True
            node = node.parent
        return False

    @property
    def ancestors(self) -> List["TagNode"]:
        """从根节点到自身的路径列表（含自身）。"""
        path = []
        node = self
        while node is not None:
            path.append(node)
            node = node.parent
        return list(reversed(path))

    @property
    def coarse(self) -> "TagNode":
        """返回粗粒度祖先（第一级根节点）。"""
        return self.ancestors[0] if self.ancestors else self

    @property
    def depth(self) -> int:
        """层级深度，根节点为 0。"""
        return len(self.ancestors) - 1

    @property
    def is_leaf(self) -> bool:
        return not self.children

    # ---------- 便捷比较 ----------
    def __hash__(self) -> int:
        return hash(self.name)

    def __eq__(self, other: object) -> bool:
        if isinstance(other, str):
            return self.name == other
        return isinstance(other, TagNode) and self.name == other.name


class TagTaxonomy:
    """TagNode树形容器，提供注册与全局查询接口。"""

    def __init__(self) -> None:
        self._nodes: Dict[str, TagNode] = {}

    def register(
        self,
        name: str,
        parent_name: Optional[str] = None,
        description: str = "",
        examples: Optional[List[str]] = None,
    ) -> TagNode:
        """注册新标签，自动建立父子双向链接。"""
        parent = None
        if parent_name is not None:
            if parent_name not in self._nodes:
                raise KeyError(f"Parent tag '{parent_name}' not found")
            parent = self._nodes[parent_name]
        node = TagNode(
            name=name,
            parent=parent,
            description=description,
            examples=examples or [],
        )
        self._nodes[name] = node
        if parent is not None:
            parent.children.append(node)
        return node

    def __contains__(self, name: str) -> bool:
        return name in self._nodes

    def find(self, name: str) -> TagNode:
        if name not in self._nodes:
            raise KeyError(f"Unknown tag: {name}")
        return self._nodes[name]

    def leaves_under(self, coarse_name: str) -> List[TagNode]:
        """获取某粗粒度标签下的所有叶子节点。"""
        root = self.find(coarse_name)
        leaves: List[TagNode] = []

        def dfs(node: TagNode) -> None:
            if not node.children:
                leaves.append(node)
            for child in node.children:
                dfs(child)

        dfs(root)
        return leaves

    def all_tags(self) -> List[str]:
        return list(self._nodes.keys())

    @property
    def all_coarse(self) -> List[str]:
        return [n.name for n in self._nodes.values() if n.depth == 0]

    def subtree_tags(self, root_name: str) -> List[str]:
        """获取以 root_name 为根的子树中所有标签名（含自身）。"""
        root = self.find(root_name)
        result: List[str] = []

        def dfs(node: TagNode) -> None:
            result.append(node.name)
            for child in node.children:
                dfs(child)

        dfs(root)
        return result


# ============================================================
# helpers函数：从 YAML 加载标签体系
# ============================================================

def _build_taxonomy(raw_taxonomy: dict) -> TagTaxonomy:
    """递归解析 YAML taxonomy 定义，构建 TagTaxonomy 实例。"""
    tax = TagTaxonomy()

    def _register(name: str, info: dict, parent: Optional[str] = None) -> None:
        desc = info.get("description", "")
        examples = info.get("examples", [])
        tax.register(name, parent_name=parent, description=desc, examples=examples)
        for child_name, child_info in info.get("children", {}).items():
            _register(child_name, child_info, parent=name)

    for root_name, root_info in raw_taxonomy.items():
        _register(root_name, root_info)
    return tax


_DEF_PATH = Path(__file__).parent / "data" / "ARMv8.yaml"

with open(_DEF_PATH, encoding="utf-8") as _f:
    _RAW = yaml.safe_load(_f)

TAXONOMY = _build_taxonomy(_RAW["taxonomy"])
FINE_MAP: Dict[str, str] = _RAW["fine_map"]


# ============================================================
# 聚合与查询工具
# ============================================================

def coarse_tag(fine_tag: str) -> str:
    """将细粒度标签归约为粗粒度标签（第一级根节点）。"""
    return TAXONOMY.find(fine_tag).coarse.name


def second_level_tag(fine_tag: str) -> str:
    """将细粒度标签归约为二级标签（深度为 1 的祖先节点）。

    例如：
      ARITH.VEC.FP    -> ARITH.VEC
      ARITH.SCALAR.INT -> ARITH.SCALAR
      CTRL.DIRECT     -> CTRL.DIRECT（自身已是二级）
    """
    node = TAXONOMY.find(fine_tag)
    ancestors = node.ancestors
    # ancestors[0] 是 coarse，ancestors[1] 是二级；如果不足两层则返回自身
    return ancestors[1].name if len(ancestors) >= 2 else ancestors[0].name


def tag_info(fine_tag: str) -> TagNode:
    """获取标签节点的完整元数据与层级信息。"""
    return TAXONOMY.find(fine_tag)


def is_under(tag_str: str, ancestor_name: str) -> bool:
    """判断 tag_str 是否属于 ancestor_name 的子树（含自身）。"""
    if ancestor_name not in TAXONOMY:
        raise KeyError(f"Unknown ancestor tag: {ancestor_name}")
    return TAXONOMY.find(tag_str).is_a(ancestor_name)


def leaves_of(coarse_name: str) -> List[str]:
    """返回某粗粒度类别下的所有叶子标签名。"""
    return [n.name for n in TAXONOMY.leaves_under(coarse_name)]


def subtree_of(root_name: str) -> List[str]:
    """返回以 root_name 为根的子树中所有标签名（含自身）。"""
    return TAXONOMY.subtree_tags(root_name)
