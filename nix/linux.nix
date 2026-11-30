{
  perSystem = { lib, pkgs, ... }: {
    packages = lib.mkIf pkgs.stdenv.hostPlatform.isLinux {
      default = pkgs.callPackage ../packages/mlx-linux { };
    };
  };
}
