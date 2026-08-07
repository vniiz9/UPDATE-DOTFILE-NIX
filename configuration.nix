{ config, lib, pkgs, ... }:

{
  imports =
    [ 
      ./host/config/audio.nix
      ./host/config/flake.nix
      ./host/config/steam.nix
      ./host/vaapi/default.nix
      ./host/pkgs/default.nix
      ./host/de/plasma.nix
      ./host/de/xfce.nix
      ./hardware-configuration.nix
    ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "nixos";

  nix.settings.experimental-features = ["nix-command" "flakes"];

  networking.networkmanager.enable = true;

  nixpkgs.config.alllowUnfree = true;

  time.timeZone = "America/Sao_Paulo";

  boot.supportedFilesystems = [ "ntfs" "exfat" ];  

  console.keyMap = "br-abnt2";

  i18n.defaultLocale = "pt_BR.UTF-8";

     i18n.extraLocaleSettings = {
        LC_ADDREESS = "pt_BR.UTF-8";
        LC_IDENTIFICATION = "pt_BR.UTF-8";
        LC_MEASUREMENT = "pt_BR.UTF-8";
        LC_MONETARY = "pt_BR.UTF-8";
        LC_NAME = "pt_BR.UTF-8";
        LC_NUMERIC = "pt_BR.UTF-8";
        LC_PAPER = "pt_BR.UTF-8";
        LC_TIME = "pt_BR.UTF-8";
 };

  services.xserver.xkb = {
      layout = "br";
      variant = "";
   };

   users.users.vniz = {
     isNormalUser = true;
     shell = pkgs.zsh;
     ignoreShellProgramCheck = true;
     extraGroups = [ "networkmanager" "wheel" ];
     packages = with pkgs; [
       tree
     ];
   };

   users.users.root.ignoreShellProgramCheck = true;

   programs.firefox.enable = true;

   services.xserver.enable = true;

   programs.hyprland = {
    enable = true;
#    withUWSM = true;
    xwayland.enable = true;
  };

  systemd.user.services.waybar.enable = false;

  services.flatpak.enable = true;

  nixpkgs.config.allowUnfree = true;
  
  virtualisation.waydroid.enable = true;
  # Newer kernel versions may need
  virtualisation.waydroid.package = pkgs.waydroid-nftables;

  programs.skwd-wall.enable = true;

  # Enable clipboard sharing
  environment.systemPackages = [ pkgs.wl-clipboard ];
 
  system.stateVersion = "25.11";

}

