variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}

variable "cluster_name" {
  description = "EKS Cluster Name"
  type        = string
  default     = "devops-mega-project-eks"
}

variable "cluster_version" {
  description = "EKS Cluster Version"
  type        = string
  default     = "1.28"
}
