# skills

个人 AI 编码工具技能库。

技能统一采用通用的 `SKILL.md` 格式（YAML frontmatter：`name` + `description`），
Claude Code、Codex、Antigravity (agy)、Trae 等工具都能直接加载，差异只在安装目录。

## 目录结构

```text
skills/
├── README.md
└── skills/
    ├── requirement-clarifier/
    │   └── SKILL.md
    └── requirement-clarifier-en/
        └── SKILL.md
```

## 技能

| 技能 | 说明 |
|---|---|
| [requirement-clarifier](skills/requirement-clarifier/SKILL.md) | 需求澄清与角色定位：先结构化复述需求 → 多轮追问消除模糊点直至确认 → 动态定位最匹配的资深专家角色，再正式执行 |
| [requirement-clarifier-en](skills/requirement-clarifier-en/SKILL.md) | English version of the same workflow: restate → clarify loop → role positioning → execute |

## 安装

在本仓库根目录执行，把技能软链到对应工具的技能目录：

```bash
REPO=$(pwd)

# Claude Code
mkdir -p ~/.claude/skills && ln -s "$REPO/skills/requirement-clarifier" ~/.claude/skills/

# Codex
mkdir -p ~/.codex/skills && ln -s "$REPO/skills/requirement-clarifier" ~/.codex/skills/

# Antigravity (agy)
mkdir -p ~/.gemini/config/skills && ln -s "$REPO/skills/requirement-clarifier" ~/.gemini/config/skills/

# Trae
mkdir -p ~/.trae-cn/skills && ln -s "$REPO/skills/requirement-clarifier" ~/.trae-cn/skills/
```

- 英文版把命令里的 `requirement-clarifier` 换成 `requirement-clarifier-en` 即可，两者内容等价，只装一个，避免重复触发。
- 软链方式便于 `git pull` 后自动更新；不想跟随仓库变化就把 `ln -s` 换成 `cp -R`。
- Antigravity 的项目级技能目录是 `<workspace>/.agents/skills/<name>/`，其他工具的项目级目录同理在各自工具目录下。
- 装好后新开一个会话，技能会在需求描述匹配到 `description` 时自动触发，也可以直接说“用 requirement-clarifier 澄清一下这个需求”。
