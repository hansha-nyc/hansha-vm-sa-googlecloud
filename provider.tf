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
  credentials = "d:/cloud_platforms_iac/googlecloud_projects/vm_sa_bucket/credentials/hansha-project-v2-4100d0dbb038.json" # replace with the path to your service account key file
  project     = "hansha-project-v2"                                                                                        # replace with your actual project name
  zone        = "us-west4-b"                                                                                               # example zone, change to your desired zone

}
