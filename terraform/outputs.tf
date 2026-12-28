output "vps_ip" {
  value = digitalocean_droplet.app.ipv4_address
}
output "domain_fqdn" {
  value = digitalocean_domain.main.name
}