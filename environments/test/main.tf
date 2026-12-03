provider "aws" {
  region = var.aws_region
}

provider "azurerm" {
  features {}
  subscription_id = var.azure_subscription_id
}

provider "confluent" {}

module "aws" {
  source      = "../../modules/aws"
  environment = "test"
  vpc_cidr    = var.vpc_cidr
  bucket_name = var.aws_bucket_name
}

module "azure" {
  source               = "../../modules/azure"
  environment          = "test"
  location             = var.azure_location
  resource_group_name  = var.azure_resource_group
  storage_account_name = var.azure_storage_account
}

module "confluent" {
  source         = "../../modules/confluent"
  cluster_name   = var.confluent_cluster_name
  environment_id = var.confluent_environment_id
  cloud          = var.confluent_cloud
  region         = var.confluent_region
}
