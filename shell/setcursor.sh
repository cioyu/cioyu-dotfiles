#!/usr/bin/env bash
# 安装并切换光标主题
#   setcursor.sh                    列出可用主题
#   setcursor.sh 主题名 [大小]       切换主题（默认大小 36）
#   setcursor.sh 主题目录 [大小]     先安装到 ~/.local/share/icons，再切换

ICONS="$HOME/.local/share/icons"
NIRI="$HOME/.config/niri"

die() { echo "$*" >&2; exit 1; }

list_themes() {
    local dir
    for dir in "$ICONS"/*/ "$HOME"/.icons/*/ /usr/share/icons/*/; do
        [ -d "${dir}cursors" ] && basename "$dir"
    done | sort -u
}

if [ $# -eq 0 ]; then
    echo "用法: setcursor.sh <主题名|主题目录> [大小]"
    echo "可用主题:"
    list_themes
    exit 0
fi

src=""
size="${2:-36}"
[[ $size =~ ^[1-9][0-9]*$ ]] || die "大小必须是正整数: $size"

if [ -d "$1/cursors" ]; then
    src=$(realpath -- "$1")
    theme=$(basename "$src")
else
    theme="$1"
    list_themes | grep -qxF -- "$theme" || die "找不到光标主题: $theme"
fi
[[ $theme =~ ^[A-Za-z0-9._\ -]+$ ]] || die "主题名含有不支持的字符: $theme"

if [ -n "$src" ] && [ "$src" != "$(realpath -m -- "$ICONS/$theme")" ]; then
    mkdir -p "$ICONS/$theme" && cp -r "$src/." "$ICONS/$theme/" || die "安装失败"
fi

mkdir -p "$NIRI"
cat > "$NIRI/cursor.kdl" <<KDL || die "写入 cursor.kdl 失败"
cursor {
    xcursor-theme "$theme"
    xcursor-size $size
}
KDL

if command -v gsettings > /dev/null; then
    gsettings set org.gnome.desktop.interface cursor-theme "$theme"
    gsettings set org.gnome.desktop.interface cursor-size "$size"
fi

echo "已设置光标: $theme ($size)"
grep -q '^include .*"cursor.kdl"' "$NIRI/config.kdl" 2> /dev/null ||
    echo "注意: $NIRI/config.kdl 还没有引用 cursor.kdl"
