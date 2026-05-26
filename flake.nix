{
  description = "A simple, secure MCP-to-OpenAPI proxy server";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs }:
    let
      supportedSystems = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ];
      forAllSystems = nixpkgs.lib.genAttrs supportedSystems;
      pkgsFor = system: import nixpkgs { inherit system; };
    in
    {
      packages = forAllSystems (system:
        let
          pkgs = pkgsFor system;
        in
        {
          default = pkgs.callPackage ./package.nix { };
          mcpo = pkgs.callPackage ./package.nix { };
        });

      devShells = forAllSystems (system: {
        default = let
          pkgs = pkgsFor system;
        in
        pkgs.mkShell {
          inputsFrom = [ self.packages.${system}.mcpo ];
          buildInputs = with pkgs; [
            python3
            uv
          ];
        };
      });
    };
}
