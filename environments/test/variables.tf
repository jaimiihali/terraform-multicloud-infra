variable "aws_region" {
  type = string
}
variable "aws_bucket_name" {
  type = string
}
variable "vpc_cidr" {
  type    = string
  default = "10.20.0.0/16"
}
variable "azure_subscription_id" {
  type = string
}
variable "azure_location" {
  type    = string
  default = "Central India"
}
variable "azure_resource_group" {
  type = string
}
variable "azure_storage_account" {
  type = string
}
variable "confluent_cluster_name" {
  type = string
}
variable "confluent_environment_id" {
  type = string
}
variable "confluent_cloud" {
  type    = string
  default = "AWS"
}
variable "confluent_region" {
  type    = string
  default = "us-east-2"
}
