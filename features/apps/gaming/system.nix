{ config, pkgs, ... }:

{
  programs.steam.enable = true;
  programs.gamemode.enable = true;
  programs.gamescope.enable = true;

  # Hori "Lic Pro Controller" (Switch Pro clone, 0f0d:00f6) is missing from the
  # steam-devices rules, so its hidraw node stays root-only and Steam falls back
  # to the generic SDL path (no gyro). Grant the logged-in user access.
  # Must be a package rule numbered < 73: extraRules lands in 99-local.rules,
  # which runs after 73-seat-late.rules applies uaccess, so the tag is ignored
  # (https://github.com/NixOS/nixpkgs/issues/308681).
  services.udev.packages = [
    (pkgs.writeTextFile {
      name = "lic-pro-controller-udev-rules";
      destination = "/etc/udev/rules.d/70-lic-pro-controller.rules";
      text = ''
        KERNEL=="hidraw*", KERNELS=="*0F0D:00F6*", MODE="0660", TAG+="uaccess"
      '';
    })
  ];
}
