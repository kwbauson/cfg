scope: with scope;
importPackage (attrs: {
  inherit pname;
  version = "0-unstable-2026-12-16";
  src = fetchFromGitHub {
    owner = "jpetrucciani";
    repo = "nix";
    rev = "7e05fa75c52546d1ddd5194ddb117626671abfeb";
    hash = "sha256-DMKCQgQIWQC2jgESdPvfA21v78kN+BGfztgUxge08kU=";
  };
  pkgs = (import attrs.src { inherit nixpkgs system; });
  passthru.updateScript = unstableGitUpdater { };
})
