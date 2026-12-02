{
  config,
  pkgs,
  ...
}:
{
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  environment.systemPackages = with pkgs; [
    feh
    alsa-lib
    pavucontrol
    ffmpeg
    arandr
    scrot
    kdePackages.kdenlive
    ardour
    xsel
    xclip
    zip
  ];
}
