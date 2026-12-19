#!/bin/bash
# SteamWorld Dig 2 汉化补丁 - macOS 卸载脚本（恢复原版文件）
set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

GAME=""
if [ -n "$1" ]; then
  GAME="$1"
else
  for c in \
    "$HOME/Library/Application Support/Steam/steamapps/common/SteamWorld Dig 2" \
    "$HOME/Library/Application Support/Steam/steamapps/common/SteamWorld Dig 2 Playtest" \
    /Volumes/*/Steam/steamapps/common/"SteamWorld Dig 2"; do
    if [ -d "$c" ]; then GAME="$c"; break; fi
  done
fi
if [ -z "$GAME" ]; then
  echo "未自动找到游戏，请把游戏目录（包含 SteamWorld Dig 2.app 的文件夹）拖到本窗口后按回车："
  read -r GAME
fi
GAME="${GAME%/}"
if [[ "$GAME" == *.app ]]; then
  GAME="$(dirname "$GAME")"
fi

BUNDLE="$GAME/SteamWorld Dig 2.app/Contents/Resources/Bundle"
[ -d "$BUNDLE" ] || BUNDLE="$GAME/Bundle"
BK="$GAME/_zh_patch_backup"

if [ ! -f "$BK/.done" ]; then
  echo "错误：没有找到备份目录 $BK"
  echo "（可能从未安装过本补丁，或备份已被删除。）"
  read -r -p "按回车退出" _
  exit 1
fi

if pgrep -f "SteamWorld Dig 2.app" >/dev/null 2>&1; then
  echo "检测到游戏正在运行，请先完全退出游戏再运行本脚本。"
  read -r -p "按回车退出" _
  exit 1
fi

cp "$BK"/Fonts/* "$BUNDLE/Fonts/"
cp "$BK"/Definitions/languages.xml "$BUNDLE/Definitions/"
rm -f "$BUNDLE/Language/zh-Hans.csv" "$BUNDLE/Language/zh-Hans_conversations.csv"

for S in "$HOME/Library/Application Support/SteamWorld Dig 2"/*/settings.xml; do
  [ -e "$S" ] && sed -i '' 's|<Setting Key="Language.Custom" Value="[^"]*" />|<Setting Key="Language.Custom" Value="" />|' "$S"
done

echo "已恢复原版文件，汉化补丁卸载完成。"
read -r -p "按回车关闭窗口" _
