{
  inputs,
  config,
  lib,
  pkgs,
  ...
}:
{
  boot.kernelPackages = pkgs.linuxPackages_7_3;

  networking = {
    hostName = "silver";
    hostId = "c4183603";
    firewall.enable = false;
    bridges.br0.interfaces = [ "enp7s0" ];
    interfaces.br0.useDHCP = true;
    interfaces.br0.macAddress = "70:85:c2:3c:4a:08";
    useDHCP = false;
  };

  services.zfs = {
    autoScrub.enable = true;
    trim.enable = true;
  };

  hardware.amdgpu.opencl.enable = true;

  nixpkgs.config.rocmSupport = true;

  qt.hifps = {
    enable = true;
    intervalMs = 6; # 6 (144Hz), 4 (240Hz), or 1 (universal)
    # binaryCache.enable = true; # enabled by default (adds qt6-hifps-nix.cachix.org)
    threadedRenderLoop = true; # optional: sets QSG_RENDER_LOOP=threaded
  };

  system.stateVersion = "25.05";
}
