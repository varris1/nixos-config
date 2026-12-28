{ self, inputs, ... }:
{
  flake.nixosModules.overlays = { pkgs, ... }: {
    nixpkgs.overlays = [
      #external overlays
      inputs.firefox-addons.overlays.default

      #custom overlays
      (final: prev: {

        openmw = prev.openmw.overrideAttrs (old: {
          version = "git";
          src = inputs.openmw-git;
          buildInputs = (old.buildInputs or [ ]) ++ [ prev.glm ];
          cmakeFlags = (old.cmakeFlags or [ ]) ++ [
            (prev.lib.cmakeBool "OPENMW_USE_SYSTEM_GLM" true)
          ];
        });

        amethyst-mod-manager = prev.amethyst-mod-manager.overrideAttrs (old: {
          amethyst_filegraph = old.amethyst_filegraph.overrideAttrs (fOld: {
            buildInputs = (fOld.buildInputs or [ ]) ++ [ prev.sqlite ];
          });
        });

        qidi-studio =
          let
            version = "2.04.01.11";
            pname = "qidi-studio";
            src = prev.fetchurl {
              url = "https://github.com/QIDITECH/QIDIStudio/releases/download/v${version}/QIDIStudio_v0${version}_Ubuntu24.AppImage";
              hash = "sha256-+Uj0S4BOASST+3MqcFNdW1dBQeMxNC5btMUiNVxFs3g=";
            };
            appimageContents = prev.appimageTools.extract {
              inherit version pname src;
            };
          in
          prev.appimageTools.wrapType2 {
            inherit pname version src;
            extraPkgs = pkgs: [
              pkgs.libsoup_3
              pkgs.webkitgtk_4_1
            ];
            nativeBuildInputs = [ prev.makeWrapper ];
            extraInstallCommands = ''
              install -m 444 -D ${appimageContents}/QIDIStudio.desktop $out/share/applications/QIDIStudio.desktop
              install -m 444 -D ${appimageContents}/QIDIStudio.png \
                $out/share/icons/hicolor/scalable/apps/QIDIStudio.png
              substituteInPlace $out/share/applications/QIDIStudio.desktop \
                --replace-fail 'Exec=AppRun' 'Exec=qidi-studio'
              wrapProgram "$out/bin/qidi-studio" \
                --set-default WEBKIT_DISABLE_COMPOSITING_MODE 0 \
                --set-default WEBKIT_DISABLE_DMABUF_RENDERER 0
            '';
          };
      })
    ];
  };
}
