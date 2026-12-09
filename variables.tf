variable "dev_center_galleries" {
  description = <<EOT
Map of dev_center_galleries, attributes below
Required:
    - dev_center_id
    - name
    - shared_gallery_id
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
EOT

  type = map(object({
    dev_center_id     = string
    name              = string
    shared_gallery_id = string
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
    }))
  }))
}

