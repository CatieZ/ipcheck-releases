#!/usr/bin/env bash
set -euo pipefail

REPO="${IPCHECK_REPO:-CatieZ/ipcheck-releases}"
VERSION="${IPCHECK_VERSION:-latest}"

case "$(uname -s)" in
  Linux) ;;
  *) echo "此安装脚本仅支持 Linux" >&2; exit 1 ;;
esac

case "$(uname -m)" in
  x86_64|amd64) ARCH="amd64" ;;
  aarch64|arm64) ARCH="arm64" ;;
  *) echo "不支持的架构: $(uname -m)" >&2; exit 1 ;;
esac

if ! command -v curl >/dev/null 2>&1; then
  echo "缺少 curl，请先执行: apt update && apt install -y curl ca-certificates" >&2
  exit 1
fi

ASSET="ipcheck-linux-${ARCH}"
if [[ "$VERSION" == "latest" ]]; then
  BASE="https://github.com/${REPO}/releases/latest/download"
else
  BASE="https://github.com/${REPO}/releases/download/${VERSION}"
fi

TMP_DIR="$(mktemp -d)"
cleanup() {
  if [[ -n "$TMP_DIR" ]]; then
    rm -rf "$TMP_DIR"
  fi
}
trap cleanup EXIT

echo "下载 ${ASSET} ..."
curl -fsSL --retry 3 --retry-delay 2 -o "$TMP_DIR/$ASSET" "$BASE/$ASSET"
curl -fsSL --retry 3 --retry-delay 2 -o "$TMP_DIR/SHA256SUMS" "$BASE/SHA256SUMS"

echo "校验 SHA256 ..."
(cd "$TMP_DIR" && grep "  $ASSET$" SHA256SUMS | sha256sum -c -)

if [[ "$(id -u)" -eq 0 ]]; then
  PREFIX="${PREFIX:-/usr/local}"
else
  PREFIX="${PREFIX:-$HOME/.local}"
fi

install -d "$PREFIX/bin"
install -m 0755 "$TMP_DIR/$ASSET" "$PREFIX/bin/ipcheck"
echo "已安装: $PREFIX/bin/ipcheck"

if [[ "${IPCHECK_NO_RUN:-0}" != "1" ]]; then
  "$PREFIX/bin/ipcheck" -version
fi

case ":$PATH:" in
  *":$PREFIX/bin:"*) ;;
  *) echo "提示: 请把 $PREFIX/bin 加入 PATH" ;;
esac
