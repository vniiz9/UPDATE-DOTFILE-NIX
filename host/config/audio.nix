{config,  pkgs, ...}:

{

 # Enable sound with pipewire.
   hardware.bluetooth = {
    enable = true;
  };

  hardware.pulseaudio = {
    enable = false;
    support32Bit = false;
    # https://nixos.wiki/wiki/Bluetooth#Using_Bluetooth_headsets_with_PulseAudio
    package = pkgs.pulseaudioFull;
  };

  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;

  };

  environment.systemPackages = with pkgs; [
    alsa-utils
    pamixer
    paprefs
    pavucontrol
  ];

}
