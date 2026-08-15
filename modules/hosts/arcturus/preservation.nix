{
  flake.nixosModules.arcturusPreservationConfig =
    { inputs, ... }:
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
          ];

          directories = [
            {
              directory = "/tmp";
              mode = "1777";
            }
            "/var/lib/nixos"
            "/var/lib/sbctl"
            "/var/lib/flatpak"
            "/var/lib/systemd/timers"
            "/var/log"
            "/var/lib/bluetooth"
            "/etc/NetworkManager/system-connections"
            "/var/lib/noctalia-greeter"
          ];

          users.manuel = {
            inherit commonMountOptions;

            files = [
            ];

            directories = [
              "Downloads"
              "Pictures"
              "Repos"

              ".nixconf"

              ".cache/nix"
              ".cache/tldr"
              ".cache/fontconfig"

              ".config/Bitwarden CLI"
              ".config/calcure"
              ".config/discord"
              ".config/kdeconnect"
              ".config/qobuz-dl"
              ".config/sops"
              ".config/zen"
              ".config/Proton"

              ".thunderbird"

              ".local/share/fish"
              ".local/share/zoxide"

              {
                directory = ".local/share/keyrings";
                mode = "0700";
              }

              ".local/state/noctalia"
              ".local/state/wireplumber"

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
            ];
          };
        };

        preserveAt."/mnt/storage/persist".users.manuel = {
          inherit commonMountOptions;

          directories = [
            "Music"
          ];
        };
      };
      # systemd.suppressedSystemUnits = [ "systemd-machine-id-commit.service" ];
    };
}
