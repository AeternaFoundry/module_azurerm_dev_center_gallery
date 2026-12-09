resource "azurerm_dev_center_gallery" "dev_center_galleries" {
  for_each = var.dev_center_galleries

  dev_center_id     = each.value.dev_center_id
  name              = each.value.name
  shared_gallery_id = each.value.shared_gallery_id

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      read   = timeouts.value.read
    }
  }
}

