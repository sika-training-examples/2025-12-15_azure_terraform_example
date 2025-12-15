locals {
  prefix      = "lab0"
  LOCATION    = "westeurope"
  ENVIRONMENT = "preprod"
}

resource "azurerm_resource_group" "foo" {
  lifecycle {
    ignore_changes = [tags["created"]]
  }

  name     = "${local.prefix}-foo"
  location = local.LOCATION
  tags = {
    environment = local.ENVIRONMENT
    created     = timestamp()
  }
}

resource "azurerm_resource_group" "bar" {
  lifecycle {
    ignore_changes = [tags["created"]]
  }

  name     = "${local.prefix}-bar"
  location = local.LOCATION
  tags = {
    environment = local.ENVIRONMENT
    created     = timestamp()
  }
}

output "rg_tags" {
  value = {
    foo = azurerm_resource_group.foo.tags
    bar = azurerm_resource_group.bar.tags
  }
}
