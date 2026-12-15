{ pkgs, ... }:

let
  # Where this repository is cloned on every machine
  repo = "path:/home/andris/server_repo";

in

{
  programs.bash =
  {
    enable = true;

    shellAliases =
    {
      ll = "ls -lah";

      ollama-on = "systemctl start ollama";
      ollama-off = "systemctl stop ollama";
      webui-on = "systemctl start open-webui";
      webui-off = "systemctl stop open-webui";
      jellyfin-on = "systemctl start jellyfin";
      jellyfin-off = "systemctl stop jellyfin";

      rebuild = "sudo nixos-rebuild switch --flake ${repo}#server";
      update = "nix flake update --flake ${repo}";
    };

    # Git Bash-like prompt that shows the current branch
    initExtra =
    ''
      export PATH="/home/andris/.local/bin:$PATH"
      source ${pkgs.git}/share/bash-completion/completions/git-prompt.sh
      PS1='\[\e[32m\]\u@\h\[\e[0m\]:\[\e[34m\]\w\[\e[33m\]$(__git_ps1 " (%s)")\[\e[0m\]\$ '
    '';
  };
}
