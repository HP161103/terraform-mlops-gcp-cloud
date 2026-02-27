output "docker_repo_url" {
  value = "${var.region}-docker.pkg.dev/${google_artifact_registry_repository.docker_repo.project}/${google_artifact_registry_repository.docker_repo.repository_id}"
}

output "vertex_endpoint_id" {
  value = var.enable_vertex_ai ? google_vertex_ai_endpoint.serving[0].name : "disabled"
}
