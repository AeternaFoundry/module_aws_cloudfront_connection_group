resource "aws_cloudfront_connection_group" "cloudfront_connection_groups" {
  for_each = var.cloudfront_connection_groups

  name                = each.value.name
  anycast_ip_list_id  = each.value.anycast_ip_list_id
  enabled             = each.value.enabled
  ipv6_enabled        = each.value.ipv6_enabled
  tags                = each.value.tags
  wait_for_deployment = each.value.wait_for_deployment

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      update = timeouts.value.update
    }
  }
}

