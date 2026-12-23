---
title: "如何自定义博客与发布新文章"
description: "记录修改站点配置、添加文章和部署上线的基本流程。"
pubDatetime: 2026-12-20T09:00:00+08:00
tags: ["Astro", "博客"]
draft: false
---

## 修改站点信息

站点标题、简介、语言、时区和社交链接统一配置在根目录的 `astro-paper.config.ts` 中，保存后重新构建即可生效。

## 发布新文章

在 `src/content/posts/` 目录下新建 `.md` 或 `.mdx` 文件，并在文件头部填写 Frontmatter：

```yaml
---
title: "文章标题"
description: "文章摘要"
pubDatetime: 2026-12-23T12:00:00+08:00
tags: ["标签一", "标签二"]
featured: false
draft: false
---
```

将 `draft` 设为 `true` 可以暂时隐藏文章。提交并推送到 GitHub 的 `main` 分支后，GitHub Actions 会自动构建并发布到线上。

## 本地预览

```bash
pnpm install
pnpm dev
```

构建完整静态站点（含搜索索引）使用 `pnpm build`。
