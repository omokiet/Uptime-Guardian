variable "do_token" {
  type        = string
  description = "DigitalOcean API token"
  sensitive   = true
}
variable "ssh_public_key" {
  type = string
}
variable "region" {
  type    = string
  default = "sgp1"
}
variable "droplet_size" {
  type    = string
  default = "s-2vcpu-2gb"
}
variable "domain_name" {
  type    = string
  default = "uptime-guardian.example.com"
}
variable "ssh_allowed_cidrs" {
  type    = list(string)
  default = ["203.0.113.10/32"]
}