# Real hardware only
{ config, pkgs, inputs, lib, ... }:

let
  system = pkgs.stdenv.hostPlatform.system;
in {
  imports = [ inputs.claude-desktop.nixosModules.default ];

  # GRUB instead of systemd-boot, so os-prober finds Windows on the other SSD.
  # Secure Boot stays OFF (unsigned vboxdrv would be rejected otherwise).
  boot.loader.systemd-boot.enable = lib.mkForce false;
  boot.loader.grub = {
    enable = true;
    efiSupport = true;
    device = "nodev";
    useOSProber = true;
    configurationLimit = 10;
  };
  boot.extraModulePackages = with config.boot.kernelPackages; [
    v4l2loopback
  ];
  boot.kernelModules = [ "v4l2loopback" ];
  security.polkit.enable = true;

  networking.hostName = lib.mkForce "cachy-B850";

  programs.claude-desktop.enable = true;
  programs.steam.enable = true;

  # OBS Studio with plugins and virtual camera support
  programs.obs-studio = {
    enable = true;
    
    plugins = with pkgs.obs-studio-plugins; [
      wlrobs
      obs-backgroundremoval
      obs-pipewire-audio-capture
      obs-vaapi
      obs-vkcapture
      obs-gstreamer
    ];
    enableVirtualCamera = true;
  };

  # VirtualBox host (sora-mc VM lives on the Shared NTFS partition)
  virtualisation.virtualbox.host.enable = true;
  users.users."toki".extraGroups = [ "vboxusers" "video" ];

  # Shared NTFS partition with Windows (VM files). nofail so a missing
  # partition never blocks boot. Label must match the Windows volume name.
  fileSystems."/mnt/shared" = {
    device = "/dev/disk/by-label/Shared";
    fsType = "ntfs3";
    options = [ "uid=1000" "gid=100" "umask=022" "nofail" ];
  };

  environment.systemPackages = [
    pkgs.vscode
    pkgs.discord
    pkgs.gale
    pkgs.protonplus
    pkgs.prismlauncher
    pkgs.mangohud
    pkgs.goverlay
    inputs.metrolist.packages.${system}.default
    inputs.helium.packages.${system}.default
    inputs.spotifast.packages.${system}.default
  ];

  # Home Manager: declarative home directory, built with the system.
  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    users.toki = import ./home.nix;
    backupFileExtension = "bak";
  };
}
