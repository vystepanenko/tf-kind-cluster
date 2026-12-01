variable "cluster_name" {
  type        = string
  default     = "kind-cluster"
  description = "kind cluster name (the kubeconfig context is kind-<name>)"
}

variable "kubeconfig_path" {
  type        = string
  default     = "~/.kube/kind-cluster"
  description = "Kubeconfig file written for the cluster; keep it separate from ~/.kube/config"
}
