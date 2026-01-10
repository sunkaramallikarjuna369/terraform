output "network_id" {
  description = "ID of the VPC network"
  value       = google_compute_network.main.id
}

output "subnet_id" {
  description = "ID of the subnet"
  value       = google_compute_subnetwork.public.id
}

output "instance_id" {
  description = "ID of the compute instance"
  value       = google_compute_instance.web.id
}

output "instance_external_ip" {
  description = "External IP of the compute instance"
  value       = google_compute_address.web.address
}

output "instance_internal_ip" {
  description = "Internal IP of the compute instance"
  value       = google_compute_instance.web.network_interface[0].network_ip
}

output "web_url" {
  description = "URL to access the web server"
  value       = "http://${google_compute_address.web.address}"
}
