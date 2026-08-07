{ config, pkgs, inputs, ... }:

{
 imports =
  [
   ./home/programs/kitty/default.nix
   ./home/programs/fastfetch/default.nix 
   ./home/programs/pkgs/default.nix
   ./home/programs/firefox/default.nix
   ./home/system/fonts/default.nix
   ./home/system/wm/hyprland.nix
   ./home/system/shell/zsh.nix
   inputs.matugen.nixosModules.default
 ];

   # User
   home.username = "vniz";
   home.homeDirectory = "/home/vniz";

   # Programs
   programs.home-manager.enable = true;
   programs.zsh.enable = true;
   programs.git.enable = true;
   nixpkgs.config.allowUnfree = true;
   programs.matugen.enable = true;

   programs.neovim = {
      enable = true;
      defaultEditor = true;
      viAlias = true;
      vimAlias = true;
      withNodeJs = true;
      withPython3 = true;
   };
   # Version
   home.stateVersion = "25.05";
}
