How to work it out from scratch

Start minimal. Write just fetchurl plus wrapType2, with a fake hash (lib.fakeHash) so Nix tells you the real one. Build it and confirm result/bin/<name> runs the app. Check the binary name with ls result/bin.



{ appimageTools, fetchurl }:
let
  pname = "nuclear";
  version = "0.6.30";

  src = fetchurl {
    url = "https://github.com/nukeop/nuclear/releases/download/v${version}/nuclear-v${version}.AppImage";
    hash = "sha256-he1uGC1M/nFcKpMM9JKY4oeexJcnzV0ZRxhTjtJz6xw=";
  };
in
appimageTools.wrapType2 { inherit pname version src; }




Look inside the AppImage. Use appimageTools.extract as you did, or ./Thing.AppImage --appimage-extract to unpack it into squashfs-root/. Then run find . -name '*.desktop' and find . -name '*.png' -o -name '*.svg' to see what you can copy. That ls of the extracted store path is exactly what solved your error.


Read the .desktop file. cat it to see the Exec= and Icon= lines. Exec has to call the name of your wrapper binary, which is why the original recipe uses substituteInPlace or sed on it.
Copy a nearby example. Search nixpkgs for wrapType2 (github.com/NixOS/nixpkgs, search appimageTools.wrapType2 extraInstallCommands). Hundreds of packages follow the same pattern, so you can match your case to one. The nixpkgs manual also has an appimageTools section.

The rule of thumb is that the mechanical parts (hash, URL, wrapType2) are always the same, and the extraInstallCommands paths are always just whatever you find inside the extracted AppImage.
