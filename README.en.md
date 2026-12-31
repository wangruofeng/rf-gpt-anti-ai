# rf-gpt-anti-ai

[简体中文](README.md) · **English** · [15 illustrated cases](skills/rf-gpt-anti-ai/references/cases.en.md) · [MIT](LICENSE) · [v1.0.0](CHANGELOG.md) · [Contributing](CONTRIBUTING.md)

A UI review skill for coding agents such as Codex. Give it a screenshot, a page, or a component to get a specific finding, a suggested fix, and a way to verify the result. The name refers to recurring design problems in generated interfaces. The skill does not detect AI authorship.

## Start with a concrete example

In this article outline, the second row marks the current section. The pointer is over the third. When the two backgrounds touch, it is hard to tell which section a click will open.

![Case 15. The highlights touch on the left. A 6 px gap separates them on the right without shrinking either button.](skills/rf-gpt-anti-ai/references/images/15.svg)

> $rf-gpt-anti-ai The current and hovered sections blend together. Apply cases 13 and 15. Preserve the click targets and indentation.

Extra padding also extends the background. In case 15, adding space between adjacent buttons fixes the problem with a single rule.

```css
#readingOutline button + button {
  margin-block-start: 6px;
}
```

Select the second row. Hover over its neighbors, then use Tab to focus them. Check that the container background stays visible between highlights. Repeat on a narrow screen with wrapping titles and verify indentation and focus rings. The 6 px gap fits this example. Use the spacing scale of your own design system.

## Install

### 1. Ask your assistant (recommended)

Open your project in Codex or Claude Code and send this prompt. The assistant needs read access to this private GitHub repository.

> Install `rf-gpt-anti-ai` from https://github.com/wangruofeng/rf-gpt-anti-ai in this project only. Keep any existing copy intact. Check that you can read `SKILL.md` and show me how to invoke the skill.

### 2. Use the skills CLI

Run the [skills CLI](https://github.com/vercel-labs/skills) from your project root with Git, Node.js, npx and authorized Git credentials. List the skills, then choose one installation scope. Check for name conflicts before using `-y` to skip confirmation.

```sh
# List available skills
npx skills add wangruofeng/rf-gpt-anti-ai --list

# Current project, Codex
npx skills add wangruofeng/rf-gpt-anti-ai -a codex -y

# Global, Claude Code
npx skills add wangruofeng/rf-gpt-anti-ai -g -a claude-code -y
```

Use `-g` for all projects. Set `-a` to `codex` or `claude-code`. Start a new session and type `$rf-gpt-anti-ai` in Codex or `/rf-gpt-anti-ai` in Claude Code.

### 3. Install from source

If you already have a checkout, open its root directory.

```sh
git clone https://github.com/wangruofeng/rf-gpt-anti-ai.git
cd rf-gpt-anti-ai
```

The package includes a Chinese skill entry point, an English and Chinese case library, and 15 shared SVG diagrams. No runtime dependencies are required. Ask for a review in English to use the English library.

**macOS / Linux** — Replace the example path with the root of the project you want to review. The script copies local files only. It stops if the destination already exists or the skills directory is a symlink.

```sh
sh install.sh "/path/to/your-project"
```

**Manual installation** — Copy the entire [skills/rf-gpt-anti-ai](skills/rf-gpt-anti-ai/) directory into `.agents/skills/` in the target project. For Claude Code, use the project's `.claude/skills/` directory. Keep this layout.

```text
rf-gpt-anti-ai/
├── SKILL.md
└── references/
    ├── cases.md
    ├── cases.en.md
    └── images/  (01.svg … 15.svg)
```

Start a fresh session in the target project. In Codex, type `$rf-gpt-anti-ai` followed by your request. You can also ask your agent to read [SKILL.md](skills/rf-gpt-anti-ai/SKILL.md) and its case library directly. If you already have a global copy, use a test project and point the agent to the project-local files explicitly.

To update, compare your local changes before manually replacing the installed folder. To uninstall, remove only the skill directory you copied.

## Three prompts to try

### Review a screenshot without editing code

> $rf-gpt-anti-ai Review the search focus ring, dropdown arrow, and option spacing in this screenshot. Separate visible problems from behaviors that need a live page. Report in English.

### Reproduce a bug and make a minimal fix

> $rf-gpt-anti-ai Open the local filter page. Scroll halfway through the list, select three items, then press Escape. If the list jumps to the top or all overlays close at once, fix that behavior and repeat the steps. Leave unrelated styles alone.

### Check for flashes on cached navigation

> $rf-gpt-anti-ai Use case 14 to compare the first visit, a cached visit, and rapid article switches. Count skeleton appearances and check whether visible images disappear and fade in again.

Live checks require access to the page and browser tools. A screenshot alone cannot establish exact CSS measurements or keyboard behavior.

## Case index

| Cases | What to check |
| --- | --- |
| 01–03 | Dropdown spacing, directional cues, dividers |
| 04–06 | Search focus, single and multiple selection, nested overlays |
| 07–09 | Checkmarks, accidental text selection, icon meaning |
| 10–12 | Navigation across pages, theme consistency, adjacent options |
| 13–15 | Highlight spacing, loading transitions, article outlines |

To add a case, append the next number to the [case library](skills/rf-gpt-anti-ai/references/cases.en.md). Describe the context, observable problem, fix, and verification steps. Update the skill index and both READMEs. Use examples you have permission to share and remove private information.

## License

The installer copies the MIT license into every installed skill. When copying manually, include the [license](LICENSE) with each folder.

[MIT License](LICENSE) · © 2026 wangruofeng
