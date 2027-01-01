scope: with scope;
importPackage (attrs: {
  inherit pname;
  version = "0-unstable-2027-01-01";
  src = fetchFromGitHub {
    owner = "jpetrucciani";
    repo = "nix";
    rev = "aa1300599ecde373cee4f54a95a89f79ffb37c6d";
    hash = "sha256-6QXf4LDHUPC2LpaRzNdeE8eF6ewVuaGW/iWQbjvQ3H0=";
  };
  pkgs = (import attrs.src { inherit nixpkgs system; });
  passthru.updateScript = unstableGitUpdater { };
})
