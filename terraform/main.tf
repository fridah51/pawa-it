terraform {
  required_version = ">= 1.3.0"
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 5.0"
    }
  }
}

provider "google" {
  project = var.project_id
  region  = var.region
}

resource "google_project_service" "cloud_run" {
  project = var.project_id
  service = "run.googleapis.com"
}

resource "google_project_service" "artifact_registry" {
  project = var.project_id
  service = "artifactregistry.googleapis.com"
}

resource "google_project_service" "cloud_build" {
  project = var.project_id
  service = "cloudbuild.googleapis.com"
}

resource "google_artifact_registry_repository" "repo" {
  provider = google
  location = var.region
  repository_id = "text-analyzer-repo"
  description = "Artifact Registry for Text Analyzer"
  format = "DOCKER"
}

resource "google_service_account" "cloud_run_sa" {
  account_id   = "cloud-run-text-analyzer-sa"
  display_name = "Cloud Run Text Analyzer Service Account"
}

resource "google_cloud_run_service" "service" {
  name     = "text-analyzer"
  location = var.region

  template {
    spec {
      service_account_name = google_service_account.cloud_run_sa.email
      containers {
        image = var.image_url
      }
    }
  }

  traffics {
    percent         = 100
    latest_revision = true
  }
}
