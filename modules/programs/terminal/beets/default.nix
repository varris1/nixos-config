{ inputs, ... }:
{
  flake.homeModules.beets = { pkgs, ... }: {
    programs.beets = {
      enable = true;

      # package = pkgs.python3Packages.beets.overrideAttrs (old: {
      #   src = inputs.beets-git;

      #   propagatedBuildInputs = (old.propagatedBuildInputs or [ ]) ++ [
      #     pkgs.python3Packages.pygobject3
      #     pkgs.python3Packages.gst-python
      #     pkgs.gst_all_1.gstreamer
      #     pkgs.gst_all_1.gst-plugins-good
      #   ];
      # });

      settings = {
        plugins = [
          "badfiles"
          # "convert"
          "duplicates"
          "edit"
          "embedart"
          "fetchart"
          "fish"
          "ftintitle"
          "inline"
          "lastgenre"
          "lyrics"
          "mbsync"
          "missing"
          "musicbrainz"
          "replaygain"
        ];

        directory = "~/Music";
        library = "~/Music/library.db";

        import = {
          write = true;
          resume = true;
          group_albums = true;
          move = true;
          # quiet = true;
          # strong_rec_thresh = 0.90;
        };

        clutter = [
          "Thumbs.db"
          ".DS_Store"
          "*.jpg"
          "*.png"
          "*.txt"
          "*.log"
          "*.cue"
          "*.pdf"
        ];

        paths = {
          default = "$albumartist/$year - $album%aunique{}/%if{$multidisc,Disc $disc/}$track $title";
          singleton = "$artist/!Singles/$year - $title"; # The ! is there to let it appear before any albums
          comp = "Compilations/$year - $album%aunique{}/$track $title";
        };

        # convert = {
        #   auto = true;
        #   copy_album_art = true;
        #   embed = true;
        #   never_convert_lossy_files = true;
        #   format = "opus";
        #   threads = 8;
        #   formats = {
        #     "opus" = {
        #       command = "ffmpeg -i $source -c:a libopus -b:a 192k -vbr on $dest";
        #       extension = "opus";
        #     };
        #   };
        # };

        item_fields = {
          multidisc = "1 if disctotal > 1 else 0";
        };

        embedart = {
          auto = true;
          maxwidth = 1000;
          quality = 75;
        };

        replaygain = {
          backend = "gstreamer";
          threads = 8;
        };

        replace = {
          "[\\x00-\\x1f]" = "_";
          "\\.$" = "_";
          "\\s+$" = "";
          "^\\s+" = "";
          "^-" = "_";
        };

        lyrics = {
          auto = false;
          sources = "lrclib";
          synced = true;
        };
      };
    };
  };
}
