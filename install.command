#!/bin/bash
# SteamWorld Dig 2 简体中文汉化补丁 - macOS 安装脚本
# 用法: 双击运行；如未自动找到游戏，按提示把游戏目录拖进来回车。
set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
PATCH="$SCRIPT_DIR/patch"

# ---- 定位游戏 ----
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
GAME="${GAME%/}"   # 去掉结尾斜杠

# 兼容：拖进来的可能是 .app 本身
if [[ "$GAME" == *.app ]]; then
  GAME="$(dirname "$GAME")"
fi

BUNDLE="$GAME/SteamWorld Dig 2.app/Contents/Resources/Bundle"
[ -d "$BUNDLE" ] || BUNDLE="$GAME/Bundle"
if [ ! -f "$BUNDLE/Definitions/languages.xml" ]; then
  echo "错误：在 $GAME 下没有找到 Bundle 目录。"
  read -r -p "按回车退出" _
  exit 1
fi

# ---- 检查游戏是否在运行 ----
if pgrep -f "SteamWorld Dig 2.app" >/dev/null 2>&1; then
  echo "检测到游戏正在运行，请先完全退出游戏再运行本脚本。"
  read -r -p "按回车退出" _
  exit 1
fi

# ---- 备份原文件（仅首次）----
BK="$GAME/_zh_patch_backup"
if [ ! -f "$BK/.done" ]; then
  mkdir -p "$BK/Fonts" "$BK/Definitions"
  cp "$BUNDLE/Definitions/languages.xml" "$BK/Definitions/"
  for f in "$PATCH"/Fonts/*; do
    b="$(basename "$f")"
    [ -e "$BUNDLE/Fonts/$b" ] && cp "$BUNDLE/Fonts/$b" "$BK/Fonts/"
  done
  touch "$BK/.done"
  echo "已备份原版文件到: $BK"
fi

# ---- 安装 ----
cp "$PATCH"/Language/*.csv "$BUNDLE/Language/"
cp "$PATCH"/Definitions/languages.xml "$BUNDLE/Definitions/"
cp "$PATCH"/Fonts/* "$BUNDLE/Fonts/"

# ---- 写入语言设置 ----
FOUND_SETTINGS=0
for S in "$HOME/Library/Application Support/SteamWorld Dig 2"/*/settings.xml; do
  if [ -e "$S" ]; then
    sed -i '' 's|<Setting Key="Language.Custom" Value="[^"]*" />|<Setting Key="Language.Custom" Value="zh-Hans" />|' "$S"
    FOUND_SETTINGS=1
  fi
done
if [ "$FOUND_SETTINGS" = 1 ]; then
  echo "已把游戏语言设置为 简体中文。"
else
  echo "未找到游戏配置文件（可能还没运行过游戏），请在游戏内 选项 -> 语言 中选择 中文。"
fi

echo ""
echo "安装完成！启动游戏即可。"
echo "卸载：运行同目录下的 uninstall.command"
read -r -p "按回车关闭窗口" _
