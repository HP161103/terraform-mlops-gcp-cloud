output "orchestrator_external_ip" {
  value = google_compute_instance.orchestrator.network_interface[0].access_config[0].nat_ip
}

output "airflow_ui_url" {
  value = "http://${google_compute_instance.orchestrator.network_interface[0].access_config[0].nat_ip}:8080"
}
