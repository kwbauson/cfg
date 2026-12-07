scope: with scope;
importPackage {
  inherit pname;
  version = "0-unstable-2026-12-05";
  src = fetchFromGitHub {
    owner = "Mic92";
    repo = pname;
    rev = "c60841d57ffe90c58b845298e873b63cca15afdd";
    hash = "sha256-FvrkC+tXHYwaAMUzBfKDwbQIvxBHfwhRmUEOt8Tr8gc=";
  };
  passthru.updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
}
