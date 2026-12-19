{ config, pkgs, lib, ... }:

{
  home.packages = with pkgs; [
    heroic
    #protonup-qt
    #mangohud
    eden
    rclone # for syncing game saves from saves server
    (retroarch.withCores (cores: with cores; [
      #melondsds       # Nintendo DS
      #gambatte        # Game Boy / Game Boy Color
      #mgba            # Game Boy Advance
      dolphin         # GameCube / Wii
      mupen64plus     # Nintendo 64 (Mupen64Plus-Next)
      #snes9x          # SNES
      #genesis-plus-gx # Mega Drive / Genesis
      #ppsspp          # PSP
      #fbneo           # Arcade (FinalBurn Neo)
      #mame2003        # Arcade (MAME 2003)
    ]))
    # cemu
  ];

  # Apps launched from Steam Big Picture opened behind it and couldn't be raised.
  # Cause: the Krohnkite tiling script (installed in ~/.local/share/kwin/scripts)
  # defaults to tiledWindowsLayer=0, which sets "keep below" on every tiled window.
  # Big Picture is fullscreen (not tiled), so every other window stayed under it.
  # 1 = normal layer: no keep-above/below, so Alt+Tab (controller: Guide/Home +
  # Start) can raise any window. Written with kwriteconfig6 so the rest of
  # kwinrc stays editable in System Settings. Krohnkite reads it on (re)load.
  home.activation.krohnkiteTiledWindowsNormalLayer = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    run ${pkgs.kdePackages.kconfig}/bin/kwriteconfig6 --file kwinrc \
      --group Script-krohnkite --key tiledWindowsLayer 1
  '';

  /*home.file.".config/retroarch/shaders/shaders_slang" = {
    source = "${pkgs.libretro-shaders-slang}/share/libretro/shaders/shaders_slang";
  };*/
}
