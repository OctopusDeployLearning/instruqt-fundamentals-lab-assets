# Photo

A small web service deployed to every manufacturing site. Its page shows the environment, site, version and pod it runs in.

- `deployments/helm/photo`: the Helm chart Octopus deploys through the Kubernetes agent
- `.gitea/workflows/release.yaml`: runs when you push a version tag such as `v1.0.0`. It packages the chart, uploads it to the Helm chart registry, sends build information to Octopus and creates the release.

The container image is already built and published, so the workflow doesn't build it.
