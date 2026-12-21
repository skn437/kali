#!/usr/bin/bash

set -e

brew_prepare() {
  brew update && brew upgrade -y && brew autoremove && brew cleanup
}

package_install() {
  printf "'%s' Installed! ✅ \n" "$1"
}

server_engine() {
  # NGINX
  brew install nginx -y

  # Turso DB
  brew trust --formula libsql/sqld/sqld
  brew trust --formula tursodatabase/tap/turso
  brew install tursodatabase/tap/turso -y

  # Kafka: It automatically installs `Zookeeper` to its latest version
  brew install kafka -y

  package_install "Server Engine"
}

brew_prepare && server_engine
