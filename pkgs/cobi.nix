scope: with scope;
importPackage (attrs: {
  inherit pname;
  version = "0-unstable-2026-12-07";
  src = fetchFromGitHub {
    owner = "jpetrucciani";
    repo = "nix";
    rev = "990a4ab9360c1347f40b54311b6b2832dde9c91c";
    hash = "sha256-xJ4b5VhBPiJQdYwzNLGmy0mHC7V979R2b2uP1rpCYcU=";
  };
  pkgs = (import attrs.src { inherit nixpkgs system; });
  passthru.updateScript = unstableGitUpdater { };
})
