#!/bin/bash
dpkg -s "$1" &>/dev/null || apt-get install -y "$1"
if grep -q '^password.*pam_pwquality\.so' "$2"; then
    sed -i -E 's/^(password.*pam_pwquality\.so).*/\1 retry=3 minlen=12 minclass=3/' "$2"
else
    sed -i '/^password.*pam_unix\.so/i password requisite pam_pwquality.so retry=3 minlen=12 minclass=3' "$2"
    sed -i -E '/^password.*pam_unix\.so/{/use_authtok/!s/$/ use_authtok/}' "$2"
fi
