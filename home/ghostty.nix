{
  host,
  lib,
  pkgs,
  ...
}:

{
  home.packages = lib.optionals (host.system != "aarch64-darwin") [
    pkgs.ghostty.terminfo
  ];

  programs.ghostty = {
    enable = true;

    package = if host.system == "aarch64-darwin" then pkgs.ghostty-bin else pkgs.ghostty;
    enableFishIntegration = true;

    settings = {
      env = lib.optional (host.system != "aarch64-darwin")
        "TERMINFO=${pkgs.ghostty.terminfo}/share/terminfo";
      clipboard-read = "allow";
      clipboard-write = "allow";
      copy-on-select = true;
      theme = "Rose Pine";
      font-family = "ComicCode Nerd Font SemiBold";
      font-style-italic = "ComicCode Nerd Font Light";
      macos-option-as-alt = "left";
      macos-icon = "blueprint";
      font-feature = [
        "-calt"
        "-liga"
        "-dlig"
      ];
      cursor-click-to-move = true;
      keybind = [
        "global:cmd+grave_accent=toggle_quick_terminal"
        # "alt+i=inspector:toggle"
        "super+t=unbind"
      ];
      quick-terminal-position = "center";
      quick-terminal-animation-duration = 0.1;
    };
  };

}
