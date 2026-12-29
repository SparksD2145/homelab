resource "opnsense_dnsmasq_host" "lb_internal-services" {
  description     = "Internal Services loadbalancer"
  hostname        = "traefik-internal"
  domain          = "sparks.codes"
  ip_addresses    = ["10.10.201.1"]
  is_local_domain = true

  alias_records = [
    # sparks.codes
    "9router.sparks.codes",
    "alertmanager.sparks.codes",
    "auth.sparks.codes",
    "bambuddy.sparks.codes",
    "books.sparks.codes",
    "dashboard.sparks.codes",
    "esphome.sparks.codes",
    "frigate.sparks.codes",
    "hermes.sparks.codes",
    "home.sparks.codes",
    "local-ai.sparks.codes",
    "media.sparks.codes",
    "metube.sparks.codes",
    "monitoring.sparks.codes",
    "mqtt-dashboard.sparks.codes",
    "music.sparks.codes",
    "navidrome.sparks.codes",
    "ncps.sparks.codes",
    "netboot.sparks.codes",
    "notify.sparks.codes",
    "obsidian.sparks.codes",
    "obsidian-cortex.sparks.codes",
    "paperless.sparks.codes",
    "photos.sparks.codes",
    "pxe.sparks.codes",
    "rook.sparks.codes",
    "router.sparks.codes",
    "search.sparks.codes",
    "speed-test.sparks.codes",
    "tf-state.sparks.codes",
    "unifi.sparks.codes",
    "zigbee2mqtt.sparks.codes",
    "zwavejs2mqtt.sparks.codes",

    # iwrite.software
    # "iwrite.software",
    "forgejo.iwrite.software",

    # imake.software
    # "imake.software",

    # sprk.sh
    # "sprk.sh",

    # # Minecraft Maps
    # "superdigdug-flux-map.sparks.codes",
    # "superdigdug-newlands-map.sparks.codes",
    # "superdigdug-overworld-map.sparks.codes",
    # "superdigdug-rectify-map.sparks.codes",
    # "superdigdug-sparks-map.sparks.codes",
    # "superdigdug-wilderness-map.sparks.codes",
    # "cwh11-archive-map.sparks.codes",
    # "cwh11-broville-map.sparks.codes",
    # "cwh11-original-map.sparks.codes",
    # "cwh11-rex-map.sparks.codes",
  ]
}
