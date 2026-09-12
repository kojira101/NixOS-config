{ config, lib, pkgs, modulesPath, ... }:

{
  imports =
    [ (modulesPath + "/installer/scan/not-detected.nix")
    ];

  boot.initrd.availableKernelModules = [ "xhci_pci" "nvme" "usb_storage" "sd_mod" "dm-snapshot" "cryptd" ];
  boot.initrd.kernelModules = [ "dm-snapshot" ];
  boot.kernelModules = [ "kvm-intel" ];
  boot.extraModulePackages = [ ];

  boot.initrd.luks.devices."cryptroot" = {
    device = "/dev/disk/by-uuid/ff440def-c475-42d1-954a-82036a670271";
    preLVM = true;
  };

  fileSystems."/boot" =
    { device = "/dev/disk/by-uuid/CDBD-E5E8";
      fsType = "vfat";
      options = [ "fmask=0022" "dmask=0022" ];
    };
#  boot.initrd.luks.devices."cryptroot".device = "/dev/disk/by-label/cryptroot";
  fileSystems."/" =
    { device = "/dev/mapper/laptopvg-root";
      fsType = "btrfs";
    };
  fileSystems."/nix" =
    { device = "/dev/mapper/laptopvg-nix";
      fsType = "btrfs";
    };

  fileSystems."/home" =
    { device = "/dev/mapper/laptopvg-home";
      fsType = "btrfs";
    };

  swapDevices =
    [ { device = "/dev/mapper/laptopvg-swap"; }
    ];

  nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
  hardware.cpu.intel.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;
}
