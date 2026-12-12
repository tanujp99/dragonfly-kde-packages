# sourced by build scripts: sets DRAGONFLY_SRC to a dragonfly-kde checkout
if [ -z "${DRAGONFLY_SRC:-}" ]; then
  DRAGONFLY_SRC=$(mktemp -d)/dragonfly-kde
  git clone -q --depth 1 https://github.com/tanujp99/dragonfly-kde.git "$DRAGONFLY_SRC"
fi
export DRAGONFLY_SRC
