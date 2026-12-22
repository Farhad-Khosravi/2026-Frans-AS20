#!/usr/bin/env bash
# Bonus 2: dictionary attack against authorized yescrypt lab hashes.
set -euo pipefail

# 1. Accept a filename or one quoted shadow record.
if [[ $# -ne 1 ]]; then
    echo "Usage: $0 <shadow-file-or-shadow-line>" >&2
    exit 1
fi

if ! command -v john >/dev/null 2>&1; then
    echo "Error: John is missing. Install it with: sudo apt install john" >&2
    exit 1
fi

# Use private temporary files and remove them when the script exits.
umask 077
workdir=$(mktemp -d)
trap 'rm -rf -- "$workdir"' EXIT
hashfile="$workdir/hashes.txt"

if [[ -f "$1" && -r "$1" ]]; then
    input="$1"
elif [[ "$1" == *:* ]]; then
    input="$workdir/input.txt"
    printf '%s\n' "$1" > "$input"
else
    echo "Error: provide a readable file or a quoted shadow record." >&2
    exit 1
fi

# 2. Keep username and complete hash for active yescrypt records only.
awk -F: '$1 != "" && $2 ~ /^\$y\$/ { print $1 ":" $2 }' \
    < "$input" > "$hashfile"

if [[ ! -s "$hashfile" ]]; then
    echo 'Error: no yescrypt records beginning with $y$ were found.' >&2
    exit 1
fi

# 3. Use RockYou, or unpack a temporary copy if only the archive exists.
wordlist="/usr/share/wordlists/rockyou.txt"
if [[ ! -r "$wordlist" ]]; then
    if [[ -r "${wordlist}.gz" ]]; then
        gzip -dc -- "${wordlist}.gz" > "$workdir/rockyou.txt"
        wordlist="$workdir/rockyou.txt"
    else
        echo "Error: RockYou is missing. Install: sudo apt install wordlists" >&2
        exit 1
    fi
fi

if [[ ! -s "$wordlist" ]]; then
    echo "Error: the wordlist is empty." >&2
    exit 1
fi

# 4. Run the dictionary attack, then display recovered passwords.
echo "Starting John with RockYou..."
john --format=crypt --wordlist="$wordlist" "$hashfile"

echo "Results:"
john --show --format=crypt "$hashfile"
