locals {
  containers_flat = flatten([
    for sa_name, sa in var.storage_accounts : [
      for c in lookup(sa, "containers", []) : {
        key          = "${sa_name}/${c.name}"
        sa_name      = sa_name
        container    = c.name
        access_type  = lookup(c, "access_type", "private")
      }
    ]
  ])
}
