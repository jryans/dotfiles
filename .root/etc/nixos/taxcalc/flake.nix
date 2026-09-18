{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-25.11";
    systems.url = "github:nix-systems/default";
  };

  outputs =
    {
      nixpkgs,
      systems,
      ...
    }:
    let
      forEachSystem =
        f:
        nixpkgs.lib.genAttrs (import systems) (
          system:
          f {
            pkgs = import nixpkgs {
              inherit system;
            };
          }
        );
    in
    {
      devShells = forEachSystem (
        { pkgs }:
        {
          default =
            (pkgs.buildFHSEnv {
              name = "taxcalc";
              multiPkgs =
                pkgs: with pkgs; [
                  dbus
                  libdrm
                  expat
                  fontconfig
                  freetype
                  libGL
                  glib
                  libice
                  libkrb5
                  nspr
                  nss
                  pcre2
                  libpng
                  libsm
                  udev
                  xorg.libX11
                  xorg.libxcb
                  libxcb-cursor
                  libxcb-image
                  libxcb-keysyms
                  libxcb-render-util
                  libxcb-wm
                  xorg.libXcomposite
                  xorg.libXdamage
                  xorg.libXext
                  xorg.libXfixes
                  xorg.libXi
                  libxkbcommon
                  libxkbfile
                  xorg.libXrandr
                  xorg.libXrender
                  libxml2_13
                  libxslt
                  xorg.libXtst
                  zlib
                  zstd

                  # Unclear if still needed
                  xorg.libXcursor
                  xorg.xkeyboardconfig

                  # Maybe also...?
                  xorg.libXinerama
                  libxshmfence

                  # Diagnostic
                  lldb
                ];
              runScript = "bash";
              # runScript = "env QTWEBENGINE_DISABLE_SANDBOX=1 ~/Applications/TaxCalc/bin/TaxCalcHub";
            }).env;
        }
      );
    };
}
