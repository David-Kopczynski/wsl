#!/usr/bin/env bash

echo "{ imports = [ (/. + \"$(dirname "$0")/default.nix\") ]; }" > /etc/nixos/configuration.nix
