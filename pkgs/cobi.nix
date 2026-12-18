scope: with scope;
importPackage (attrs: {
  inherit pname;
  version = "0-unstable-2026-12-18";
  src = fetchFromGitHub {
    owner = "jpetrucciani";
    repo = "nix";
    rev = "2d86cef7abee358614ad6a4eeb3fb97899b251de";
    hash = "sha256-D+8omrY475uRe0jma/8cte93sL3Q+B559bOeHQGqSvE=";
  };
  pkgs = (import attrs.src { inherit nixpkgs system; });
  passthru.updateScript = unstableGitUpdater { };
})
