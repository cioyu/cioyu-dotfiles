#!/bin/sh
for file in "$@"; do
    awww img "$file" --namespace backdrop
    awww img "$file"
done
