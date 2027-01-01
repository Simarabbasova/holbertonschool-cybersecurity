#!/bin/bash

mkdir -p $1
chown root:$2 $1
chmod 2750 $1
find $1 -type f -exec chown root:$2 {} + -exec chmod 0640 {} +

cat > /etc/logrotate.d/app << EOF
$1/*.log {
    daily
    rotate 7
    compress
    missingok
    notifempty
    create 0640 root $2
}
EOF

chmod 644 /etc/logrotate.d/app
