output "folder_ids" {
  description = "Map of folder names to their IDs"
  value       = { for k, v in google_folder.envs : k => v.name }
}
