{
  fetchurl,
  appimageTools,
}:

let
  version = "1.1.0";
  pname = "freecad";

  src = fetchurl {
    url = "https://github.com/FreeCAD/FreeCAD/releases/download/${version}/FreeCAD_${version}-Linux-x86_64-py311.AppImage";
    hash = "sha256-74XxcfLQnuyT81i8ScFzDTP3K/vTU+ZGVgmzDkWs8vA=";
  };

  appimageContents = appimageTools.extract {
    inherit pname version src;
  };
in
appimageTools.wrapType2 {
  inherit pname version src;

  extraInstallCommands = ''
    install -m 444 -D ${appimageContents}/org.freecad.FreeCAD.desktop \
      $out/share/applications/${pname}.desktop

    sed -i 's|^Exec=.*|Exec=${pname} %F|' \
      $out/share/applications/${pname}.desktop

    install -m 444 -D ${appimageContents}/org.freecad.FreeCAD.svg \
      $out/share/icons/hicolor/scalable/apps/org.freecad.FreeCAD.svg
  '';
}
