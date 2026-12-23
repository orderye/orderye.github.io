---
title: "Markdown 写作与排版指南"
description: "介绍本站文章常用的 Markdown 语法、代码块、表格与提示框写法。"
pubDatetime: 2026-12-22T10:30:00+08:00
featured: true
tags: ["Markdown", "写作"]
draft: false
---

本文演示博客常用的排版元素，方便后续写文章时参考。

## 代码块

支持语法高亮和一键复制：

```ts
export function greet(name: string): string {
  return `你好，${name}！`;
}

console.log(greet("拾光集"));
```

## 提示框

> [!NOTE]
> 这是一个提示块（Callout），适合放置补充说明。

> [!WARNING]
> 这是一个警告块，适合提醒读者注意风险。

## 表格

| 语法 | 用途 | 示例 |
| --- | --- | --- |
| `**粗体**` | 强调重点 | **粗体** |
| `[链接](url)` | 插入超链接 | [Astro](https://astro.build) |
| `# 标签` | 行内代码 | `pnpm run build` |

## 列表与引用

1. 有序列表第一项
2. 有序列表第二项

> 平实客观地记录，持续地积累。
