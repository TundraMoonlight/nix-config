{...}: {
  services.mpd.enable = true;
  services.mpd.musicDirectory = "";
  services.mpd.extraConfig = ''
    music_directory "~/Music"
    state_file "~/.local/state/mpd/state"
    sticker_file "~/.local/share/mpd/sticker.sql"
    db_file "~/.local/share/mpd/database"
    playlist_directory "~/Music/Playlists"

    port "6600"
    bind_to_address "::1"

    audio_output {
            type            "pipewire"
            name            "PipeWire Sound Server"
    }
  '';
}
