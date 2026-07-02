# qemu-guest-security-audit

Run **inside a virtual machine** to verify basic isolation posture after creating a guest with [virt-install-secure](https://github.com/khuracloud/virt-install-secure).

## Quick start

```bash
# On the host — copy into a running guest (example)
virsh list
# After guest OS is installed and SSH works:
scp guest-security-audit.sh user@guest-ip:~/
ssh user@guest-ip 'bash guest-security-audit.sh'
```

Or install to the guest image permanently:

```bash
sudo install -m 755 guest-security-audit.sh /usr/local/bin/guest-security-audit
guest-security-audit
```

## What it checks

| Check | PASS means |
|-------|------------|
| `/dev/kvm` absent | Guest cannot use nested KVM |
| No vmx/svm in cpuinfo | Virtualization extensions hidden (best effort) |
| No 9p/virtiofs mounts | No host folder shares |
| qemu-guest-agent inactive | No guest agent channel to host |

## Output

```
=== Auditoría de seguridad del guest ===
[PASS] /dev/kvm ausente
[PASS] sin flags vmx/svm visibles
[PASS] sin shares 9p/virtiofs
[PASS] qemu-guest-agent inactivo
PASS=4 WARN=0 CRIT=0
```

Exit code `2` if any **CRIT** check fails.

## Related

- [install-qemu-secure](https://github.com/khuracloud/install-qemu-secure) — host hardening
- [virt-install-secure](https://github.com/khuracloud/virt-install-secure) — create hardened VMs

## License

MIT — see [LICENSE](LICENSE).
