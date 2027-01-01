scope: with scope;
importPackage (attrs: {
  inherit pname;
  version = "2.5.0-unstable-2026-12-24";
  src = fetchFromGitHub {
    owner = "manic-systems";
    repo = pname;
    rev = "45aa2149b43dee4f14e149999e6553194c0e20c1";
    hash = "sha256-seIR4yVCQcCjETPQPBMjF0gS7pNZtLJbB8IgsEXSSMk=";
  };
  package = callPackage "${attrs.src}/nix/package.nix" { };
  passthru.updateScript = unstableGitUpdater { tagPrefix = "v"; };
})
