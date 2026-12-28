{ inputs, ... }:
{
  flake.nixosModules.arcturusPreservationConfig =
    let
      commonMountOptions = [
        "x-gvfs-hide"
        "x-gdu.hide"
      ];
    in
    {
      imports = [
        inputs.preservation.nixosModules.default
      ];

      boot.tmp.cleanOnBoot = true;

      systemd.services.systemd-machine-id-commit = {
        unitConfig = {
          ConditionPathIsMountPoint = [
            ""
            "/persist/etc/machine-id"
          ];
          ConditionPathIsReadWrite = [
            ""
            "/persist/etc/"
          ];
        };
        serviceConfig = {
          ExecStart = [
            ""
            "systemd-machine-id-setup --commit --root /persist"
          ];
        };
      };

      preservation = {
        enable = true;

        preserveAt."/persist" = {
          inherit commonMountOptions;

          files = [
            {
              file = "/etc/machine-id";
              inInitrd = true;
              # how = "symlink";
            }
            "/var/cache/locatedb"
          ];

          directories = [
            {
              directory = "/tmp";
              mode = "1777";
            }
            {
              directory = "/etc/ssh";
              mode = "0755";
              inInitrd = true;
            }
            {
              directory = "/var/lib/noctalia-greeter";
              user = "greeter";
              group = "greeter";
              mode = "0750";
            }
            "/etc/lact"
            "/var/lib/flatpak"
            "/var/lib/nixos"
            "/var/lib/OpenRGB"
            "/var/lib/sbctl"
            "/var/lib/systemd/timers"
            "/var/log"
            "/var/lib/bluetooth"
            "/etc/NetworkManager/system-connections"
            "/var/lib/libvirt"
            "/etc/libvirt"
          ];

          users.manuel = {
            inherit commonMountOptions;

            files = [
            ];

            directories = [
              ".local/share/nix"

              "Downloads"
              "Pictures"
              "Repos"

              ".nixconf"

              ".cache/nix"
              ".cache/tldr"
              ".cache/fontconfig"
              ".cache/ProtonPlus"

              ".config/Bitwarden CLI"
              ".config/calcure"
              ".config/discord"
              ".config/kdeconnect"
              ".config/OpenRGB"
              ".config/OrcaSlicer"
              ".config/QIDIStudio"
              ".config/qobuz-dl"
              {
                directory = ".config/sops";
                mode = "0700";
              }
              ".config/zen"
              ".config/Proton"
              ".config/qBittorrent"
              ".local/share/qBittorrent"

              ".thunderbird"

              ".local/share/fish"
              ".local/share/zoxide"

              {
                directory = ".local/share/keyrings";
                mode = "0700";
              }

              ".local/state/noctalia"
              ".local/state/wireplumber"

              ".gemini"

              #flatpaks
              ".local/share/flatpak"
              ".var/app"

              #Games
              "Games"
              ".local/share/Steam"
              ".steam"

              ".factorio"
              ".config/EgoSoft"

              ".config/openmw"
              ".local/share/openmw"

              ".local/share/Hytale"
              ".local/share/hytale-launcher"

              ".config/Necesse"

              ".config/AmethystModManager"
              ".local/share/AmethystModManager"

              ".local/share/Terraria"

              ".config/unity3d"

            ];
          };
        };

        preserveAt."/mnt/storage/persist".users.manuel = {
          inherit commonMountOptions;

          directories = [
            "Documents"
            "Music"
          ];
        };
      };
    };
}
