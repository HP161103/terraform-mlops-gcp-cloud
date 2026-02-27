output "raw_bucket_url" {
  value = google_storage_bucket.raw.url
}

output "processed_bucket_url" {
  value = google_storage_bucket.processed.url
}

output "artifacts_bucket_url" {
  value = google_storage_bucket.artifacts.url
}
