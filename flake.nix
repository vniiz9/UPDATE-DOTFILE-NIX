
{
  description = "Linux From Scratch";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
    skwd-wall.url = "github:liixini/skwd-wall";
    matugen = {
        url = "github:/InioX/Matugen";
  };
    chaotic.url = "github:chaotic-cx/nyx/nyxpkgs-unstable";
    home-manager = {
        url = "github:nix-community/home-manager/release-25.05";
        inputs.nixpkgs.follows = "nixpkgs";
    };
        hyprland.url = "git+https://github.com/hyprwm/Hyprland?submodules=1";
    # where {version} is the hyprland release version
    # or "github:hyprwm/Hyprland?submodules=1" to follow the development branch
        hy3 = {
            url = "github:outfoxxed/hy3"; # where {version} is the hyprland release version
            # or "github:outfoxxed/hy3" to follow the development branch.
            # (you may encounter issues if you dont do the same for hyprland)
            inputs.hyprland.follows = "hyprland";
        };
     };

  outputs = { self, nixpkgs, home-manager, chaotic, hyprland, hy3, skwd-wall, ... }

     @ inputs: {
    formatter."x86_64-linux" = nixpkgs.legacyPackages."x86_64-linux".alejandra;

     nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        specialArgs = {inherit inputs;};
        modules = [ 
            ./configuration.nix
            skwd-wall.nixosModules.default
            chaotic.nixosModules.default
            home-manager.nixosModules.home-manager
           # hyprland.homeManagerModules.default
           {  
		home-manager = {
                   useGlobalPkgs = true;
                   useUserPackages = true;
		   backupFileExtension = "backup";
                   users.vniz = import ./home.nix;
                   extraSpecialArgs = { inherit inputs; };  
                };
             }
           ];
        };
  homeConfigurations = {
   "vniz@nixos" = home-manager.lib.homeManagerConfiguration {
        pkgs = nixpkgs.legacyPackages.x86_64-linux;
        modules = [
            {_module.args = {inherit inputs;};}
            ./home.nix
	];
      };
    };
 };
}
