resource "opnsense_unbound_forward" "iwrite-software" {
  enabled     = true
  domain      = "iwrite.software"
  server_ip   = "10.10.0.1"
  server_port = 53053
}

resource "opnsense_unbound_forward" "imake-software" {
  enabled     = true
  domain      = "imake.software"
  server_ip   = "10.10.0.1"
  server_port = 53053
}

resource "opnsense_unbound_forward" "sparks-codes" {
  enabled     = true
  domain      = "sparks.codes"
  server_ip   = "10.10.0.1"
  server_port = 53053
}

resource "opnsense_unbound_forward" "sprk-sh" {
  enabled     = true
  domain      = "sprk.sh"
  server_ip   = "10.10.0.1"
  server_port = 53053
}
