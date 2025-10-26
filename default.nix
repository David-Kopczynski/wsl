{ ... }:

{
  system.name = "wsl";
  system.stateVersion = "25.05";

  # Automatically install all configuration from channel and install directory
  imports = builtins.concatMap (
    dir: builtins.map (n: toString dir + "/${n}") (builtins.attrNames (builtins.readDir dir))
  ) ([ ./channels ] ++ [ ./install ]);

  # Automatically keep system clean
  nix.gc.automatic = true;
  nix.gc.options = "--delete-older-than 14d";
}
