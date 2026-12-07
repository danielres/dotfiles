{
  config,
  pkgs,
  inputs,
  ...
}:
{
  imports = [ inputs.umbriel.nixosModules.default ];

  programs.umbriel.enable = true;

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
}
