# Secret storage: Proton VPN, GitHub Desktop and VS Code keep their logins here.
# It is unlocked automatically when logging in through Ly.

{
  services.gnome.gnome-keyring.enable = true;
  security.pam.services.ly.enableGnomeKeyring = true;
}
