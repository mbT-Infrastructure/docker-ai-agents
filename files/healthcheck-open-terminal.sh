#!/usr/bin/env bash
set -e -o pipefail

curl --fail --location http://localhost:11004/health || exit 1
