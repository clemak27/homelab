{ inputs, ... }: {
  flake-file.inputs.nixos-hardware = {
    url = "github:NixOS/nixos-hardware/master";
  };

  hardware.rockPro64 = {
    nixos =
      { lib, modulesPath, ... }:
      {
        imports =
          [
            inputs.nixos-hardware.nixosModules.pine64-rockpro64
            (modulesPath + "/installer/scan/not-detected.nix")
          ];

        hardware.rockpro64.console = "serial";

        boot.initrd.availableKernelModules = [ ];
        boot.initrd.kernelModules = [ ];
        boot.kernelModules = [ ];
        boot.extraModulePackages = [ ];

        fileSystems."/" =
          {
            device = "/dev/disk/by-uuid/44444444-4444-4444-8888-888888888888";
            fsType = "ext4";
          };

        swapDevices = [ ];

        networking.useDHCP = lib.mkDefault true;

        nixpkgs.hostPlatform = lib.mkDefault "aarch64-linux";
      };
  };
}
