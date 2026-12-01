{
  host,
  config,
  lib,
  pkgs,
  inputs,
  ...
}:
{
  imports = [
    ../common.nix
    inputs.nixos-apple-silicon.nixosModules.default
    ../modules/hopper-tools.nix
    ../modules/nixos-base.nix
    ../modules/terminal.nix
    ../modules/tailscale.nix
    ../modules/users.nix
  ]
  ++ lib.optional (builtins.pathExists ./hardware-configurations/hopper.nix) ./hardware-configurations/hopper.nix;

  assertions = [
    {
      assertion =
        config.fileSystems ? "/" && config.fileSystems ? ${config.boot.loader.efi.efiSysMountPoint};
      message = "Hopper needs its generated hardware configuration in hosts/hardware-configurations/hopper.nix, with mounts for / and the Asahi EFI system partition.";
    }
  ];

  boot.loader = {
    systemd-boot = {
      enable = true;
      configurationLimit = 5;
    };
    efi.canTouchEfiVariables = false;
  };

  hardware.asahi.enable = true;

  networking.networkmanager.enable = true;
  networking.networkmanager.wifi.backend = "iwd";

  services = {
    openssh.ports = [ 22 ];

    cage = {
      enable = true;
      user = host.user;
      extraArguments = [ "-s" ];
      program = pkgs.writeShellScript "hopper-terminal" ''
        exec ${pkgs.foot}/bin/foot --config=/etc/foot/foot.ini
      '';
    };
  };

  nix.distributedBuilds = lib.mkForce false;

  system.stateVersion = "26.05";
}
