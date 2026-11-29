#!/bin/bash
# 用法：./install.sh [档案目录]
# 已有的档案文件不会被覆盖；已安装的 skill 会先备份。
set -euo pipefail

root="$(cd "$(dirname "$0")" && pwd)"
data_dir="${1:-$HOME/Documents/日程管家}"
skill_dir="${CLAUDE_SKILLS_DIR:-$HOME/.claude/skills}/my-schedule"

mkdir -p "$data_dir"
data_dir="$(cd "$data_dir" && pwd)"

(cd "$root/templates" && find . -type f ! -name .DS_Store) | while IFS= read -r file; do
  target="$data_dir/${file#./}"
  if [ ! -e "$target" ]; then
    mkdir -p "$(dirname "$target")"
    cp "$root/templates/$file" "$target"
  fi
done

if [ -e "$skill_dir" ]; then
  # 备份放在 skills 目录之外，避免被识别成另一个 skill
  backup="$(dirname "$(dirname "$skill_dir")")/my-schedule-backup-$(date +%Y%m%d%H%M%S)"
  mv "$skill_dir" "$backup"
  echo "原 skill 已备份到：$backup"
fi
mkdir -p "$(dirname "$skill_dir")"
cp -R "$root/skill" "$skill_dir"

DATA_DIR="$data_dir" perl -0pi -e 's/__DATA_DIR__/$ENV{DATA_DIR}/g' "$skill_dir/SKILL.md"

echo "skill：$skill_dir"
echo "档案：$data_dir"
echo "下一步：填写 $data_dir/应用与来源.md，然后新开 Claude 对话说“更新我的日程”。"
