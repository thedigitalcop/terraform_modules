variable "environment" {
  type = string
  description = "Environment for the resource"
}

variable "myadd" {
  default = "5"
  type = string
  description = "additional string to resouce group name"
}

variable "client_id" {
  type = string
}
variable "client_secret" {
  type = string
}
variable "subscription_id" {
  type = string
}
variable "tenant_id" {
  type = string
}