{
  stdenv,
  fetchurl,
  libx11,
  libxext,
}:
# nix runs these steps for making this package:
# ./configure, make, make install
# stdenv provides the compiler and make; Apple frameworks are handled separately.
stdenv.mkDerivation {
  pname = "mlx-linux";
  version = "1.0";
  src = fetchurl {
    url = "https://github.com/oussamalahrizi/nixpkgs-registry/releases/download/mlx-v1/mlx-linux.tgz";
    sha256 = "94a79e7cf788ad8e196d899ba6516cab2e6675d3d586e62e77715cbec4b10c4e";
  };
  buildInputs = [
    libx11
    libxext
  ];
  installFlags = [ "OUTPUT=$(out)" ];
  dontConfigure = true; # no need to search for configure script
}
