variable "cluster_name" { type = string }
variable "environment_id" { type = string }
variable "cloud" { type = string }
variable "region" { type = string }

resource "confluent_kafka_cluster" "main" {
  display_name = var.cluster_name
  availability = "SINGLE_ZONE"
  cloud        = var.cloud
  region       = var.region

  basic {}

  environment {
    id = var.environment_id
  }
}

output "cluster_id" {
  value = confluent_kafka_cluster.main.id
}

output "bootstrap_endpoint" {
  value = confluent_kafka_cluster.main.bootstrap_endpoint
}
