resource "kind_cluster" "this" {
  name           = var.cluster_name
  wait_for_ready = true
  # Without an explicit path kind merges the cluster into ~/.kube/config and
  # switches its current context.
  kubeconfig_path = pathexpand(var.kubeconfig_path)
}
