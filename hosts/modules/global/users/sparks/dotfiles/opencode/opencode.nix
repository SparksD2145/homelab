{ pkgs, config, ... }:
{
  home-manager.users.sparks = {
    programs.opencode = {
      enable = true;
      settings = builtins.fromJSON (builtins.readFile ./opencode.json);
    };
  };

  # OpenCode Authentication config
  sops.secrets.LOCALAI_API_KEY = {
    mode = "0440";
    owner = config.users.users.sparks.name;
    group = config.users.users.sparks.group;
    sopsFile = ./auth.sops.yaml;
    path = "/home/sparks/.config/opencode/localai-auth.txt";
    key = "localai";
    format = "yaml";
  };

  # OpenCode Authentication config
  sops.secrets.AI_9ROUTER_API_KEY = {
    mode = "0440";
    owner = config.users.users.sparks.name;
    group = config.users.users.sparks.group;
    sopsFile = ./auth.sops.yaml;
    path = "/home/sparks/.config/opencode/9router-auth.txt";
    key = "9router";
    format = "yaml";
  };

  sops.secrets.VAULT_CORTEX_TOKEN = {
    mode = "0440";
    owner = config.users.users.sparks.name;
    group = config.users.users.sparks.group;
    sopsFile = ./auth.sops.yaml;
    path = "/home/sparks/.config/opencode/vault-cortex-auth.txt";
    key = "vault-cortex";
    format = "yaml";
  };
}
