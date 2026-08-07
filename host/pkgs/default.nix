{config, pkgs, ...}: 

{
 
  environment.systemPackages = with pkgs; [

    # Acessorios
	 fastfetch

    # Rice
	 waybar 
	 waypaper 
 	 hyprpaper 
  	 swaybg 
	 slurp 
	 grim 
	 wl-clipboard 
	 swappy 
	 swayidle 
	 zsh

   ];

}
