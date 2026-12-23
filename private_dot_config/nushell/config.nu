# config.nu
#
# Installed by:
# version = "0.112.2"
#
# This file is used to override default Nushell settings, define
# (or import) custom commands, or run any other startup tasks.
# See https://www.nushell.sh/book/configuration.html
#
# Nushell sets "sensible defaults" for most configuration settings, 
# so your `config.nu` only needs to override these defaults if desired.
#
# You can open this file in your default editor using:
#     config nu
#
# You can also pretty-print and page through the documentation for configuration
# options using:
#     config nu --doc | nu-highlight | less -R

if (which zoxide | is-not-empty) {
  mkdir ($nu.default-config-dir | path join "autoload")

  let zoxide_cache = ($nu.default-config-dir | path join "autoload/zoxide.nu")
  zoxide init nushell | save -f $zoxide_cache
}

$env.config.buffer_editor = "nvim"
$env.config.show_banner = false
$env.EDITOR = "nvim"
$env.config.auto_pairs.enable = true

let nix_bin = $"($env.HOME)/.nix-profile/bin"
if ($nix_bin | path exists) {
  $env.PATH = ($env.PATH | prepend $nix_bin)
}

$env.PATH = ($env.PATH | prepend ($env.HOME | path join ".local" "bin"))

const cargo_env = if ( $"($nu.home-dir)/.cargo/env.nu" | path exists ) {
  $"($nu.home-dir)/.cargo/env.nu"
}

source $cargo_env

$env.JAVA_HOME = "/usr/lib/openjdk-25/"
$env.PATH = ($env.PATH | prepend $"($env.JAVA_HOME)/bin")

$env.PATH = ($env.PATH | prepend "~/.dotnetup/")
$env.DOTNET_CLI_TELEMETRY_OUTPUT = 1
$env.DOTNET_ROOT = "~/.local/share/dotnetup/dotnet"

$env.PATH = ($env.PATH | prepend [
  "~/.dotnetup"
  "~/.local/share/dotnetup/dotnet"
])
