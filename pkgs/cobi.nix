scope: with scope;
importPackage (attrs: {
  inherit pname;
  version = "0-unstable-2026-12-03";
  src = fetchFromGitHub {
    owner = "jpetrucciani";
    repo = "nix";
    rev = "c1dd887277d741e11e837cae94768465a65b0ec7";
    hash = "sha256-rjJYotzJ9oASbr0WoruISO+gBLI1gLWoU3s6luftpQw=";
  };
  pkgs = (import attrs.src { inherit nixpkgs system; });
  passthru.updateScript = unstableGitUpdater { };
})
