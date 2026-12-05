{
  host,
  lib,
  ...
}:

{
  home = {
    username = host.user;
    homeDirectory = host.home;
  };

  programs.direnv = lib.mkIf (host.name == "hopper") {
    enable = true;
    nix-direnv.enable = true;
  };

  programs.tmux.terminal = lib.mkIf (host.name == "steammachine") (lib.mkForce "tmux-256color");

  imports = [
    ./home/base.nix
    ./home/shell.nix
    ./home/helix.nix
    ./home/tmux.nix
  ]
  ++ lib.optionals (host.name != "steammachine") [
    ./home/ssh.nix
    ./home/vim.nix
    ./home/vcs.nix
  ]
  ++ lib.optional (
    !(builtins.elem host.name [
      "knuth"
      "hopper"
      "steammachine"
    ])
  ) ./home/wezterm.nix
  ++ lib.optional (lib.hasSuffix "-linux" host.system && host.name != "steammachine") ./home/linux.nix
  ++ lib.optional (builtins.elem host.name [
    "turing"
    "cs.purdue.edu"
    "vulcan"
    "dijkstra"
  ]) ./home/langs.nix
  ++ lib.optional (builtins.elem host.name [
    "turing"
    "cs.purdue.edu"
    "dijkstra"
  ]) ./home/typst.nix
  ++ lib.optionals (host.name == "turing") [
    ./home/packages.nix
    ./home/pkgs_mac.nix
    ./home/ghostty.nix
  ]
  ++ lib.optionals (host.name == "lovelace") [
    ./home/packages.nix
    ./home/ghostty.nix
  ]
  ++ lib.optional (host.name == "hopper") ./home/packages.nix;
}
