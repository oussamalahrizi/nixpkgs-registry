{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";

  outputs =
    { self, nixpkgs, ... }:
    let
      forAllSystems = nixpkgs.lib.genAttrs [
        "aarch64-darwin"
        "x86_64-darwin"
        "x86_64-linux"
      ];
    in
    {
      packages = forAllSystems (
        system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
          mlxOpenGL = pkgs.callPackage ./packages/opengl/mlx-macos-opengl.nix { };
          mlxMetal = pkgs.callPackage ./packages/metal/mlx-macos-metal.nix { };
          mlxLinux = pkgs.callPackage ./packages/linux/mlx-linux.nix { };
        in
        if pkgs.stdenv.hostPlatform.isLinux then
          {
            default = mlxLinux;
            mlx-linux = mlxLinux;
          }
        else
          {
            default = mlxOpenGL;
            mlx-opengl = mlxOpenGL;
            mlx-metal = mlxMetal;
          }
      );

      devShells = forAllSystems (
        system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
          mlxPackages = self.packages.${system};
        in
        if pkgs.stdenv.hostPlatform.isLinux then
          {
            default = pkgs.mkShell {
              buildInputs = [
                mlxPackages.mlx-linux
                pkgs.libx11
                pkgs.libxext
              ];
            };
          }
        else
          {
            default = pkgs.mkShell {
              buildInputs = [
                mlxPackages.mlx-opengl
                pkgs.zlib
              ];
            };
            metal = pkgs.mkShell {
              buildInputs = [
                mlxPackages.mlx-metal
                pkgs.zlib
              ];
            };
          }

      );
    };
}
