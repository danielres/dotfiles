# umbriel-greetd.nix

{
  config,
  pkgs,
  inputs,
  ...
}:
let
  waylandSessions = "${config.services.displayManager.sessionData.desktops}/share/wayland-sessions";
in
{

  imports = [ inputs.umbriel.nixosModules.default ];

  programs.umbriel = {
    enable = true;
  };

  environment.etc."xdg/umbriel/config.toml".text = ''
    [include]
    files = ["${config.programs.umbriel.package}/share/umbriel/config.toml"]

    [general]
    autostart = ["noctalia"]

    [keybinds]
    "Mod+Return" = { action = "spawn ${pkgs.xterm}/bin/xterm", repeat = false }
  '';

  # Noctalia provides the desktop shell in Umbriel sessions.
  systemd.user.services.dms.unitConfig.ConditionEnvironment = "!XDG_CURRENT_DESKTOP=umbriel";

  # # programs.hyprlock = {
  # #   enable = true;
  # # };
  #
  # # Allow hyprlock to authenticate
  # security.pam.services.hyprlock = { };

  # Keyring --------
  programs.seahorse.enable = true; # GUI to inspect/change keyrings
  # programs.dux-shell.enable = true;
  # programs.dux-shell.quickshell.package = inputs.quickshell.packages.${pkgs.stdenv.hostPlatform.system}.quickshell;

  # Start gnome keyring via PAM
  # - for greetd/tuigreet on Hyprland:
  security.pam.services.greetd.enableGnomeKeyring = true;
  # - always enable for the generic login service too:
  security.pam.services.login.enableGnomeKeyring = true;
  # ----------------

  # Noctalia Shell has a settings page called "Hooks" in which you can insert
  # "qs -c noctalia-shell ipc call lockScreen lock" inside the startup hook
  services.greetd = {
    enable = true;
    settings.default_session = {
      command = "${pkgs.tuigreet}/bin/tuigreet --time --user-menu --remember-session --remember --cmd start-umbriel --sessions ${waylandSessions}";
      user = "daniel";
    };
  };

  # xdg.portal = {
  #   enable = true;
  #   # extraPortals = with pkgs; [ xdg-desktop-portal-hyprland ];
  #   extraPortals = [
  #     ##
  #     pkgs.xdg-desktop-portal-gtk
  #     pkgs.xdg-desktop-portal-hyprland
  #   ];
  #
  #   config = {
  #     hyprland = {
  #       default = [ "hyprland" ];
  #     };
  #   };
  # };

  hardware.graphics.enable = true;

  environment.sessionVariables.NIXOS_OZONE_WL = "1";

}
