{ pkgs }:
pkgs.haskellPackages.override {
  overrides = self: super: {
    # influxdb-1.9.3.2 caps base < 4.21, which excludes GHC 9.12. nixpkgs
    # marked it broken on 2026-12-23 for that same configure failure.
    influxdb = pkgs.haskell.lib.markUnbroken (pkgs.haskell.lib.doJailbreak super.influxdb);
  };
}
