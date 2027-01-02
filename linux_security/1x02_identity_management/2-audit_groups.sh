#!/bin/bash
for user in $(awk -F: '$3 >= 1000 {print $1}' "$1"); do
    for group in $(id -nG "$user" 2>/dev/null); do
        case "$group" in
            disk|docker|shadow) echo "$user:$group" ;;
        esac
    done
done
