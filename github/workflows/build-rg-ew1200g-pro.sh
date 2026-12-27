#!/usr/bin/env bash
# Ready-to-run OpenWrt 24.10.0 ImageBuilder script for Ruijie Reyee RG-EW1200G PRO v1.1
# Target: ramips/mt7621  |  Profile: ruijie_rg-ew1200g-pro-v1.1  |  Gateway: 10.0.0.1
set -euo pipefail

OPENWRT_VER="24.10.0"
TARGET="ramips"
SUBTARGET="mt7621"
PROFILE="ruijie_rg-ew1200g-pro-v1.1"
IB_DIR="openwrt-imagebuilder-24.10.0-ramips-mt7621.Linux-x86_64"
IB_URL="https://downloads.openwrt.org/releases/${OPENWRT_VER}/targets/${TARGET}/${SUBTARGET}/${IB_DIR}.tar.zst"

echo "==> Checking build tools..."
command -v tar >/dev/null && command -v make >/dev/null && command -v curl >/dev/null

if [ ! -d "${IB_DIR}" ]; then
  echo "==> Downloading OpenWrt ImageBuilder: ${IB_URL}"
  curl -fLO "${IB_URL}"
  tar --zstd -xf "${IB_DIR}.tar.zst"
fi

echo "==> Copying PisoWiFi overlay files..."
mkdir -p "${IB_DIR}/files"
cp -a ./files/. "${IB_DIR}/files/"

echo "==> Building firmware image for ${PROFILE}..."
cd "${IB_DIR}"
make image PROFILE="${PROFILE}" \
  FILES="files/" \
  PACKAGES="uhttpd dnsmasq-full jq tc-tiny kmod-sched-cake sqm-scripts kmod-nft-nat kmod-nft-fib luci-light luci-mod-admin-full luci-theme-bootstrap curl wpad-mbedtls kmod-ifb -wpad-basic-mbedtls"

echo ""
echo "DONE! Ready-to-flash firmware images:"
ls -lh "bin/targets/${TARGET}/${SUBTARGET}/"*ruijie*
