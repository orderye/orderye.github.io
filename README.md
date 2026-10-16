# 我的博客

基于 [Hugo](https://gohugo.io/) + [PaperMod](https://github.com/adityatelange/hugo-PaperMod) 的静态博客。

- 构建工具：Hugo **extended v0.168.0**（PaperMod v8 要求 ≥ v0.146.0）
- 主题：PaperMod（以 git submodule 形式固定在 `themes/PaperMod`）
- 构建产物：`public/`（已被 .gitignore 忽略）

---

## 一、本地开发

### 1. 安装 Hugo

```bash
brew install hugo          # macOS，推荐
hugo version               # 需要带 +extended
```

本机已经下载了一份免安装的 Hugo 到 `.tools/pkg/Payload/hugo`（该目录不纳入版本控制），
直接用它也行：

```bash
.tools/pkg/Payload/hugo version
```

### 2. 启动本地预览

```bash
./dev.sh                   # 等价于 hugo server -D
```

打开 <http://localhost:1313> 。修改文件会自动热重载，`-D` 表示连草稿一起预览。

### 3. 手动构建

```bash
hugo --gc --minify         # 产物输出到 public/
```

---

## 二、目录结构

```text
.
├── hugo.yaml                  # 站点配置（改这里）
├── archetypes/
│   ├── default.md             # 新建页面的模板
│   └── posts.md               # 新建文章的模板（带 tags/categories）
├── content/
│   ├── posts/                 # 所有文章
│   ├── about.md               # 关于页
│   ├── archives.md            # 归档页（layout: archives）
│   └── search.md              # 搜索页（layout: search）
├── assets/css/extended/       # 自定义 CSS，会自动追加到主题样式之后
├── static/                    # 原样拷贝到站点根目录（图片、favicon）
├── themes/PaperMod/           # 主题（git submodule，勿直接改）
└── .github/workflows/hugo.yml # GitHub Pages 自动部署
```

---

## 三、部署前必改的三处

| 位置 | 当前值 | 改成 |
| --- | --- | --- |
| `hugo.yaml` → `baseURL` | `https://example.com/` | 你的域名，或 `https://<用户名>.github.io/<仓库名>/` |
| `hugo.yaml` → `params.author` / `socialIcons` | 占位值 | 你的名字和社交链接 |
| `hugo.yaml` → `params.editPost.URL` | `.../USERNAME/REPO/...` | 你的仓库地址（不想显示"建议修改"就删掉整个 editPost 块） |

> `baseURL` 必须是最终访问域名且用 `https`，否则 sitemap、RSS 和 OG 标签里的链接会不对。
> 用 GitHub Actions 部署时 workflow 会自动传 `--baseURL`，可以不改也能跑通。

---

## 四、写一篇新文章

```bash
hugo new content posts/my-post.md
```

生成的 front matter 里把 `draft: true` 改成 `false` 才会发布。

常用字段：

```yaml
---
title: "标题"
date: 2026-10-16T10:00:00+08:00
draft: false
tags: ["hugo"]
categories: ["博客建设"]
series: ["系列名"]          # 可选，系列文章
summary: "列表页显示的摘要"
ShowToc: true               # 该文是否显示目录
cover:
  image: "images/cover.png" # 放在 static/images/ 下
  alt: "封面说明"
  caption: "图注"
---
```

---

## 五、部署方案

### 方案 A：GitHub Pages（已内置，推荐）

仓库里已经有 `.github/workflows/hugo.yml`，推到 GitHub 后：

1. 新建仓库并把代码推上去（分支名必须是 `main`，见 workflow 里的 `branches: [main]`）。
2. 仓库 **Settings → Pages → Build and deployment → Source** 选择 **GitHub Actions**。
3. 之后每次 `git push` 都会自动构建并发布。

访问地址：`https://<用户名>.github.io/<仓库名>/`

> ⚠️ 两个常见坑：
> 1. **workflow 文件推不上去**：OAuth token 需要 `workflow` 这个 scope。
>    报错形如 `refusing to allow an OAuth App to create or update workflow`，
>    执行 `gh auth refresh -h github.com -s workflow` 或改用 SSH / Personal Access Token 推送。
> 2. **主题目录是空的**：workflow 里已加 `submodules: recursive`，只要 `.gitmodules` 和
>    submodule 的 commit 一起推上去了就没事。别人 clone 后要跑
>    `git submodule update --init --recursive`。

### 方案 B：Cloudflare Pages / Netlify / Vercel

以 Cloudflare Pages 为例，连接仓库后填：

| 项 | 值 |
| --- | --- |
| 构建命令 | `hugo --gc --minify` |
| 输出目录 | `public` |
| 环境变量 | `HUGO_VERSION = 0.168.0` |

注意同样要 clone submodule（Cloudflare/Netlify 默认会 clone submodule；Netlify 需确认
`git submodule` 设置已开启）。

### 方案 C：完全手动 / 任意静态托管

```bash
hugo --gc --minify --baseURL "https://你的域名/"
```

把生成的 `public/` 整个目录丢到任意静态服务器或对象存储（Nginx、COS、OSS、S3、
GitHub Pages 的 `gh-pages` 分支……）即可，不需要服务器端运行时。

---

## 六、更新主题

```bash
git submodule update --remote --merge themes/PaperMod
git add themes/PaperMod
git commit -m "chore: update PaperMod"
```

---

## 七、备注

- 本仓库构建时 Hugo 会输出两条来自主题模板的 deprecation 警告
  （`.Language.LanguageCode` / `.Language.LanguageDirection`），属于 PaperMod 尚未跟进
  Hugo v0.158 的改名，不影响构建结果，等上游修复即可。
- 站内搜索是纯前端的 Fuse.js，依赖首页输出的 `index.json`（已在 `hugo.yaml` 的
  `outputs.home` 里配置）。
- 想要英文版：在 `hugo.yaml` 里加 `languages.en` 并给内容配 `.en.md` 译文，
  PaperMod 会自动出现语言切换器。
