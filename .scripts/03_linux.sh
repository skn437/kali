#!/usr/bin/bash

set -e

brew_prepare() {
  brew update && brew upgrade -y && brew autoremove && brew cleanup
}

package_install() {
  printf "'%s' Installed! ✅ \n" "$1"
}

c_cpp() {
  # Clang/LLVM
  brew install llvm -y

  # CMake
  brew install cmake -y

  package_install "C/C++"
}

shellscript() {
  # SHFMT
  brew install shfmt -y

  # Shell Check
  brew install shellcheck -y

  package_install "Shell Script"
}

typescript() {
  # TypeScript: It automatically installs `Node` & `Python` to their latest versions
  brew install typescript -y

  # Node.js 24
  brew install node@24 -y

  # Export `Node.js 24` Binary to the "Path"
  echo 'export PATH="/home/linuxbrew/.linuxbrew/opt/node@24/bin:$PATH"' >>"$HOME/.zshrc"

  # Link `Node.js 24`
  brew link --overwrite node@24

  # PNPM, Prettier, Concurrently
  brew install pnpm prettier -y
  npm install -g concurrently

  # Bun.js
  brew trust --formula oven-sh/bun/bun
  brew tap oven-sh/bun
  brew install bun -y

  # Export `Bun.js Binary` to the "Path"
  echo 'export PATH="$HOME/.bun/bin:$PATH"' >>"$HOME/.zshrc"

  package_install "TypeScript"
}

java() {
  # Maven & Gradle: It automatically installs `OpenJDK` To its latest version
  brew install maven gradle -y

  # Open JDK 25
  brew install openjdk@25 -y

  # Export `Java Home` to the "Path"
  echo 'export JAVA_HOME="/home/linuxbrew/.linuxbrew/opt/openjdk@25/libexec"' >>"$HOME/.zshrc"

  # Add `Open JDK 25` to the "Path"
  echo 'export PATH="$JAVA_HOME/bin:$PATH"' >>"$HOME/.zshrc"

  # Link `Open JDK 25`
  brew link --overwrite openjdk@25

  # Make Compiler To Find `Open JDK 25`
  export CPPFLAGS=-I/home/linuxbrew/.linuxbrew/opt/openjdk@25/include

  # Create a maven settings directory
  mkdir -p "$HOME/.m2"

  # Create a gradle settings directory
  mkdir -p "$HOME/.gradle"

  package_install "Java"
}

kotlin() {
  # Kotlin
  brew install kotlin -y

  # Ktlint
  brew install ktlint -y

  package_install "Kotlin"
}

go() {
  # Go
  brew install go -y

  # Export `Go Root` to the "Path"
  echo 'export GOROOT="/home/linuxbrew/.linuxbrew/opt/go/libexec"' >>"$HOME/.zshrc"

  # Add everything to the "Path"
  echo 'export PATH="$GOROOT:$PATH"' >>"$HOME/.zshrc"

  # Go tools
  brew install gopls delve staticcheck -y

  # Go Task, Lefthook & Go Releaser
  brew install go-task lefthook goreleaser -y

  package_install "Go"
}

python() {
  # UV
  brew install uv -y

  # Ruff
  brew install ruff -y

  # PyLint
  brew install pylint -y
}

rust() {
  # Initialize Rust Toolchains
  gnome-terminal -- bash -c "printf 'Preparing to initialize rust... \n' && sudo apt update && sudo apt upgrade -y && sudo apt autoremove -y && curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh && echo 'Rust Installed!'; read -n 1 KEY"

  # SCCache
  brew install sccache -y

  # Add "Rust Binaries" to the "Path"
  echo 'export PATH="$HOME/.cargo/bin:$PATH"' >>"$HOME/.zshrc"

  package_install "Rust"
}

brew_prepare && c_cpp && shellscript && typescript && java && kotlin && go && python && rust
