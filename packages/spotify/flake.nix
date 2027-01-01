{
  description = "Spotify desktop client";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs =
    { self, nixpkgs }:
    let
      # Spotify only ships an x86_64 Linux client.
      system = "x86_64-linux";
      pkgs = import nixpkgs {
        inherit system;
        config.allowUnfree = true;
      };
    in
    {
      packages.${system}.default = pkgs.spotify;

      apps.${system}.default = {
        type = "app";
        program = "${pkgs.spotify}/bin/spotify";
        meta.description = "Launch Spotify";
      };

      formatter.${system} = pkgs.nixfmt-tree;
    };
}
