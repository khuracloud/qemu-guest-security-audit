# Setup Guide — qemu-guest-security-audit

## When to run

After installing a guest OS created with `virt-install-secure`, run this script **inside the VM** to confirm isolation basics.

## Install on guest

### Copy from host

```bash
git clone https://github.com/khuracloud/qemu-guest-security-audit.git
# Copy guest-security-audit.sh into the VM via scp, shared clipboard, or virtio-serial
```

### Install system-wide (inside guest)

```bash
chmod +x guest-security-audit.sh
sudo install -m 755 guest-security-audit.sh /usr/local/bin/guest-security-audit
```

## Run

```bash
guest-security-audit.sh
# or
bash guest-security-audit.sh
```

## Interpreting results

### CRIT — fix required

| Message | Meaning | Action |
|---------|---------|--------|
| `/dev/kvm presente` | Nested virt available in guest | Recreate VM with hardened CPU flags; verify host nested=off |
| `9p/virtiofs detectado` | Host directory mounted in guest | Remove filesystem passthrough from VM XML |

### WARN — review

| Message | Meaning |
|---------|---------|
| `vmx/svm visibles` | CPU flags may still appear in `/proc/cpuinfo` even when disabled |
| `qemu-guest-agent activo` | Guest agent running — allows host↔guest interaction |

### PASS

All checks passed — guest meets baseline isolation expectations for this audit.

## Automate in cloud-init (optional)

```yaml
#cloud-config
write_files:
  - path: /usr/local/bin/guest-security-audit
    permissions: '0755'
    content: |
      # paste script contents or curl from raw GitHub URL
runcmd:
  - /usr/local/bin/guest-security-audit
```

## Host-side verification

This script complements host checks:

```bash
sudo qemu-host-security-verify.sh   # on the KVM host
```

Use both for full coverage.
