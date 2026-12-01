# tf-kind-cluster

Terraform module for a local [kind](https://kind.sigs.k8s.io/) cluster (Docker required).

The kubeconfig is written to a separate file (`kubeconfig_path`), so the default
`~/.kube/config` and its current context stay untouched when the cluster is created.

## Usage

```hcl
module "kind_cluster" {
  source          = "github.com/vystepanenko/tf-kind-cluster"
  cluster_name    = "flux-test"
  kubeconfig_path = "~/.kube/kind-flux"
}
```

```sh
kubectl --kubeconfig ~/.kube/kind-flux get nodes
```

Note: on destroy the `tehcyx/kind` provider also removes a `kind-<cluster_name>` context from
`~/.kube/config` if one exists there, so pick a cluster name that is not used in that file.

## Inputs

| Name | Description | Default |
|---|---|---|
| `cluster_name` | kind cluster name | `kind-cluster` |
| `kubeconfig_path` | Kubeconfig file for the cluster | `~/.kube/kind-cluster` |

## Outputs

| Name | Description |
|---|---|
| `endpoint` | Kubernetes API server URL |
| `ca` | Cluster CA certificate (PEM) |
| `crt` | Client certificate (PEM) |
| `client_key` | Client key (PEM, sensitive) |
| `kubeconfig_path` | Path of the written kubeconfig |
