scope: with scope;
importPackage (attrs: {
  inherit pname;
  version = "0-unstable-2026-12-26";
  src = fetchFromGitHub {
    owner = "jpetrucciani";
    repo = "nix";
    rev = "b69c7e3f03835d98145b319ba969a22ea62f945a";
    hash = "sha256-CM2bNaC1rlfTwEx3qVILK7JNm6Ca5v7UsSH/1PO8yFw=";
  };
  pkgs = (import attrs.src { inherit nixpkgs system; });
  passthru.updateScript = unstableGitUpdater { };
})
