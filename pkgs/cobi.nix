scope: with scope;
importPackage (attrs: {
  inherit pname;
  version = "0-unstable-2026-12-11";
  src = fetchFromGitHub {
    owner = "jpetrucciani";
    repo = "nix";
    rev = "40cbc56e08c5c60de1afa3ddbd318e4eea70926d";
    hash = "sha256-PITCAYkb8+BycIY0PnKtdQD8JKKbHz2t7yQTwIrepSw=";
  };
  pkgs = (import attrs.src { inherit nixpkgs system; });
  passthru.updateScript = unstableGitUpdater { };
})
