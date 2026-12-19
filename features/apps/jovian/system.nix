{ config, lib, inputs, ... }:

let
  cfg = config.custom.jovian;
in
{
  imports = [ inputs.jovian.nixosModules.default ];

  options.custom.jovian = {
    enable = lib.mkEnableOption "Jovian-NixOS Steam Deck UI (Gaming Mode) as a manually launched session";
    user = lib.mkOption {
      type = lib.types.str;
      description = "Local user that Steam runs as in Gaming Mode";
    };
  };

  # Manual launch only: pick "Gaming Mode" in SDDM, or run `start-gamescope-session`
  # from a TTY. No autoStart, so Plasma/SDDM stays the default login.
  # "Switch to Desktop" only closes Steam in this mode (expected).
  #
  # The first launch downloads the Steam Deck client and the update screen looks
  # frozen; wait for it.
  #
  # Gamescope only drives outputs of the GPU it composites on (the AMD iGPU here).
  # The session prefers any external display over the laptop panel (`-O '*',eDP-1`).
  # On g14-laptop only the left USB-C port is wired to the iGPU; HDMI and the right
  # USB-C are on the NVIDIA dGPU and won't show up. Forcing gamescope onto the dGPU
  # was tried and dropped: nvidia-drm rejected its modesets ("Failed to initialize
  # semaphore for plane fence") and flips timed out, so it only worked sometimes.
  config = lib.mkIf cfg.enable {
    jovian.steam = {
      enable = true;
      autoStart = false;
      user = cfg.user;
    };
  };
}
