scope: with scope;
importPackage (attrs: {
  inherit pname;
  version = "0-unstable-2026-12-01";
  src = fetchFromGitHub {
    owner = "jpetrucciani";
    repo = "nix";
    rev = "e593698619d35cf8470be272120db942c8d5376d";
    hash = "sha256-OjzrBglCAnducFC0egXSklxX43ZEiHHTbt4UgMnOV8w=";
  };
  pkgs = (import attrs.src { inherit nixpkgs system; });
  passthru.updateScript = unstableGitUpdater { };
})
