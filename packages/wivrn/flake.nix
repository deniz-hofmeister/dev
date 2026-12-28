{
  description = "WiVRn: stream OpenXR applications to a standalone headset";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs =
    { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs { inherit system; };
    in
    {
      packages.${system} = {
        # wivrn-dashboard, wivrn-server and wivrnctl
        default = pkgs.wivrn;
        # OpenXR runtime with a simulated headset, to test without a Quest
        inherit (pkgs) monado;
      };

      apps.${system}.default = {
        type = "app";
        program = "${pkgs.wivrn}/bin/wivrn-dashboard";
        meta.description = "Open the WiVRn dashboard";
      };

      formatter.${system} = pkgs.nixfmt-tree;
    };
}
