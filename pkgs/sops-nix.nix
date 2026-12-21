scope: with scope;
importPackage {
  inherit pname;
  version = "0-unstable-2026-12-08";
  src = fetchFromGitHub {
    owner = "Mic92";
    repo = pname;
    rev = "031cadb3ecf121a36c6808fd920bc7475e4215e7";
    hash = "sha256-aE8NIdGrZ/b9c6htSyYU7kl9tEXyLayCduCYMewX1Yw=";
  };
  passthru.updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
}
