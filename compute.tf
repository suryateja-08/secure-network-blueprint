# Create the web server instance in the public subnet
resource "google_compute_instance" "web_server" {
  name         = "web-server"
  machine_type = "e2-micro"
  zone         = var.zone
  tags         = ["http-server", "public-access"] # Tags for firewall rules

  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-11"
    }
  }

  network_interface {
    network    = google_compute_network.main_vpc.id
    subnetwork = google_compute_subnetwork.public_subnet.id
    access_config {} # This gives it a public IP address
  }

  // Use the startup script to install NGINX
  metadata_startup_script = file("startup.sh")
}

# Create the bastion host in the public subnet
resource "google_compute_instance" "bastion_host" {
  name         = "bastion-host"
  machine_type = "e2-micro"
  zone         = var.zone
  tags         = ["public-access"]

  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-11"
    }
  }

  network_interface {
    network    = google_compute_network.main_vpc.id
    subnetwork = google_compute_subnetwork.public_subnet.id
    access_config {} # This gives it a public IP address
  }
}

# Create the private DB server in the private subnet
resource "google_compute_instance" "db_server" {
  name         = "db-server"
  machine_type = "e2-micro"
  zone         = var.zone
  tags         = ["private-service"]

  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-11"
    }
  }

  network_interface {
    network    = google_compute_network.main_vpc.id
    subnetwork = google_compute_subnetwork.private_subnet.id
    # No access_config block means NO public IP address. This is key.
  }
}