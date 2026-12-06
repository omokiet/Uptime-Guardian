mock_provider "digitalocean" {
  mock_resource "digitalocean_droplet" {
    defaults = {
      id           = "123456"
      ipv4_address = "198.51.100.10"
    }
  }
}

variables {
  do_token       = "mock-do-token"
  ssh_public_key = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIMOCKKEY test@local"
}

run "verify_security_and_dns" {
  command = apply

  assert {
    condition     = length(digitalocean_firewall.web.inbound_rule) == 3
    error_message = "Firewall chi duoc phep mo 3 inbound rules (22, 80, 443)."
  }

  assert {
    condition     = toset([for r in digitalocean_firewall.web.inbound_rule : r.port_range]) == toset(["22", "80", "443"])
    error_message = "Firewall inbound ports phai dung la 22, 80 va 443."
  }

  assert {
    condition     = digitalocean_record.root.type == "A" && digitalocean_record.root.value == digitalocean_droplet.app.ipv4_address
    error_message = "DNS A-record phai tro dung ipv4_address cua Droplet."
  }

}