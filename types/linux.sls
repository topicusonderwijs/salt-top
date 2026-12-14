base:
  'G@kernel:Linux and not G@os:XCP-ng':
    - firewall
    - baseline
    - ntp
    - sysctl
    - salt.pkgrepo
    - salt.minion
    - salt.minion_systemd_override
    - sudoers.topicus
    - openssh
    - sssd
    - selinux
    - alloy
    - check31
    - netbox
    - lvm
    - auditd

  'G@kernel:Linux and not G@virtual:physical and not G@os:XCP-ng':
    - match: compound
    - haveged

  'G@os:AlmaLinux':
    - match: compound
    - dnf-automatic
