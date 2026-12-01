{
  host,
  lib,
  pkgs,
  ...
}:
{
  home.packages =
    with pkgs;
    [
      inetutils
      net-tools
    ]
    ++ lib.optional (
      !(builtins.elem host.name [
        "knuth"
        "hopper"
      ])
    ) pkgs.ghostty;
}
