#!/bin/bash

CACHE_DIR="$HOME/.cache/fastfetch-neko"
CURRENT_IMG="$CACHE_DIR/current.png"
NEXT_IMG="$CACHE_DIR/next.png"
API_URL="https://api.nekosia.cat/api/v1/images/catgirl"

mkdir -p "$CACHE_DIR"

# 下载一张图片并转成 PNG，任何一步失败都保留原来的图片
fetch_image() {
    local url tmp
    url=$(curl -fs "$API_URL" | jq -r '.image.compressed.url // empty')
    [ -n "$url" ] || return 1
    tmp=$(mktemp) || return 1
    curl -fs -o "$tmp" "$url" &&
        convert "$tmp" -strip "$NEXT_IMG" 2>/dev/null &&
        mv -f "$NEXT_IMG" "$CURRENT_IMG"
    rm -f "$tmp"
}

# 第一次运行时，如果没有当前图片，先同步下载一张
[ -f "$CURRENT_IMG" ] || fetch_image

# 1. 先用当前图片显示 fastfetch
fastfetch --kitty "$CURRENT_IMG" --logo-width 30 --logo-height 20

# 2. 后台下载下一张
fetch_image &
