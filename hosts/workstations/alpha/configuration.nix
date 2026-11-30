{ pkgs, lib, ... }:
{
  imports = [
    # Include the results of the hardware scan.
    ./hardware.nix
    ./desktop.nix
    ./games.nix
  ];

  # Bootloader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "alpha"; # Define your hostname.

  # Enable networking
  networking.networkmanager.enable = true;
  networking.wireless.enable = lib.mkForce false;
  networking.networkmanager.wifi.backend = "iwd";

  # Enable Docker Containers
  virtualisation.docker = {
    enable = true;
  };

  # Enable libvirtd + QEMU
  virtualisation.libvirtd = {
    enable = true;
    qemu = {
      package = pkgs.qemu_kvm;
      runAsRoot = true;
      swtpm.enable = true;
    };
  };

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;
  hardware.enableAllFirmware = true;
  hardware.enableRedistributableFirmware = true;

  # Add system packages
  environment.systemPackages = with pkgs; [
    v4l-utils
    openlogi
  ];

  # Enable flatpak
  services.flatpak = {
    enable = true;
    packages = [
      "app.freelens.Freelens"
      "com.github.wwmm.easyeffects"
      "com.usebottles.bottles"
    ];
  };

  # Enable tailscale
  # services.tailscale.enable = true;

  # Install firefox.
  programs.firefox.enable = true;

  # Add openlogi
  programs.openlogi.enable = true;

  # Add OBS Studio
  programs.obs-studio = {
    enable = true;
    enableVirtualCamera = true;
  };

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It's perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "25.05"; # Did you read the comment?
}
