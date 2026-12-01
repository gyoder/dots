{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    age
    gitleaks
    gnupg
    nh
    nix-tree
    nixd
    nixfmt
    sops
    ssh-to-age
    chawan
  ];
}
