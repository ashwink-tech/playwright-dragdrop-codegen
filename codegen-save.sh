#!/bin/bash
cd "$(dirname "$0")"
if [ -z "$1" ]; then
    echo "Usage: ./codegen-save.sh <url> [output-file.spec.ts]"
    exit 1
fi
URL=$1
OUTPUT=${2:-"recorded-test.spec.ts"}
node packages/playwright-core/cli.js codegen --output="$OUTPUT" "$URL"
