---
title: "用 Hugo + PaperMod 搭建我的博客"
date: 2026-10-16T22:47:30+0800
draft: false
tags: ["hugo", "papermod"]
categories: ["博客建设"]
summary: "记录从零搭建一个静态博客的全过程：安装 Hugo、套用 PaperMod 主题、写配置、部署上线。"
ShowToc: true
---

## 为什么选 Hugo

Hugo 是目前构建速度最快的静态站点生成器之一，单文件二进制、零依赖，
一篇几千字文章的渲染时间在毫秒级。

配合 PaperMod 主题，可以得到：

| 能力 | 说明 |
| --- | --- |
| 资源管线 | 自动指纹、打包、压缩 CSS/JS |
| 三种首页 | Regular / Home-Info / Profile |
| 明暗主题 | 跟随系统 + 手动切换 |
| 本地搜索 | 基于 Fuse.js，纯前端 |
| SEO | Open Graph、Twitter Card、Schema.org |

## 目录结构

```text
.
├── hugo.yaml              # 站点配置
├── archetypes/            # 新建文章的模板
├── content/
│   ├── posts/             # 文章
│   ├── about.md
│   ├── archives.md
│   └── search.md
├── assets/css/extended/   # 自定义样式（会被自动合并）
├── static/                # 原样拷贝的文件（图片、favicon 等）
└── themes/PaperMod/       # 主题（git submodule）
```

## 写一篇新文章

```bash
hugo new content posts/my-new-post.md
```

然后把 front matter 里的 `draft: true` 改成 `false` 即可发布。

## 本地预览

```bash
hugo server -D
```

打开 http://localhost:1313 ，改文件会自动热重载。

## 下一步

把 `baseURL` 换成自己的域名，推到 GitHub，用 Actions 自动发布到 GitHub Pages。
