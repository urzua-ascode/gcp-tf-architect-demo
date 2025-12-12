variable "parent_id" {
  description = " The parent ID where the folders will be created (e.g., organizations/1234567890 or folders/1234567890)"
  type        = string
}

variable "org_id" {
  description = "The Organization ID to apply policies to (optional, used for Org Policies)"
  type        = string
  default     = ""
}

# --- Folders ---
resource "google_folder" "envs" {
  for_each = toset(["development", "staging", "production"])

  display_name = each.key
  parent       = var.parent_id
}

# --- Organization Policies (Mock / Example) ---
# Note: In a real scenario, these require an Org Admin role.
# We include them to demonstrate knowledge of governance.

resource "google_org_policy_policy" "vm_external_ip_access" {
  count = var.org_id != "" ? 1 : 0

  name   = "organizations/${var.org_id}/policies/compute.vmExternalIpAccess"
  parent = "organizations/${var.org_id}"

  spec {
    rules {
      deny_all = "TRUE"
    }
  }
}

resource "google_org_policy_policy" "enforce_public_access_prevention" {
  count = var.org_id != "" ? 1 : 0
  
  name   = "organizations/${var.org_id}/policies/storage.publicAccessPrevention"
  parent = "organizations/${var.org_id}"

  spec {
    rules {
      enforce = "TRUE"
    }
  }
}
