scope: with scope;
importPackage (attrs: {
  inherit pname;
  version = "2.4.0-unstable-2026-11-30";
  src = fetchFromGitHub {
    owner = "manic-systems";
    repo = pname;
    rev = "d70955e7cfea5e7362b611d40fa534dcd7860a39";
    hash = "sha256-J7juFDBeOrdS3HHScHLAW/mkqHdGNOyFNZ7hsCq9yJQ=";
  };
  package = callPackage "${attrs.src}/nix/package.nix" { };
  passthru.updateScript = unstableGitUpdater { tagPrefix = "v"; };
})
