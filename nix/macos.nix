{
  perSystem = { lib, pkgs, ... }: {
    packages = lib.mkIf pkgs.stdenv.hostPlatform.isDarwin {
      mlx-metal = pkgs.callPackage ../packages/mlx-metal { };
      mlx-opengl = pkgs.callPackage ../packages/mlx-opengl { };
      default = pkgs.callPackage ../packages/mlx-opengl { };
    };
  };
}
