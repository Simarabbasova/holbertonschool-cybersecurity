#!/bin/bash
dir="${1%/}"
group="$2"

mkdir -p "$dir"
chown root:"$group" "$dir"
chmod 2750 "$dir"
find "$dir" -type f -exec chown root:"$group" {} + -exec chmod 0640 {} +

cat > /etc/logrotate.d/app << EOF
$dir/*.log {
    daily
    rotate 7
    compress
    missingok
    notifempty
    create 0640 root $group
}
EOF

chmod 644 /etc/logrotate.d/app
