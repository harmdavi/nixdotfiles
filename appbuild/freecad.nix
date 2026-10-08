{ pkgs }:

let
  version = "1.0.2"; 
  #https://github.com/FreeCAD/FreeCAD/releases/
in
pkgs.freecad.overrideAttrs (old: {
  inherit version;

  src = pkgs.fetchFromGitHub {
    owner = "FreeCAD";
    repo = "FreeCAD";
    rev = version;
    fetchSubmodules = true; # FreeCAD needs its submodules
    # temporary hash; Nix will tell you the real one
    hash = "sha256-J//O/ABMFa3TFYwR0wc8d1UTA5iSFnEP2thOjuCN+uE=";
  };
})
