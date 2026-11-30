scope: with scope;
importPackage (attrs: {
  inherit pname;
  version = "0-unstable-2026-11-30";
  src = fetchFromGitHub {
    owner = "jpetrucciani";
    repo = "nix";
    rev = "5e2163c3da5570cbf1954caf167f279deaca7af3";
    hash = "sha256-og09y/6nRv49uzWmrt7lzPaWtTiFGLu9G832dXuZwbA=";
  };
  pkgs = (import attrs.src { inherit nixpkgs system; });
  passthru.updateScript = unstableGitUpdater { };
})
