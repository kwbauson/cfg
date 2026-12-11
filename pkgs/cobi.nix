scope: with scope;
importPackage (attrs: {
  inherit pname;
  version = "0-unstable-2026-12-10";
  src = fetchFromGitHub {
    owner = "jpetrucciani";
    repo = "nix";
    rev = "84fa7fd4702b50915724ec6bf0ee1d86c2cfc0f0";
    hash = "sha256-/LpIiXGph3lCiNW1IJu+rd771aTTyHhgYIRQ/ePYmoA=";
  };
  pkgs = (import attrs.src { inherit nixpkgs system; });
  passthru.updateScript = unstableGitUpdater { };
})
