#!/bin/sh

writefile="$1"
writestr="$2"

if [ $# -ne 2 ]; then
    echo "Error: Two arguments required"
    exit 1
fi

writedir=$(dirname "$writefile")

mkdir -p "$writedir" || exit 1
echo "$writestr" > "$writefile" || exit 1
