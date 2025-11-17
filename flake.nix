{
  description = "A flake for the TenDRA C/C++ compiler";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs }: {
    packages.x86_64-linux.tendra = let
      pkgs = nixpkgs.legacyPackages.x86_64-linux;
    in pkgs.stdenv.mkDerivation {
      name = "tendra";
      src = self;

      buildInputs = [
        pkgs.bmake
        pkgs.gcc
        pkgs.zlib.dev
        pkgs.zlib.out
        pkgs.pkgsi686Linux.glibc.dev
      ];

      buildPhase = ''
        bmake -r TARGETARCH=x32_64
      '';

      installPhase = ''
        mkdir -p $out
        cp -r obj.*-bootstrap/* $out/
      '';
    };
  };
}
