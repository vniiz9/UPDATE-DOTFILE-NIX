{ config, pkgs, ... }:

{
  services.xserver.desktopManager.xfce = {
     enable = true;
     enableWaylandSession = true;
    };

 programs.thunar.plugins = with pkgs.xfce; [
    thunar-archive-plugin
    thunar-volman
    thunar
];
  services.tumbler.enable = true;

}
