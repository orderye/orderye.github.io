# 拾光集

基于 [AstroPaper](https://github.com/satnaing/astro-paper) 搭建的中文个人博客，托管于 GitHub Pages。

线上地址：https://orderye.github.io/

## 常用命令

| 命令 | 说明 |
| --- | --- |
| `pnpm install` | 安装依赖 |
| `pnpm dev` | 启动本地开发服务器 |
| `pnpm build` | 类型检查并构建静态站点及 Pagefind 搜索索引 |
| `pnpm preview` | 本地预览构建产物 |
| `pnpm lint` | 运行 ESLint 检查 |

## 发布文章

在 `src/content/posts/` 下新建 `.md` 或 `.mdx` 文件，填写 Frontmatter 后提交并推送到 `main` 分支，GitHub Actions 会自动部署到 GitHub Pages。

## 主要配置

- 站点信息与社交链接：`astro-paper.config.ts`
- 界面文案翻译：`src/i18n/lang/zh-CN.ts`
- 关于页面：`src/content/pages/about.md`
