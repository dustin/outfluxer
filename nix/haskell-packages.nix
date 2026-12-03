{ pkgs }:
pkgs.haskellPackages.override {
  overrides = self: super: {
    # influxdb-1.9.3.2 caps base < 4.21, which excludes GHC 9.12.
    influxdb = pkgs.haskell.lib.doJailbreak super.influxdb;
  };
}
