# Real hardware only
{ pkgs, inputs, ... }:

let
  system = pkgs.stdenv.hostPlatform.system;
in {
  imports = [ inputs.claude-desktop.nixosModules.default ];

  programs.claude-desktop.enable = true;
  programs.steam.enable = true;
  programs.obs-studio.enable = true;

  environment.systemPackages = [
    pkgs.discord
    pkgs.gale
    pkgs.prismlauncher
    inputs.helium.packages.${system}.default
    inputs.spotifast.packages.${system}.default
  ];
}
