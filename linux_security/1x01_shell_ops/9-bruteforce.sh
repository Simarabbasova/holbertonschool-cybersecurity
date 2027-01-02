#!/bin/bash
grep "Failed password" "$1" | grep -oE 'from ([0-9]{1,3}\.){3}[0-9]{1,3}' | awk '{print $2}' | sort | uniq -c | sort -nr | awk '{print $1, $2}'
