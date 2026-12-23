{ lib, ... }:

{
  arch = "x86_64-linux";

  username = "rmlynch";
  homeDirectory = "/home/rmlynch";

  user = {
    email = "robertlynch2012@gmail.com";
  };

  packages = { pkgs, ... }: with pkgs; [
    codex
    swift
    swiftPackages.swiftpm
    pkg-config
    ffmpeg
  ];

  programs = { llm-agents, ... }: {
    opencode = {
      enable = true;
      package = llm-agents.opencode;
      settings = {
        permission = {
          external_directory = {
            "~/.cargo/**" = "allow";
          };
        };
      };
    };
  };
}
