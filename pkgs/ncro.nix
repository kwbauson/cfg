scope: with scope;
importPackage (attrs: {
  inherit pname;
  version = "2.4.0-unstable-2026-12-07";
  src = fetchFromGitHub {
    owner = "manic-systems";
    repo = pname;
    rev = "e82b98d0523ba5938d4a57fed85beed6c242c538";
    hash = "sha256-f+3L7kZaA75zZRtdYDAhc9wMw9WtY1qN1fB44JPpk0o=";
  };
  package = callPackage "${attrs.src}/nix/package.nix" { };
  passthru.updateScript = unstableGitUpdater { tagPrefix = "v"; };
})
