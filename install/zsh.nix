{ pkgs, ... }:

{
  programs.zsh.enable = true;
  programs.zsh = {

    # General configuration
    autosuggestions.enable = true;
    syntaxHighlighting.enable = true;

    # Theming
    ohMyZsh.enable = true;
    ohMyZsh.theme = "robbyrussell";
  };

  users.defaultUserShell = with pkgs; zsh;
  environment.shells = with pkgs; [ zsh ];
}
