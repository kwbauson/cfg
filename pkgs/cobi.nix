scope: with scope;
importPackage (attrs: {
  inherit pname;
  version = "0-unstable-2026-12-15";
  src = fetchFromGitHub {
    owner = "jpetrucciani";
    repo = "nix";
    rev = "370965eb53760187001cb203ad8fb5fbee76bd27";
    hash = "sha256-BJir9iGZC/lOF+iV6PpOXD/XY827RBz7mau3FRhcxC0=";
  };
  pkgs = (import attrs.src { inherit nixpkgs system; });
  passthru.updateScript = unstableGitUpdater { };
})
