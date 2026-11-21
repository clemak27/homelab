{ den, hardware, k3s, ... }: {
  den.aspects.hl-music = {
    includes = [
      hardware.rockPro64

      k3s.agent

      den.batteries.user-aspects
    ];

    nixos =
      { ... }:
      {
        # Use the extlinux boot loader. (NixOS wants to enable GRUB by default)
        boot.loader.grub.enable = false;
        # Enables the generation of /boot/extlinux/extlinux.conf
        boot.loader.generic-extlinux-compatible.enable = true;

        networking = {
          hostName = "hl-music";
          firewall = {
            enable = true;
            # MA
            allowedTCPPorts = [ 8095 8097 ];
            # mDNS
            allowedUDPPorts = [ 5353 ];
          };
          networkmanager.enable = true;
        };
      };
  };
}
