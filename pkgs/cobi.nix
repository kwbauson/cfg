scope: with scope;
importPackage (attrs: {
  inherit pname;
  version = "0-unstable-2026-12-02";
  src = fetchFromGitHub {
    owner = "jpetrucciani";
    repo = "nix";
    rev = "1ad34395ee4043882f0c59616350866924b8e6bf";
    hash = "sha256-Rf1/GaveOu7RuaxeTIa492whGT1Wz5zzejB+GxOI4Qk=";
  };
  pkgs = (import attrs.src { inherit nixpkgs system; });
  passthru.updateScript = unstableGitUpdater { };
})
