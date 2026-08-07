{pkgs, config, ...}: 

{
    
 home.packages = with pkgs; [
 
 ## Rice
  rofi-power-menu
  dunst
  rofi
  libnotify
  nitch
  tty-clock
  kdePackages.breeze
  btop
  htop
  playerctl
  swaynotificationcenter

 ## Jogos y games
  mangohud
  goverlay
  hydralauncher
  steam
  heroic

 ## Gráfico
  kdePackages.kdenlive

 ## Internet
  telegram-desktop
  discord
  freetube
  qbittorrent

 ## Acessorios
  fastfetch
  xfce.ristretto
  kdePackages.kdialog
  dialog
  sassc
  glib
  copyq
  zenity
  zoxide
  kitty
  alacritty
  pwvucontrol

 # IDE
  vscodium
  nixd
  zed-editor-fhs
  nil


 ## Multimídia
  gpu-screen-recorder-gtk
  spotify
  strawberry

 ## Sys
  intel-vaapi-driver
  polkit_gnome

 ## Outros
  nix-search-cli
  networkmanagerapplet
  atool
  httpie
  eza
  waydroid
  ];
}
