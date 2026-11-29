resource "opnsense_dnsmasq_host" "mikrotik_switch" {
  hostname           = "mikrotik-switch"
  ip_addresses       = ["10.10.0.2"]
  hardware_addresses = ["2c:c8:1b:cd:8a:37"]
  domain             = "sparks.codes"
  is_local_domain    = true
}

resource "opnsense_dnsmasq_host" "gbe_poe_switch" {
  hostname           = "1gbe-poe-switch"
  ip_addresses       = ["10.10.0.3"]
  hardware_addresses = ["78:8a:20:fd:a9:28"]
  domain             = "sparks.codes"
  is_local_domain    = true
}

resource "opnsense_dnsmasq_host" "AP1" {
  hostname           = "AP1"
  ip_addresses       = ["10.10.0.10"]
  hardware_addresses = ["8c:ed:e1:98:4f:5c"]
  domain             = "sparks.codes"
  is_local_domain    = true
}

resource "opnsense_dnsmasq_host" "AP2" {
  hostname           = "AP2"
  ip_addresses       = ["10.10.0.11"]
  hardware_addresses = ["8c:ed:e1:98:44:c4"]
  domain             = "sparks.codes"
  is_local_domain    = true
}

resource "opnsense_dnsmasq_host" "tango" {
  hostname           = "tango"
  ip_addresses       = ["10.10.1.1"]
  hardware_addresses = ["4c:ed:fb:b4:34:7b"]
  domain             = "sparks.codes"
  is_local_domain    = true
}

resource "opnsense_dnsmasq_host" "omega" {
  hostname           = "omega"
  ip_addresses       = ["10.10.1.2"]
  hardware_addresses = ["98:b7:85:22:89:cc"]
  domain             = "sparks.codes"
  is_local_domain    = true
}

resource "opnsense_dnsmasq_host" "idrac_omega" {
  hostname           = "idrac-omega"
  ip_addresses       = ["10.10.1.3"]
  hardware_addresses = ["5c:f9:dd:f8:33:c0"]
  domain             = "sparks.codes"
  is_local_domain    = true
}

resource "opnsense_dnsmasq_host" "lambda" {
  hostname           = "lambda"
  ip_addresses       = ["10.10.1.4"]
  hardware_addresses = ["98:b7:85:22:89:bc"]
  domain             = "sparks.codes"
  is_local_domain    = true
}

resource "opnsense_dnsmasq_host" "idrac_lambda" {
  hostname           = "idrac-lambda"
  ip_addresses       = ["10.10.1.5"]
  hardware_addresses = ["90:b1:1c:54:2f:f2"]
  domain             = "sparks.codes"
  is_local_domain    = true
}

resource "opnsense_dnsmasq_host" "rpi3_1" {
  hostname           = "rpi3-1"
  ip_addresses       = ["10.10.1.6"]
  hardware_addresses = ["b8:27:eb:13:06:da"]
  domain             = "sparks.codes"
  is_local_domain    = true
}

resource "opnsense_dnsmasq_host" "rpi3_2" {
  hostname           = "rpi3-2"
  ip_addresses       = ["10.10.1.7"]
  hardware_addresses = ["b8:27:eb:10:b5:f7"]
  domain             = "sparks.codes"
  is_local_domain    = true
}

resource "opnsense_dnsmasq_host" "rpi4_poe_1" {
  hostname           = "rpi4-poe-1"
  ip_addresses       = ["10.10.1.8"]
  hardware_addresses = ["e4:5f:01:39:b5:b0"]
  domain             = "sparks.codes"
  is_local_domain    = true
}

resource "opnsense_dnsmasq_host" "rpi4_poe_2" {
  hostname           = "rpi4-poe-2"
  ip_addresses       = ["10.10.1.9"]
  hardware_addresses = ["e4:5f:01:24:09:9c"]
  domain             = "sparks.codes"
  is_local_domain    = true
}

resource "opnsense_dnsmasq_host" "rpi4_poe_3" {
  hostname           = "rpi4-poe-3"
  ip_addresses       = ["10.10.1.10"]
  hardware_addresses = ["d8:3a:dd:f8:c2:d9"]
  domain             = "sparks.codes"
  is_local_domain    = true
}

resource "opnsense_dnsmasq_host" "sierra" {
  hostname           = "sierra"
  ip_addresses       = ["10.10.1.11"]
  hardware_addresses = ["00:17:b6:00:69:b3"]
  domain             = "sparks.codes"
  is_local_domain    = true
}

resource "opnsense_dnsmasq_host" "sierra_mgmt" {
  hostname           = "sierra-mgmt"
  ip_addresses       = ["10.10.1.12"]
  hardware_addresses = ["94:c6:91:d9:d7:25"]
  domain             = "sparks.codes"
  is_local_domain    = true
}

resource "opnsense_dnsmasq_host" "romeo" {
  hostname           = "romeo"
  ip_addresses       = ["10.10.1.13"]
  hardware_addresses = ["00:17:b6:00:73:1a"]
  domain             = "sparks.codes"
  is_local_domain    = true
}

resource "opnsense_dnsmasq_host" "romeo_mgmt" {
  hostname           = "romeo-mgmt"
  ip_addresses       = ["10.10.1.14"]
  hardware_addresses = ["94:c6:91:d6:33:5a"]
  domain             = "sparks.codes"
  is_local_domain    = true
}

resource "opnsense_dnsmasq_host" "xray" {
  hostname           = "xray"
  ip_addresses       = ["10.10.1.15"]
  hardware_addresses = ["00:17:b6:00:74:a8"]
  domain             = "sparks.codes"
  is_local_domain    = true
}

