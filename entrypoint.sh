#!/bin/sh
# First start: copy piqueserver's default config (config.toml, maps, scripts) into /data. Then run it.
set -eu
if [ ! -e /data/config.toml ]; then
  piqueserver -d /data --copy-config
fi
# shellcheck disable=SC2086  # EXTRA_ARGS is word-split on purpose
exec piqueserver -d /data $EXTRA_ARGS "$@"
