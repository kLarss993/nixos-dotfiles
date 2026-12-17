{ config, pkgs, ... }:

let
  home-manager = builtins.fetchTarball "https://github.com/nix-community/home-manager/archive/release-26.11.tar.gz";
in

{
  imports = [
    # Include the results of the hardware scan.
    ./hardware-configuration.nix
    (import "${home-manager}/nixos")
  ];

  networking.networkmanager.enable = true;

  home-manager.useUserPackages = true;
  home-manager.useGlobalPkgs = true;
  home-manager.backupFileExtension = "backup";
  home-manager.users.neklarss = import ./home.nix;

  boot.loader.systemd-boot.enable = true;
  boot.loader.systemd-boot.configurationLimit = 2;

  nix.nixPath = [
    "nixos-config=/etc/nixos/configuration.nix"
    "nixpkgs=/nix/var/nix/profiles/per-user/root/channels/nixos"
  ];  

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  documentation.nixos.enable = false;

  # Desktop session extras
  programs.nm-applet.enable = true;
  programs.firefox.enable = true;  
  programs.niri.enable = true;
  programs.fish.enable = true;

  services.displayManager.sddm = {
    enable = true;
    wayland.enable = true;
  };

  environment.systemPackages = with pkgs; [
    kitty
    neovim
    git
    ripgrep
    lazygit
    gcc
    nodejs
    telegram-desktop
    opencode
    fuzzel
    xwayland-satellite
    lunar-client
    swaybg
    thunar
    tree
  ];

  # Keep a working PAM stack for xscreensaver. dwm does not start a screen
  # locker, but this prevents the "locked out of the session" problem if one
  # is ever launched (LP: /etc/pam.d/xscreensaver missing).
  security.pam.services.xscreensaver.enable = true;

  # Set your time zone.
  time.timeZone = "Europe/Kyiv";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "uk_UA.UTF-8";
    LC_IDENTIFICATION = "uk_UA.UTF-8";
    LC_MEASUREMENT = "uk_UA.UTF-8";
    LC_MONETARY = "uk_UA.UTF-8";
    LC_NAME = "uk_UA.UTF-8";
    LC_NUMERIC = "uk_UA.UTF-8";
    LC_PAPER = "uk_UA.UTF-8";
    LC_TELEPHONE = "uk_UA.UTF-8";
    LC_TIME = "uk_UA.UTF-8";
  };

  nixpkgs.config.allowUnfree = true;

  # Define your user account. Extra groups are merged with modules/user.nix.
  users.users."neklarss" = {
    isNormalUser = true;
    description = "neklarss";
    shell = pkgs.fish;
    extraGroups = [ "networkmanager" "wheel" ];
  };

  # This value defines the first NixOS version installed on this machine.
  system.stateVersion = "26.11";
}
