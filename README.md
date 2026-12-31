# rf-gpt-anti-ai

**简体中文** · [English](README.en.md) · [15 个图解案例](skills/rf-gpt-anti-ai/references/cases.md) · [MIT](LICENSE) · [v1.0.0](CHANGELOG.md) · [贡献指南](CONTRIBUTING.md)

一个给 Codex 等编程助手用的界面审查 Skill。把截图、页面或组件交给它，让它指出具体哪里看着别扭、怎么改、改完怎样确认。名字里的「反 AI」指的是打磨生成界面里反复出现的设计问题。它不判断作品是否由 AI 生成。

## 先看一个例子

文章目录里，第二项是当前章节，鼠标正停在第三项上。两块底色连在一起时，很难一眼看清点下去会跳到哪一节。

![案例 15 示意图。左侧两行底色相连，右侧保留按钮高度，在两行之间留出 6 像素。](skills/rf-gpt-anti-ai/references/images/15.svg)

> $rf-gpt-anti-ai 当前章节和鼠标悬停的章节看起来粘在一起了。请按案例 13 和 15 修复，保留原来的点击区域和层级缩进。

给按钮加内边距，底色也会跟着变大。案例 15 把间距加在两个相邻按钮之间，只需改一条规则。

```css
#readingOutline button + button {
  margin-block-start: 6px;
}
```

选中第二项，用鼠标和 Tab 键分别移到相邻项。两块底色之间应始终看得见容器底色。再用窄屏和长标题复测，确认换行后缩进不变、焦点轮廓完整。6px 是这张示意图的取值，实际项目优先沿用自己的间距规范。

## 安装

### 1. 自然语言安装（推荐）

在目标项目里打开 Codex 或 Claude Code，直接发送下面这句话。仓库目前为私有，运行助手的环境需要有 GitHub 仓库读取权限。

> 请从 https://github.com/wangruofeng/rf-gpt-anti-ai 安装 `rf-gpt-anti-ai` 到当前项目，保留已有的同名技能。安装后检查能否读取 `SKILL.md`，告诉我怎么调用。

### 2. 使用 skills CLI

在目标项目根目录运行 [skills CLI](https://github.com/vercel-labs/skills)。需要 Git、Node.js、npx 和已授权的 Git 凭据。先查看列表，再任选一种安装范围。确认没有同名冲突后再使用 `-y` 跳过确认。

```sh
# 查看可用技能
npx skills add wangruofeng/rf-gpt-anti-ai --list

# 当前项目，Codex
npx skills add wangruofeng/rf-gpt-anti-ai -a codex -y

# 全局，Claude Code
npx skills add wangruofeng/rf-gpt-anti-ai -g -a claude-code -y
```

`-g` 表示所有项目可用。按需将 `-a` 后的值换成 `codex` 或 `claude-code`。重新打开会话，在 Codex 输入 `$rf-gpt-anti-ai`，或在 Claude Code 输入 `/rf-gpt-anti-ai`。

### 3. 从本地源码安装

已有仓库副本时，直接进入仓库根目录。

```sh
git clone https://github.com/wangruofeng/rf-gpt-anti-ai.git
cd rf-gpt-anti-ai
```

安装包包含技能入口、中英文案例库和 15 张 SVG 对照图，无需运行时依赖。

**macOS / Linux**　把示例路径换成要审查的项目根目录。脚本仅复制本地文件，遇到同名目录或软链接会停止。

```sh
sh install.sh "/path/to/your-project"
```

**手动安装**　把 [skills/rf-gpt-anti-ai](skills/rf-gpt-anti-ai/) 整个目录复制到目标项目的 `.agents/skills/` 下。Claude Code 用户可将同一目录放入项目的 `.claude/skills/`。保留以下结构。

```text
rf-gpt-anti-ai/
├── SKILL.md
└── references/
    ├── cases.md
    ├── cases.en.md
    └── images/  (01.svg … 15.svg)
```

在目标项目重新开启会话。在 Codex 中输入 `$rf-gpt-anti-ai` 并附上任务。也可以直接让助手读取 [SKILL.md](skills/rf-gpt-anti-ai/SKILL.md) 和案例库。已有同名全局技能时，建议只在测试项目里试用，并明确指定项目内的文件路径。

升级前先比较本地改动，确认后再手动替换技能目录。卸载时只移除本次复制的技能目录。

## 三种用法

### 只看截图，先不改代码

> $rf-gpt-anti-ai 看这张筛选面板截图。指出搜索框焦点、展开箭头和选项间距的问题。把截图能确认的现象和需要操作页面才能确认的行为分开写。

### 复现问题，再做最小修改

> $rf-gpt-anti-ai 打开本地筛选页，滚到多选列表中间，连续选三项，再按 Esc。若滚动位置跳回顶部或浮层一次全关，修复后按原路径复测。不要改无关样式。

### 检查缓存命中时的闪烁

> $rf-gpt-anti-ai 按案例 14 分别测试首次打开、缓存重访和连续切换文章。记录骨架屏出现次数，确认已加载的图片没有先消失再出现。

实际交互测试需要助手能访问页面并使用浏览器工具。只有截图时，像素值和键盘行为都需要另行验证。

## 案例索引

| 编号 | 审查重点 |
| --- | --- |
| 01–03 | 下拉箭头、方向提示、分割线 |
| 04–06 | 搜索框焦点、单选与多选、嵌套浮层 |
| 07–09 | 对号、拖动误选、图标语义 |
| 10–12 | 跨页导航、主题一致性、相邻选项 |
| 13–15 | 控件背景间距、骨架屏与图片过渡、目录高亮 |

要追加案例，请在[案例库](skills/rf-gpt-anti-ai/references/cases.md)末尾接着编号，写清场景、可观察的问题、改法和验收步骤，并同步更新入口索引与两份 README。示例请使用自有或已获授权、已去除隐私信息的素材。

## 许可证

安装脚本会为每个技能复制一份 MIT 许可证。手动安装或再次分发时，请将[许可证](LICENSE)一并放入各技能目录。

[MIT License](LICENSE) · © 2026 wangruofeng
