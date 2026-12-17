{ config, pkgs, ... }:

{
  home.username = "neklarss";
  home.homeDirectory = "/home/neklarss";
  home.stateVersion = "26.11";

  # Спільні аліаси для Bash і Fish
  home.shellAliases = {
    nrs = "sudo nixos-rebuild switch -I nixos-config=/etc/nixos/configuration.nix";
  };

  programs.bash = {
    enable = true;
    initExtra = ''
      export PS1=' \[\e[97m\]\u\[\e[0m\]@\W:'
    '';
  };

 programs.fish = {
    enable = true;
    functions = {
      fish_prompt = ''
        set_color brwhite
        echo -n $USER
        set_color normal
        echo -n "/" (prompt_pwd --full-length-dirs=1) ":"
      '';
    };
    interactiveShellInit = ''
      set fish_greeting
      set -g fish_color_normal white
      set -g fish_color_command white
      set -g fish_color_param white
      set -g fish_color_quote white
      set -g fish_color_error red --bold
    '';
  }; 
  
  programs.kitty = {
    enable = true;
    settings = {
      confirm_os_window_close = 0;
      font_size = 15.0;
      hide_window_decorations = "yes";
      background_opacity = 0.5;
    };
  };

  home.packages = with pkgs; [
    bat
  ];
}

