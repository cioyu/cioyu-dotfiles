#!/bin/sh
for file in "$@"; do
    awww img "$file" --namespace backdrop
    awww img "$file"
    mkdir -p ~/.config/swaylock
    printf 'image=%s\nscaling=fill\n' "$(readlink -f "$file")" > ~/.config/swaylock/config
done