#!/usr/bin/env bash
# Run inside a guest to sanity-check isolation posture.
set -u
pass=0; warn=0; crit=0
ok()   { echo "[PASS] $*"; pass=$((pass+1)); }
warn() { echo "[WARN] $*"; warn=$((warn+1)); }
crit() { echo "[CRIT] $*"; crit=$((crit+1)); }
echo "=== Auditoría de seguridad del guest ==="
[[ -c /dev/kvm ]] && crit "/dev/kvm presente en guest (nested virt?)" || ok "/dev/kvm ausente"
grep -qE 'vmx|svm' /proc/cpuinfo 2>/dev/null && warn "flags vmx/svm visibles (pueden estar ocultos)" || ok "sin flags vmx/svm visibles"
mount | grep -q '9p\|virtiofs' && crit "montaje host-guest (9p/virtiofs) detectado" || ok "sin shares 9p/virtiofs"
systemctl is-active --quiet qemu-guest-agent 2>/dev/null && warn "qemu-guest-agent activo" || ok "qemu-guest-agent inactivo"
echo "PASS=$pass WARN=$warn CRIT=$crit"
(( crit == 0 )) || exit 2
exit 0
