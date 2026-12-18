terraform {
  backend "gcs" {
    bucket = "personal-lab-517308-tfstate"
    prefix = "bootstrap"
  }
}
