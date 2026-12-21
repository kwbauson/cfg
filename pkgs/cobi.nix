scope: with scope;
importPackage (attrs: {
  inherit pname;
  version = "0-unstable-2026-12-21";
  src = fetchFromGitHub {
    owner = "jpetrucciani";
    repo = "nix";
    rev = "14e67a1871ebd46838a836773f3492c4ba16abe5";
    hash = "sha256-l7MZ8E+JItO+fcxrDM+chDVs3VvjTygKnLBPyy5VJSw=";
  };
  pkgs = (import attrs.src { inherit nixpkgs system; });
  passthru.updateScript = unstableGitUpdater { };
})
