# Create the custom Virtual Private Cloud (VPC)
resource "google_compute_network" "main_vpc" {
  name                    = "main-vpc"
  auto_create_subnetworks = false # Critical for custom control
}

# Create the public subnet where web servers will live
resource "google_compute_subnetwork" "public_subnet" {
  name          = "public-subnet"
  ip_cidr_range = "10.0.1.0/24"
  region        = var.region
  network       = google_compute_network.main_vpc.id
}

# Create the private subnet for databases and backend services
resource "google_compute_subnetwork" "private_subnet" {
  name          = "private-subnet"
  ip_cidr_range = "10.0.2.0/24"
  region        = var.region
  network       = google_compute_network.main_vpc.id
}

# Firewall Rules - This is the security layer

# Rule to allow HTTP traffic from anywhere to the public subnet
resource "google_compute_firewall" "allow_http" {
  name    = "allow-http"
  network = google_compute_network.main_vpc.name
  allow {
    protocol = "tcp"
    ports    = ["80"]
  }
  source_ranges = ["0.0.0.0/0"]
  target_tags   = ["http-server"]
}

# Rule to allow SSH traffic from anywhere to the public subnet (for bastion and web server access)
resource "google_compute_firewall" "allow_ssh_public" {
  name    = "allow-ssh-public"
  network = google_compute_network.main_vpc.name
  allow {
    protocol = "tcp"
    ports    = ["22"]
  }
  source_ranges = ["0.0.0.0/0"] # For a real project, you'd restrict this to your IP
  target_tags   = ["public-access"]
}

# Rule to allow internal traffic from public subnet to private subnet
resource "google_compute_firewall" "allow_internal" {
  name    = "allow-internal"
  network = google_compute_network.main_vpc.name
  allow {
    protocol = "all" # Allows all protocols (tcp, udp, icmp)
  }
  source_tags = ["public-access"]
  target_tags = ["private-service"]
}