{ config, ... }:
{
  # Enable Automatic optimization of nix store.
  nix.optimise.automatic = true;
  nix.optimise.dates = [ "14:00" ];

  # Enable Automatic optimization of nix store at build.
  nix.settings.auto-optimise-store = true;

  # Enable Automatic garbage collection of nix store.
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 15d";
  };

  # Enable nix-command and flakes
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  nix.extraOptions = ''
    !include ${config.sops.secrets.NIX_ACCESS_TOKENS.path}
  '';

  sops.secrets.NIX_ACCESS_TOKENS = {
    sopsFile = ./secret.sops.yaml;
    key = "extra-access-tokens";
    format = "yaml";
    mode = "0440";
    group = "wheel";
  };

  # Enable NCPS Binary Cache
  nix.settings = {
    substituters = [
      "http://ncps.sparks.codes"
      "https://cache.nixos.org"
    ];

    trusted-public-keys = [
      "ncps.sparks.codes:hSpyf1do0Gsut95IqcHJ4X68v9M/3i5KgsFACCf34HQ="
      "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
    ];
  };
}
