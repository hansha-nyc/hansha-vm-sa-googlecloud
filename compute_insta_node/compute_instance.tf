# module file that provisions a compute instance and service account.
# Antman - Earth - Milky Way

resource "google_service_account" "vm_sa" {
  account_id   = "storage-node-sa"
  display_name = "sa name attached to vm"
}

resource "google_compute_instance" "vm_node" {
  name         = "storage-node"
  machine_type = "n2-standard-2"
  zone         = "us-west4-b"

  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-12"
      size  = 100
    }
  }

  network_interface {
    network = "default"
    access_config {}
  }

  service_account {
    email  = google_service_account.vm_sa.email
    scopes = ["https://www.googleapis.com/auth/cloud-platform"]
  }
}
