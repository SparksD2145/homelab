{
  inputs,
  pkgs,
  ...
}:
with pkgs;
[
  virt-manager
  remmina
  wl-clipboard
  scrcpy

  # development
  snip
  bun

  # fun stuff
  vlc
  (discord.override {
    unwrappedDiscord = pkgs.discord-canary.unwrappedDiscord.overrideAttrs (old: {
      nativeBuildInputs = old.nativeBuildInputs ++ [ pkgs.jq ];
      postInstall = (old.postInstall or "") + ''
        for app in $out/opt/*/; do
          jq --arg root "''${app}modules" '. + { disableUpdater: true, localModulesRoot: $root }' \
            "$app/resources/build_info.json" > build_info.json
          install -m444 build_info.json "$app/resources/build_info.json"
        done
      '';
    });
  })

  # video editing
  davinci-resolve
  ffmpeg

  # Extras
  google-chrome
  freecad
  (pkgs.symlinkJoin {
    name = "wrapped-orca-slicer";
    paths = [ pkgs.orca-slicer ]; # The original package
    buildInputs = [ pkgs.makeWrapper ];
    postBuild = ''
      wrapProgram $out/bin/orca-slicer \
        --set WEBKIT_DISABLE_DMABUF_RENDERER "1" \
    '';
  })
]
