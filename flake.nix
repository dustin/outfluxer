{
  description = "outfluxer";
  nixConfig.bash-prompt = "\[outfluxer-dev\]$ ";

  inputs.flake-utils.url = "github:numtide/flake-utils";

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem
      (system:
        let pkgs = nixpkgs.legacyPackages.${system}; in
        {
          packages.default = (import ./nix/haskell-packages.nix { inherit pkgs; }).callCabal2nix "outfluxer" self { };
          devShells.default = import ./shell.nix { inherit pkgs; };
        }
      );
}
