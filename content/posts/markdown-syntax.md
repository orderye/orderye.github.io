---
title: "Markdown 写作速查"
date: 2026-10-10T10:00:00+08:00
draft: false
tags: ["markdown", "写作"]
categories: ["博客建设"]
summary: "PaperMod 下常用的排版元素示例：标题、列表、引用、表格、代码块与图片。"
ShowToc: true
---

## 文本

**加粗**、*斜体*、~~删除线~~、`行内代码`、[链接](https://gohugo.io/)。

## 列表

1. 有序列表项
2. 第二项
   - 嵌套无序列表
   - 再来一项

## 引用

> 简洁是可靠性的前提。
>
> —— Edsger W. Dijkstra

## 代码块

```go
func main() {
    fmt.Println("Hello, PaperMod!")
}
```

## 表格

| 参数 | 默认值 | 作用 |
| --- | --- | --- |
| `ShowToc` | false | 是否显示文章目录 |
| `ShowReadingTime` | true | 预计阅读时长 |
| `ShowPostNavLinks` | true | 上一篇 / 下一篇 |
| `defaultTheme` | auto | light / dark / auto |

## 图片

把图片放进 `static/images/`，然后：

```markdown
![说明文字](/images/example.png)
```

## 文章头部常用字段

```yaml
---
title: "标题"
date: 2026-10-10T10:00:00+08:00
draft: false
tags: ["tag1", "tag2"]
categories: ["分类"]
series: ["系列名"]
summary: "列表页显示的摘要"
ShowToc: true
cover:
  image: "images/cover.png"
  alt: "封面"
  caption: "图注"
---
```
