#!/usr/bin/env bash
set -e -o pipefail

curl --fail --location --user "opencode:$USER_PASSWORD" http://localhost:11003/api/info \
    || exit 1
