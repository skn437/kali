#!/usr/bin/bash

set -e

brew_prepare() {
  brew update && brew upgrade -y && brew autoremove && brew cleanup
}

package_install() {
  printf "'%s' Installed! ✅ \n" "$1"
}

devtools() {
  # Fastfetch
  brew install fastfetch -y

  # YQ & XMLStarlet
  brew install yq xmlstarlet -y

  # Dive
  brew install dive -y

  # Package Config
  brew install pkgconf -y

  # Watchman
  brew install watchman -y

  #RipGrep
  brew install ripgrep -y

  package_install "Devtools"
}

rust_tools() {
  # Cargo Binstall
  brew install cargo-binstall -y

  # Rust Owl
  #cargo binstall rustowl

  # Trunk
  brew install trunk -y
}

brew_prepare && devtools && rust_tools
