{
  stdenv,
  # fetchurl,
  libx11,
  libxext,
}:
# nix runs these steps for making this package:
# ./configure, make, make install
# stdenv provides the compiler and make; Apple frameworks are handled separately.
stdenv.mkDerivation {
  pname = "mlx-linux";
  version = "1.0";
  # src = fetchurl {
  #   url = "https://github.com/oussamalahrizi/nixpkgs-registry/releases/download/mlx-v1/mlx-linux.tgz";
  #   sha256 = "95390cf53bec8947c8f8017236684f36dca416b48c7e512fea35e386322b3819";
  # };
  src = ./mlx-linux.tgz;
  buildInputs = [
    libx11
    libxext
  ];
  installFlags = [ "OUTPUT=$(out)" ];
  dontConfigure = true; # no need to search for configure script
}
