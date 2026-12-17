---
customization:
  extraKernelArgs:
    - -init_on_alloc # Less security, faster puter
    - -init_on_free # Less security, faster puter
    - -selinux # Less security, faster puter
    - apparmor=0 # Less security, faster puter
    - init_on_alloc=0 # Less security, faster puter
    - init_on_free=0 # Less security, faster puter
    - intel_iommu=on # PCI Passthrough
    - iommu=pt # PCI Passthrough
    - mitigations=off # Less security, faster puter
    - security=none # Less security, faster puter
    - sysctl.kernel.kexec_load_disabled=1 # Meteor Lake CPU & Intel iGPU
    - talos.auditd.disabled=1 # Less security, faster puter
    - cpufreq.default_governor=performance # Default is powersave
    - iommu.passthrough=1 # Less security, faster puter
  systemExtensions:
    officialExtensions:
      - siderolabs/intel-ucode
      - siderolabs/nfsd
      - siderolabs/nfsrahead
      - siderolabs/util-linux-tools
      - siderolabs/nvme-cli
      - siderolabs/iscsi-tools
      - siderolabs/fuse3
      - siderolabs/qemu-guest-agent
      - siderolabs/nvidia-container-toolkit-lts
      - siderolabs/nonfree-kmod-nvidia-lts
