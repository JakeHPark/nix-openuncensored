{
  appimageTools,
  fetchurl,
  lib,
  makeDesktopItem,
}:

let
  pname = "openuncensored";
  version = "0.1.81";
  src = fetchurl {
    url = "https://github.com/OpenUncensored/desktop/releases/download/v${version}/OpenUncensored-${version}-linux-x86_64.AppImage";
    hash = "sha256-rePDB7Z4dn16XQ/NEp4ra+loXnxnTx5C4UtwtCV43DU=";
  };

  contents = appimageTools.extract { inherit pname version src; };

  desktopItem = makeDesktopItem {
    name = pname;
    desktopName = "OpenUncensored";
    comment = "Chat with AI models and edit images";
    exec = pname;
    icon = "${contents}/${pname}.png";
    startupWMClass = pname;
    categories = [ "Utility" ];
  };
in
appimageTools.wrapAppImage {
  inherit pname version contents;
  passthru.updateScript = ./update.sh;

  extraInstallCommands = ''
    mkdir -p "$out/share/icons"
    cp -r ${contents}/usr/share/icons/hicolor "$out/share/icons/"
    ln -s ${desktopItem}/share/applications "$out/share/applications"
  '';

  meta = {
    description = "Desktop chat, coding agent, and image editor for OpenUncensored";
    homepage = "https://openuncensored.com/";
    license = lib.licenses.mit;
    mainProgram = pname;
    platforms = [ "x86_64-linux" ];
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
  };
}
