{ host, inputs }:
{
  config,
  lib,
  pkgs,
  ...
}:

{
  imports = [
    inputs.home-manager.nixosModules.home-manager
    ./modules/hopper-tools.nix
    ./modules/terminal.nix
  ];

  isoImage.edition = "hopper";
  image.fileName = lib.mkForce "${config.image.baseName}.iso";
  installer.cloneConfig = false;
  programs.fish.enable = true;
  users.users.nixos.shell = pkgs.fish;

  nixpkgs.config.allowUnfree = true;
  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    extraSpecialArgs = {
      inherit inputs;
      host = host // {
        user = "nixos";
        home = "/home/nixos";
      };
    };
    users.nixos.imports = [ ./home.nix ];
  };

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  environment.etc."nixos".source = lib.cleanSourceWith {
    src = lib.cleanSource ./.;
    filter =
      path: _:
      let
        name = baseNameOf path;
      in
      !(
        builtins.elem name [
          ".jj"
          "secrets"
        ]
        || lib.hasPrefix "result" name
      );
  };
}
