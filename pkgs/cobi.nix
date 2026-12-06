scope: with scope;
importPackage (attrs: {
  inherit pname;
  version = "0-unstable-2026-12-06";
  src = fetchFromGitHub {
    owner = "jpetrucciani";
    repo = "nix";
    rev = "25e0ac4e8560434f14aac4f221969c3ed6df98c2";
    hash = "sha256-+UY40wHPczsTZedifKLZT7j1FwWitJOdgsIQDdxA5kc=";
  };
  pkgs = (import attrs.src { inherit nixpkgs system; });
  passthru.updateScript = unstableGitUpdater { };
})
