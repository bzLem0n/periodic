{ inputs, ... }: {
  system = "x86_64-linux";

  modules = [
    inputs.self.nixosModules.limine
    inputs.self.nixosModules.common
    inputs.self.nixosModules.desktop
    inputs.self.nixosModules.amdgpu
    inputs.self.nixosModules.libvirt
    inputs.self.nixosModules.podman
    inputs.self.nixosModules.games

    inputs.home-manager.nixosModules.home-manager
    inputs.disko.nixosModules.disko

    inputs.qt6-hifps-nix.nixosModules.default

    ./configuration.nix
    ./hardware-configuration.nix
    ./disk-config.nix
  ];
}
