{config, pkgs, ...}:

{
   fonts.fontconfig.enable = true;
   home.packages = with pkgs; [
        gnome-font-viewer
        nerd-fonts.jetbrains-mono
        nerd-fonts.ubuntu-mono
        nerd-fonts.ubuntu-sans
        nerd-fonts.dejavu-sans-mono
        nerd-fonts.fira-code
        nerd-fonts.overpass
        inter
        font-awesome
        powerline-fonts
        powerline-symbols
   ];
}
