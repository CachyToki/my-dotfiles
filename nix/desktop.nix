# Real hardware only
{ pkgs, inputs, lib, ... }:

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

  programs.claude-desktop.enable = true;
  programs.steam.enable = true;
  programs.obs-studio.enable = true;

  # VirtualBox host (sora-mc VM lives on the Shared NTFS partition)
  virtualisation.virtualbox.host.enable = true;
  users.users."toki".extraGroups = [ "vboxusers" ];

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
    pkgs.prismlauncher
    inputs.helium.packages.${system}.default
    inputs.spotifast.packages.${system}.default
  ];
}
