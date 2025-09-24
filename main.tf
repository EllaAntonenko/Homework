resource "google_storage_bucket" "app_bucket" {
  name     = "bucket-ella-98765"
  location = "EU"
  force_destroy = true
}

resource "google_bigquery_dataset" "my_dataset" {
  dataset_id = "dataset_ella"
  location   = "EU"
}

resource "google_compute_instance" "vm_instance" {
  name         = "vm-ella"
  machine_type = "e2-micro"
  zone         = "europe-west1-b"

  boot_disk {
    initialize_params {
      image = "centos-stream-9"
    }
  }

  network_interface {
    network    = "default"
    subnetwork = "default"
    access_config {}
  }
}