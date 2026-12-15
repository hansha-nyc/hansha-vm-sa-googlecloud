# terraform provider file
# Antman - Earth - Milky Way

terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "7.0" # version 5.0 or higher is required for the new Google provider
    }
  }
}

provider "google" {
  credentials = "d:/credentials/project.json" # replace with the path to your service account key file
  project     = "project-name"                                                                                        # replace with your actual project name
  zone        = "location"                                                                                               # example zone, change to your desired zone

}
