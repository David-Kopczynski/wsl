#!/usr/bin/env bash

echo "{ imports = [ (/. + \"$(realpath $(dirname "$0"))/default.nix\") ]; }" > /etc/nixos/configuration.nix
