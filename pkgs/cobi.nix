scope: with scope;
importPackage (attrs: {
  inherit pname;
  version = "0-unstable-2026-11-29";
  src = fetchFromGitHub {
    owner = "jpetrucciani";
    repo = "nix";
    rev = "418b48b59420902cf50eaf272d0822fde529aaeb";
    hash = "sha256-Jwa54/WT2/a2QXAQg3FF9g+o2d2WNPbwBQAnSTQeLfk=";
  };
  pkgs = (import attrs.src { inherit nixpkgs system; });
  passthru.updateScript = unstableGitUpdater { };
})
