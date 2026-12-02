{ config, pkgs, ... }:
{
  imports =
    [
      ./hardware-configuration.nix
      ../../modules/kanata.nix
      ../../modules/syncthing.nix
      ../../modules/i3.nix
      ../../modules/bootloader.nix
      ../../modules/locale.nix
      ../../modules/flex.nix
      ../../modules/dev.nix
      ../../modules/io.nix
      ../../modules/eyepatch.nix
      ../../modules/docker.nix
      ../../modules/firewall.nix
    ];

  networking.hostName = "nixos"; # Define your hostname.

  nix.settings.auto-optimise-store = true;
  hardware.bluetooth.enable = true;
  hardware.bluetooth.powerOnBoot = true;


  networking.networkmanager.enable = true;

  services.libinput.touchpad = {
    disableWhileTyping = true;
  };

  environment.variables = rec {
    XDG_CACHE_HOME  = "$HOME/.cache";
    XDG_CONFIG_HOME = "$HOME/.config";
    XDG_DATA_HOME   = "$HOME/.local/share";
    XDG_STATE_HOME  = "$HOME/.local/state";
  };

  services.xserver.xkb = {
    layout = "br";
    variant = "thinkpad";
  };

  console.keyMap = "br-abnt2";

  services.printing.enable = true;

  nix.settings.experimental-features = ["nix-command" "flakes"];

  programs.zsh.enable = true;
  users.users.bella = {
    isNormalUser = true;
    description = "Isabella Oliveira";
    extraGroups = [ "networkmanager" "wheel" "docker"];
    shell = pkgs.zsh;
  };

  nixpkgs.config = {
    allowUnfree = true;
  };

  environment.systemPackages = with pkgs; [
    neovim
    tmux
    networkmanager
    networkmanagerapplet
    unzip
    lynx
    pkg-config
    pkgs.pkg-config
    sutils
    trash-cli
    md2pdf
    dysk
    syncthing
    keepassxc
    gh
    alacritty
    rofi
    htop
    librewolf
    kdePackages.okular
    brmodelo
    mars-mips
    unixtools.netstat
    librewolf
    acpi
    nchat
    obsidian
    anki
  ];
  services.blueman.enable = true;

  system.stateVersion = "24.11";
}
