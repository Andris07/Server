# Lets the user start and stop three services without a password.
# Nothing else is allowed. The services themselves do not start at boot.

{
  security.polkit.extraConfig =
  ''
    polkit.addRule(function(action, subject)
    {
      var units = [ "ollama.service", "open-webui.service", "jellyfin.service" ];

      if (action.id == "org.freedesktop.systemd1.manage-units"
          && subject.user == "andris"
          && units.indexOf(action.lookup("unit")) >= 0)
      {
        return polkit.Result.YES;
      }
    });
  '';
}
