#!/usr/bin/env bash

set -- /usr/bin/wofi \
    --dmenu \
    --conf=/dev/null \
    --cache-file=/dev/null \
    --prompt="${1:-SSH authentication}"

case "${SSH_ASKPASS_PROMPT:-}" in
    confirm)
        printf 'no\nyes\n' | "$@" --no-custom-entry
        ;;
    none)
        exec "$@" --no-custom-entry <<EOF
Close
EOF
        ;;
    *)
        exec "$@" --password --exec-search </dev/null
        ;;
esac
