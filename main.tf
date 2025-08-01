variable "do_access_token" {
  description = "Digital ocean access token"
  type        = string
}

variable "do_droplet_size" {
  description = "Droplet size"
  type        = string
  default     = ""
}

variable "do_droplet_name" {
  description = "Name for droplet"
  type        = string
  default     = ""
}

variable "do_droplet_image" {
  description = "Image for droplet"
  type        = string
  default     = ""
}

variable "do_droplet_region" {
  description = "Region for droplet"
  type        = string
}

provider "digitalocean" {
  token = var.do_access_token
}

resource "digitalocean_droplet" "droplet" {
  name   = var.do_droplet_name
  region = var.do_droplet_region
  size   = var.do_droplet_size
  image  = var.do_droplet_image
}