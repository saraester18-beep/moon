#!/usr/bin/env bash
# Gera a ISO do moon (base Debian 13 + GNOME com visual macOS).
# Rode em Debian 12/13 (ou Docker debian:trixie), com ~30 GB livres e internet.
set -e
[ "$(id -u)" -eq 0 ] || { echo "Rode com sudo: sudo bash build-moon.sh"; exit 1; }
HERE="$(cd "$(dirname "$0")" && pwd)"
. /etc/os-release
if [ "$ID" != "debian" ]; then
  echo "Este build precisa rodar em Debian 12/13 (o live-build do Ubuntu é antigo)."
  echo "Use uma VM Debian ou Docker:"
  echo "  docker run --rm --privileged -v \"\$PWD\":/work -w /work debian:trixie bash build-moon.sh"
  exit 1
fi
apt-get update
apt-get install -y live-build debootstrap debian-archive-keyring xorriso squashfs-tools

rm -rf "$HERE/work" && mkdir "$HERE/work" && cd "$HERE/work"
lb config \
  --distribution trixie \
  --architectures amd64 \
  --archive-areas "main contrib non-free non-free-firmware" \
  --debian-installer none \
  --memtest none \
  --iso-application "moon" \
  --iso-volume "MOON" \
  --iso-publisher "moon" \
  --bootappend-live "boot=live components quiet splash username=moon hostname=moon locales=pt_BR.UTF-8 keyboard-layouts=br timezone=America/Sao_Paulo"
cp -r "$HERE/overlay/config/." config/
chmod +x config/hooks/live/*.hook.chroot config/includes.chroot/usr/local/bin/*
lb build 2>&1 | tee "$HERE/build.log"
mv ./*.iso "$HERE/moon.iso"
sha256sum "$HERE/moon.iso" > "$HERE/moon.iso.sha256"
echo; echo "Pronto: $HERE/moon.iso"
echo "Teste: qemu-system-x86_64 -m 4096 -enable-kvm -cdrom moon.iso"
