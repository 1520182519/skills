#!/bin/sh
# 把本仓库中的 skill 安装到本机已安装的 AI 编码工具。
# 支持：claude（Claude Code）、codex、agy（Antigravity CLI）、trae。
#
# 用法：
#   ./install.sh                      符号链接到所有检测到的工具
#   ./install.sh --copy               复制文件，而不是建立符号链接
#   ./install.sh --only claude,codex  只安装到指定工具
#   ./install.sh --uninstall          从所有工具中移除
set -eu

REPO=$(cd "$(dirname "$0")" && pwd)
MODE=link
ONLY=""
UNINSTALL=0

usage() {
  sed -n '2,9p' "$0" | sed 's/^# \{0,1\}//'
}

# 工具的 skills 根目录；未检测到该工具时返回空串
skills_root() {
  root=""
  case "$1" in
    claude) if [ -d "$HOME/.claude" ]; then root="$HOME/.claude/skills"; fi ;;
    codex) if [ -d "$HOME/.codex" ]; then root="$HOME/.codex/skills"; fi ;;
    agy) if [ -d "$HOME/.gemini/config" ]; then root="$HOME/.gemini/config/skills"; fi ;;
    trae)
      if [ -d "$HOME/.trae-cn" ]; then
        root="$HOME/.trae-cn/skills"
      elif [ -d "$HOME/.trae" ]; then
        root="$HOME/.trae/skills"
      fi
      ;;
    *)
      echo "未知工具: $1" >&2
      exit 1
      ;;
  esac
  printf '%s' "$root"
}

while [ $# -gt 0 ]; do
  case "$1" in
    --copy) MODE=copy ;;
    --only)
      shift
      ONLY=${1:-}
      ;;
    --uninstall) UNINSTALL=1 ;;
    -h | --help)
      usage
      exit 0
      ;;
    *)
      echo "未知参数: $1" >&2
      usage >&2
      exit 1
      ;;
  esac
  shift
done

if [ -n "$ONLY" ]; then
  TOOLS=$(printf '%s' "$ONLY" | tr ',' ' ')
else
  TOOLS="claude codex agy trae"
fi

count=0
for src in "$REPO"/*/SKILL.md; do
  [ -f "$src" ] || continue
  skill_dir=$(dirname "$src")
  name=$(basename "$skill_dir")

  for tool in $TOOLS; do
    root=$(skills_root "$tool")
    if [ -z "$root" ]; then
      echo "跳过 ${tool}：未检测到安装"
      continue
    fi
    dest="$root/$name"

    if [ "$UNINSTALL" -eq 1 ]; then
      if [ -e "$dest" ] || [ -L "$dest" ]; then
        rm -rf "$dest"
        echo "已移除 ${tool}: ${dest}"
      else
        echo "${tool} 未安装 ${name}"
      fi
      continue
    fi

    mkdir -p "$root"
    if [ -e "$dest" ] || [ -L "$dest" ]; then
      echo "${tool} 已存在 ${dest}，跳过（先执行 --uninstall 可覆盖）"
      continue
    fi
    if [ "$MODE" = copy ]; then
      cp -R "$skill_dir" "$dest"
    else
      ln -s "$skill_dir" "$dest"
    fi
    echo "已安装 ${tool}: ${dest}"
    count=$((count + 1))
  done
done

if [ "$UNINSTALL" -eq 0 ]; then
  echo "完成，共安装 ${count} 处。"
fi
