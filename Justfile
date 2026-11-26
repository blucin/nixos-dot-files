# NixOS dotfiles — system maintenance recipes
# Use `just <recipe>` to run a command; override host with `just rebuild host=thinkpad`

default:
  @just --list

# Host to operate on (default: camelot)
host := "turing"

# Build and switch to new generation
rebuild:
  sudo nixos-rebuild switch --flake .#{{host}}

# Dry-run rebuild (fail on errors, no changes)
test:
  sudo nixos-rebuild dry-run --flake .#{{host}}

# Deploy to a remote host over SSH
deploy:
  nix run nixpkgs#nixos-rebuild -- switch --flake .#{{host}} --target-host root@{{host}}

# Update flake.lock (all inputs)
update:
  nix flake update

# Garbage collect unreachable store paths (user-safe, no sudo)
gc:
  nix store gc

# Full cleanup: delete old generations + gc + deduplicate store
clean:
  sudo nix-collect-garbage -d
  sudo nix store optimise

# List system generations
generations:
  sudo nixos-rebuild list-generations

# Delete generations older than N days (default: 7)
clean-old gens="7":
  sudo nix-collect-garbage --delete-older-than {{gens}}d

# Show nix store disk usage per path
store-size:
  nix store du

# Deduplicate nix store
optimise:
  sudo nix store optimise
