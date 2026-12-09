---
title: "开张：这个博客要记什么"
date: 2026-12-09
draft: false
summary: "把这个博客的定位、写作方式和目录结构说清楚，也给以后翻旧账的自己留一份使用说明。"
tags: ["说明"]
categories: ["杂记"]
math: true
cover:
  image: "cover.png"
  alt: "博客封面"
  caption: "封面图就放在和 markdown 同一个目录里"
---

## 这里放什么

按课程和主题分，目前打算长期更新的有三块：

- **机器学习**：模型推导、训练踩坑、实验对比
- **云操作系统**：昇腾、虚拟化、MindIE 这类实验的过程记录
- **计算理论**：证明题和形式化语言的梳理

笔记以「以后自己能看懂」为标准来写，所以过程、命令、报错原文都会留。

## 排版能力速查

**代码块**带复制按钮和高亮：

```python
def softmax(x):
    x = x - x.max(axis=-1, keepdims=True)   # 数值稳定
    e = np.exp(x)
    return e / e.sum(axis=-1, keepdims=True)
```

**数学公式**（文章 front matter 写 `math: true` 才会加载 KaTeX）：

$$
\mathrm{softmax}(z_i) = \frac{e^{z_i}}{\sum_j e^{z_j}}
$$

行内公式也支持，比如 $L = -\sum_i y_i \log p_i$。

**表格**：

| 实验 | 内容 | 状态 |
|---|---|---|
| 实验五 | libvirt + BitNet b1.58 | 已完成 |
| 实验六 | vNPU + MindIE + Qwen | 已完成 |

**提示块**（直接写 HTML 即可）：

> 引用块适合放结论或原文摘录。