resource "opnsense_dnsmasq_host" "kappa" {
  hostname           = "kappa"
  ip_addresses       = ["10.10.1.16"]
  hardware_addresses = ["90:2b:34:59:1e:1f"]
  domain             = "sparks.codes"
  is_local_domain    = true
}

resource "opnsense_dnsmasq_host" "beta_mgmt" {
  hostname           = "beta-mgmt"
  ip_addresses       = ["10.10.1.17"]
  hardware_addresses = ["b4:2e:99:33:ab:13"]
  domain             = "sparks.codes"
  is_local_domain    = true
}

resource "opnsense_dnsmasq_host" "beta" {
  hostname           = "beta"
  ip_addresses       = ["10.10.1.18"]
  hardware_addresses = ["b4:2e:99:33:ab:11"]
  domain             = "sparks.codes"
  is_local_domain    = true
}

resource "opnsense_dnsmasq_host" "whiskey" {
  hostname           = "whiskey"
  ip_addresses       = ["10.10.1.19"]
  hardware_addresses = ["00:17:b6:00:73:86"]
  domain             = "sparks.codes"
  is_local_domain    = true
}

resource "opnsense_dnsmasq_host" "alpha_10gbe" {
  hostname           = "alpha-10gbe"
  ip_addresses       = ["10.10.100.1"]
  hardware_addresses = ["70:85:c2:4c:aa:4e"]
  domain             = "sparks.codes"
  is_local_domain    = true
}

resource "opnsense_dnsmasq_host" "alpha_wol" {
  hostname           = "alpha-wol"
  ip_addresses       = ["10.10.100.2"]
  hardware_addresses = ["70:85:c2:4c:aa:4c"]
  domain             = "sparks.codes"
  is_local_domain    = true
}

resource "opnsense_dnsmasq_host" "alpha" {
  hostname           = "alpha"
  ip_addresses       = ["10.10.100.3"]
  hardware_addresses = ["28:94:01:bf:c0:2f"]
  domain             = "sparks.codes"
  is_local_domain    = true
}

resource "opnsense_dnsmasq_host" "sparks_pixel" {
  hostname           = "sparks-pixel"
  ip_addresses       = ["10.10.101.1"]
  hardware_addresses = ["b0:d5:fb:bb:4e:5c"]
  domain             = "sparks.codes"
  is_local_domain    = true
}

resource "opnsense_dnsmasq_host" "SOPHIE_DESKTOP" {
  hostname           = "SOPHIE-DESKTOP"
  ip_addresses       = ["10.10.102.1"]
  hardware_addresses = ["f0:2f:74:30:49:84"]
  domain             = "sparks.codes"
  is_local_domain    = true
}

resource "opnsense_dnsmasq_host" "sophie_ipad" {
  hostname           = "sophie-ipad"
  ip_addresses       = ["10.10.102.2"]
  hardware_addresses = ["26:6e:b9:16:d6:fa"]
  domain             = "sparks.codes"
  is_local_domain    = true
}

resource "opnsense_dnsmasq_host" "sophie_steamdeck" {
  hostname           = "sophie-steamdeck"
  ip_addresses       = ["10.10.102.3"]
  hardware_addresses = ["50:5a:65:80:d7:85"]
  domain             = "sparks.codes"
  is_local_domain    = true
}

resource "opnsense_dnsmasq_host" "bambu_printer" {
  hostname           = "3d-printer"
  ip_addresses       = ["10.10.103.1"]
  hardware_addresses = ["94:a9:90:2a:03:b8"]
  domain             = "sparks.codes"
  is_local_domain    = true
}

resource "opnsense_dnsmasq_host" "epson_printer" {
  hostname           = "epson-printer"
  ip_addresses       = ["10.10.103.2"]
  hardware_addresses = ["64:c6:d2:5d:e3:de"]
  domain             = "sparks.codes"
  is_local_domain    = true
}

resource "opnsense_dnsmasq_host" "bw_printer" {
  hostname           = "bw-printer"
  ip_addresses       = ["10.10.103.3"]
  hardware_addresses = ["20:0b:74:99:49:4a"]
  domain             = "sparks.codes"
  is_local_domain    = true
}

resource "opnsense_dnsmasq_host" "doorbell" {
  hostname           = "doorbell"
  ip_addresses       = ["10.12.1.10"]
  hardware_addresses = ["4c:6b:b8:9e:ab:c8"]
  domain             = "sparks.codes"
  is_local_domain    = true
}

resource "opnsense_dnsmasq_host" "dome_camera_1" {
  hostname           = "dome-camera-1"
  ip_addresses       = ["10.12.1.11"]
  hardware_addresses = ["50:13:95:3a:dd:0b"]
  domain             = "sparks.codes"
  is_local_domain    = true
}

resource "opnsense_dnsmasq_host" "dome_camera_2" {
  hostname           = "dome-camera-2"
  ip_addresses       = ["10.12.1.12"]
  hardware_addresses = ["50:13:95:98:50:01"]
  domain             = "sparks.codes"
  is_local_domain    = true
}

resource "opnsense_dnsmasq_host" "dishwasher" {
  hostname           = "dishwasher"
  ip_addresses       = ["10.12.1.13"]
  hardware_addresses = ["74:22:0d:1f:90:0a"]
  domain             = "sparks.codes"
  is_local_domain    = true
}

resource "opnsense_dnsmasq_host" "refrigerator" {
  hostname           = "refrigerator"
  ip_addresses       = ["10.12.1.14"]
  hardware_addresses = ["34:55:e5:bd:9e:ad"]
  domain             = "sparks.codes"
  is_local_domain    = true
}
