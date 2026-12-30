#!/bin/bash
# Find SUID files
find "$1" -type f -perm -4000 2>/dev/null
