scope: with scope;
importPackage (attrs: {
  inherit pname;
  version = "0-unstable-2026-12-14";
  src = fetchFromGitHub {
    owner = "jpetrucciani";
    repo = "nix";
    rev = "e5a94a5046b73b3e828b299335f012717c80b6bb";
    hash = "sha256-qazg4JXgp2i1zY01bqfFK9mOPZafs7CG9UhNCt7ZjMA=";
  };
  pkgs = (import attrs.src { inherit nixpkgs system; });
  passthru.updateScript = unstableGitUpdater { };
})
