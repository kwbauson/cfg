scope: with scope;
importPackage (attrs: {
  inherit pname;
  version = "0-unstable-2026-12-22";
  src = fetchFromGitHub {
    owner = "jpetrucciani";
    repo = "nix";
    rev = "1cd7933f818d3c49be834f2bd18b1fae038ca6e9";
    hash = "sha256-bX+m4MDwNDDyt/+QYwNHY3b1JWCw2mHeHMEP5+oi0dQ=";
  };
  pkgs = (import attrs.src { inherit nixpkgs system; });
  passthru.updateScript = unstableGitUpdater { };
})
