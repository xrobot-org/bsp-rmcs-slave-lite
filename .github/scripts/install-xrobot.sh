#!/usr/bin/env bash
set -euo pipefail

pin=$(sed -n 's/^xrobot: *//p' Modules/modules.yaml)
if [[ -z "$pin" ]]; then
    echo "Set xrobot: in Modules/modules.yaml" >&2
    exit 1
fi

if [[ "$pin" =~ ^[0-9a-f]{40}$ ]]; then
    python3 -m pip install "git+https://github.com/xrobot-org/XRobot.git@$pin"
else
    python3 -m pip install "xrobot==$pin"
fi
