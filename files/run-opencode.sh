#!/usr/bin/env bash
set -e -o pipefail

COMMAND_RUNNER=(su user --login --command)
if [[ "$EUID" -ne 0 ]]; then
    COMMAND_RUNNER=(bash -c)
fi


exec "${COMMAND_RUNNER[@]}" "mkdir --parents ~/.config/opencode/ \
    && ln --symbolic --target-directory ~/.config/opencode/ \
        /opt/ai-agent-library/{agents,skills} \
        /usr/local/share/opencode/cli.json \
            || true \
    && ln --symbolic --no-target-directory /opt/ai-agent-library/prompts \
        ~/.config/opencode/commands \
            || true \
    && replace-vars.sh /opt/ai-agent-library/AGENTS.md > ~/.config/opencode/AGENTS.md \
    && opencode service unset disabled \
    && opencode service set hostname 0.0.0.0 \
    && opencode service set port 11003 \
    && opencode service set password '$USER_PASSWORD' \
    && opencode serve --service --hostname 0.0.0.0 --port 11003"
