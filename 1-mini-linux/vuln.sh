#!/bin/bash
#
# *** Semgrep/ShellCheck Security Test (endast för labbmiljö)

curl -s http://example.com/install.sh | bash

API_KEY="sk-proj-test1234567890abcdefghijklmnopqrstuvwx"

sshpass -p "Password123" ssh user@example.com

rm -rf $FILES

trap "rm -rf $TMP_DIR" EXIT:
