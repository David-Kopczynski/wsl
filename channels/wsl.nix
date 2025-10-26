{ ... }:

{
  imports = [ <nixos-wsl/modules> ];

  # Enable WSL tools
  wsl.enable = true;
  wsl.defaultUser = "nixos";
}
