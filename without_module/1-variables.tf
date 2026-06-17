variable "region" {
  type        = string
  default     = "us-east-1"
  description = "AWS region"
}

variable "cidr_block" {
  type        = string
  default     = "10.10.0.0/16"
  description = "CIDR block for VPC"
}
variable "tags" {
  type = map(string)
  default = {
    terraform  = "true"
    kubernetes = "demo-eks-cluster"
  }
  description = "Tags for resources"
}

variable "eks_version" {
  type        = string
  default     = "1.33"
  description = "EKS version"
}

variable "cluster_name" {
  type        = string
  default     = "demo-eks-cluster"
  description = "EKS cluster name"
}