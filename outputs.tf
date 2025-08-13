output "web_server_ip" {
  description = "Public IP address of the web server."
  value       = google_compute_instance.web_server.network_interface[0].access_config[0].nat_ip
}

output "bastion_host_ip" {
  description = "Public IP address of the bastion host."
  value       = google_compute_instance.bastion_host.network_interface[0].access_config[0].nat_ip
}

output "db_server_internal_ip" {
  description = "Internal IP address of the database server."
  value       = google_compute_instance.db_server.network_interface[0].network_ip
}