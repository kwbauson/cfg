scope: with scope;
importPackage (attrs: {
  inherit pname;
  version = "2.4.0-unstable-2026-12-14";
  src = fetchFromGitHub {
    owner = "manic-systems";
    repo = pname;
    rev = "36ac0cf849fd88c965d03a0a5359c95e222609e3";
    hash = "sha256-1DxQEE8/Oz1kXK/0/KzMOiic5qoXS31smFMggvhwYUM=";
  };
  package = callPackage "${attrs.src}/nix/package.nix" { };
  passthru.updateScript = unstableGitUpdater { tagPrefix = "v"; };
})
