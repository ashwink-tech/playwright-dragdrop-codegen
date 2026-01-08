#!/bin/bash
cd "$(dirname "$0")"
node packages/playwright-core/cli.js codegen "$@"
