# Official Open WebUI desktop client (early alpha, not in nixpkgs).
# To update: change the version and copy the new sha512
# from the release's latest-linux.yml file.

{ appimageTools, fetchurl, makeDesktopItem }:

let
  pname = "open-webui-desktop";
  version = "0.1.4";

  desktopItem = makeDesktopItem
  {
    name = pname;
    desktopName = "Open WebUI";
    exec = pname;
    categories = [ "Utility" ];
  };

in

appimageTools.wrapType2
{
  inherit pname version;

  src = fetchurl
  {
    url = "https://github.com/open-webui/desktop/releases/download/v${version}/open-webui_x86_64.AppImage";
    hash = "sha512-jp39usAvxaQtDbwcruDzBpk2s96zO413+6w6PgHsH+6qrfd9iHWPp4zE4g6fVwQSsJe13mC++EPtL7ExG8noXA==";
  };

  extraInstallCommands =
  ''
    install -Dm444 ${desktopItem}/share/applications/*.desktop -t $out/share/applications
  '';
}
