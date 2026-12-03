scope: with scope;
importPackage {
  inherit pname;
  version = "0-unstable-2026-12-03";
  src = fetchFromGitHub {
    owner = "Mic92";
    repo = pname;
    rev = "3ff784e2712f4eb94d8f4525710008c73e050f2d";
    hash = "sha256-RQIgMGGJek6BsiLIS4ahsLx2agij1PQExO9lx7Fd76M=";
  };
  passthru.updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
}
