{
  description = "Ubuntu desktop pilot with MangoWC and Noctalia";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

  outputs = { nixpkgs, ... }:
    let
      pkgs = nixpkgs.legacyPackages.x86_64-linux;
      desktop = extra: pkgs.buildEnv {
        name = "dotfiles-desktop";
        paths = [ pkgs.mango pkgs.noctalia pkgs.mesa ] ++ extra;
        pathsToLink = [ "/bin" "/share" "/lib/gbm" ];
      };
    in {
      # Non-NixOS GNOME has no /run/opengl-driver for Nix's EGL loader.
      packages.x86_64-linux.wezterm = pkgs.symlinkJoin {
        name = "dotfiles-wezterm";
        paths = [ pkgs.wezterm ];
        nativeBuildInputs = [ pkgs.makeWrapper ];
        postBuild = ''
          for exe in wezterm wezterm-gui; do
            wrapProgram "$out/bin/$exe" \
              --set __EGL_VENDOR_LIBRARY_FILENAMES "${pkgs.mesa}/share/glvnd/egl_vendor.d/50_mesa.json"
          done
          id=org.wezfurlong.wezterm
          launcher="$out/share/applications/$id.desktop"
          unlink "$launcher"
          substitute "${pkgs.wezterm}/share/applications/$id.desktop" "$launcher" \
            --replace-fail "Exec=wezterm" "Exec=$out/bin/wezterm" \
            --replace-fail "Icon=$id" "Icon=$out/share/icons/hicolor/128x128/apps/$id.png"
        '';
      };
      packages.x86_64-linux.default = desktop [];
      packages.x86_64-linux.home = desktop [ pkgs.handy ];
    };
}
