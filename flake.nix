{
  description = "Rust development shell with rust-src";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs = { nixpkgs, ... }:
    let
      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "x86_64-darwin"
        "aarch64-darwin"
      ];
    in
    {
      devShells = nixpkgs.lib.genAttrs systems (system:
        let
          pkgs = import nixpkgs { inherit system; };
          rustSrc = pkgs.rustPlatform.rustcSrc;
        in
        {
          default = pkgs.mkShell {
            packages = with pkgs; [
              nodejs
              rustc
              cargo
              rustfmt
              clippy
              rust-analyzer
              rustSrc

              alsa-lib
              vulkan-loader
              vulkan-tools

              libudev-zero
              libx11
              libxcursor
              libXi
              libXrandr
              libxkbcommon

              wayland

              libGL
              libxcb
              fontconfig
              mesa
              pango
              atk
              gdk-pixbuf
              glib
              harfbuzz
              fribidi
              freetype
              pkg-config
              systemd
            ];

            RUST_SRC_PATH = "${rustSrc}/library";
            LD_LIBRARY_PATH = with pkgs; lib.makeLibraryPath [
              vulkan-loader
              libx11
              libxi
              libxcursor
              libxkbcommon
              wayland
            ];

          };
        });
    };
}
