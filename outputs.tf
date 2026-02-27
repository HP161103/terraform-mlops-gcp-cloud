output "raw_bucket_url" {
  value = module.storage.raw_bucket_url
}

output "processed_bucket_url" {
  value = module.storage.processed_bucket_url
}

output "artifacts_bucket_url" {
  value = module.storage.artifacts_bucket_url
}

output "orchestrator_ip" {
  value = module.compute.orchestrator_external_ip
}

output "airflow_ui_url" {
  value = module.compute.airflow_ui_url
}

output "docker_repo_url" {
  value = module.mlops.docker_repo_url
}

output "vertex_endpoint_id" {
  value = module.mlops.vertex_endpoint_id
}
