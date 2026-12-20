# skills

个人 AI 编码工具技能库。

技能统一采用通用的 `SKILL.md` 格式（YAML frontmatter：`name` + `description`），
Claude Code、Codex、Antigravity (agy)、Trae 等工具都能直接加载，差异只在安装目录。

## 目录结构

```text
skills/
├── README.md
├── tests/
│   └── scenarios.md
└── skills/
    ├── requirement-clarifier/
    │   └── SKILL.md
    ├── requirement-clarifier-en/
    │   └── SKILL.md
    └── project-onboarding/
        ├── SKILL.md
        └── references/
            └── guide.md
```

## 技能

| 技能 | 说明 |
|---|---|
| [requirement-clarifier](skills/requirement-clarifier/SKILL.md) | 先查项目现状，审视需求与风险，只追问影响结果的问题。按用户意图交付需求、设计或实现，并明确验收标准。 |
| [requirement-clarifier-en](skills/requirement-clarifier-en/SKILL.md) | English version of the same workflow. Check existing behavior, resolve consequential decisions, and deliver requirements, a design, or a verified implementation as requested. |
| [project-onboarding](skills/project-onboarding/SKILL.md) | 用源码证据串起业务、数据、四层代码导读和修改验证路径。支持快速、标准、深度导读，也可只追踪指定链路。 |

## 如何选择

- 想确定要做什么，例如“订单导出应该包含哪些数据，先梳理需求”，用需求澄清。确认需求后仍按原先约定的范围交付。
- 想弄清现有代码如何工作，例如“只追踪取消订单的调用链，指出改动位置”，用项目导读。默认在对话中回答，按需画图。
- 两者都需要时，先查清相关实现，再澄清剩余业务决策。只需局部上下文时无需生成完整项目报告。

修改 Skill 后可按[行为回归场景](tests/scenarios.md)检查触发边界、追问和交付结果。

## 安装

在本仓库根目录执行，把技能软链到对应工具的技能目录：

```bash
REPO=$(pwd)
SKILL=requirement-clarifier   # 或 requirement-clarifier-en、project-onboarding

# Claude Code
mkdir -p ~/.claude/skills && ln -s "$REPO/skills/$SKILL" ~/.claude/skills/

# Codex
mkdir -p ~/.codex/skills && ln -s "$REPO/skills/$SKILL" ~/.codex/skills/

# Antigravity (agy)
mkdir -p ~/.gemini/config/skills && ln -s "$REPO/skills/$SKILL" ~/.gemini/config/skills/

# Trae
mkdir -p ~/.trae-cn/skills && ln -s "$REPO/skills/$SKILL" ~/.trae-cn/skills/
```

- 中英文两个版本内容等价，只装一个，避免重复触发。
- 软链方式便于 `git pull` 后自动更新；不想跟随仓库变化就把 `ln -s` 换成 `cp -R`。
- Antigravity 的项目级技能目录是 `<workspace>/.agents/skills/<name>/`，其他工具的项目级目录同理在各自工具目录下。
- 装好后新开一个会话，技能会在需求描述匹配到 `description` 时自动触发，也可以直接说“用 requirement-clarifier 澄清一下这个需求”。
