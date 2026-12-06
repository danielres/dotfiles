# hibernate.nix

{
#   # logind advertises hibernate
#   services.logind.settings.Login = ''
#     HibernateMode=platform
#     AllowHibernation=yes
#   '';
#

  # polkit lets any user hibernate
  security.polkit.extraConfig = ''
    polkit.addRule(function(a, s) {
      if (a.id == "org.freedesktop.login1.hibernate"
          || a.id == "org.freedesktop.login1.hibernate-multiple-sessions")
        return polkit.Result.YES;
    });
  '';
}

