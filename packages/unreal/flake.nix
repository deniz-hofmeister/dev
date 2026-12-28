{
  description = "Unreal Engine for Linux (Epic's prebuilt zip) in an FHS runtime environment";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs =
    { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs { inherit system; };

      # Epic's binaries expect /lib64/ld-linux-x86-64.so.2 and distro library
      # names. The engine itself stays outside the store: it is >70 GB and its
      # download needs an Epic login.
      mkFhs =
        name: runScript:
        pkgs.buildFHSEnv {
          inherit name runScript;
          targetPkgs =
            p: with p; [
              # windowing, input, graphics
              libGL
              libxkbcommon
              vulkan-loader
              wayland
              libx11
              libxcb
              libxcomposite
              libxcursor
              libxdamage
              libxext
              libxfixes
              libxi
              libxrandr
              libxrender
              libxscrnsaver
              libxshmfence
              libxtst
              libdrm
              libgbm
              # audio
              alsa-lib
              libpulseaudio
              pipewire
              # embedded browser (CEF) and dialogs
              at-spi2-core
              cairo
              cups
              dbus
              expat
              fontconfig
              freetype
              glib
              gtk3
              nspr
              nss
              pango
              # .NET tools, crash reporter, misc
              icu
              libuuid
              openssl
              stdenv.cc.cc.lib
              udev
              xdg-user-dirs
              xdg-utils
              zlib
            ];
          profile = ''
            # Use the host's NVIDIA driver, and don't let a dev shell's
            # libraries shadow the ones above.
            unset LD_LIBRARY_PATH
            export VK_DRIVER_FILES=''${VK_DRIVER_FILES:-/run/opengl-driver/share/vulkan/icd.d/nvidia_icd.json}
          '';
        };

      # UE_ROOT is the folder that contains Engine/.
      findEngine = ''
        root=''${UE_ROOT:-/mnt/ssd2/unreal/5.9.0}
        bin=$root/Engine/Binaries/Linux
        if [ ! -x "$bin/UnrealEditor" ]; then
          echo "No Unreal Engine at $root; set UE_ROOT to the folder that contains Engine/." >&2
          exit 1
        fi
      '';

      unreal = mkFhs "unreal" (
        pkgs.writeShellScript "unreal-editor" ''
          ${findEngine}
          exec "$bin/UnrealEditor" "$@"
        ''
      );

      unreal-cmd = mkFhs "unreal-cmd" (
        pkgs.writeShellScript "unreal-editor-cmd" ''
          ${findEngine}
          exec "$bin/UnrealEditor-Cmd" "$@"
        ''
      );

      # Any other command in the same environment: UnrealPak, RunUAT.sh, ...
      unreal-run = mkFhs "unreal-run" (
        pkgs.writeShellScript "unreal-run" ''
          if [ "$#" -eq 0 ]; then
            exec bash
          fi
          exec "$@"
        ''
      );
    in
    {
      packages.${system} = {
        default = pkgs.symlinkJoin {
          name = "unreal";
          paths = [
            unreal
            unreal-cmd
            unreal-run
          ];
          meta.mainProgram = "unreal";
        };
        inherit unreal unreal-cmd unreal-run;
      };

      formatter.${system} = pkgs.nixfmt-tree;
    };
}
