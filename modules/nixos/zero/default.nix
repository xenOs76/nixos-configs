{pkgs, ...}: {
  imports = [
    ./nix.nix
    ./nix-binary-cache.nix
    ./network.nix
    ./btrfs.nix
    ./btrbk.nix
    ./virtualization.nix
    ./monitoring.nix
    ./nginx.nix
    ./databases.nix
    ./s3.nix
  ];

  services.journald.settings.Journal.SystemMaxUse = "500M";
  boot.kernelParams = ["amdgpu.sg_display=0" "amdgpu.dcdebugmask=0x10" "amdgpu.dc=1"];
  boot.kernelPackages = pkgs.linuxPackages_latest;
  hardware.firmware = [pkgs.linux-firmware];
  hardware.enableAllFirmware = true;
}
