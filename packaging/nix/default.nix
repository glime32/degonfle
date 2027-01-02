{ lib, rustPlatform, fetchFromGitHub }:

rustPlatform.buildRustPackage rec {
  pname = "degonfle";
  version = "0.1.1";

  src = fetchFromGitHub {
    owner = "glime32";
    repo = "degonfle";
    rev = "v${version}";
    hash = "@SRC_SRI@";
  };

  cargoLock.lockFile = "${src}/Cargo.lock";

  meta = {
    description = "Gzip compressor and decompressor written from scratch";
    homepage = "https://github.com/glime32/degonfle";
    license = lib.licenses.mit;
    mainProgram = "degonfle";
  };
}
