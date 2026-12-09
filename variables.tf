variable "route53domains_delegation_signer_records" {
  description = <<EOT
Map of route53domains_delegation_signer_records, attributes below
Required:
    - domain_name
Optional:
    - signing_attributes (block):
        - algorithm (required)
        - flags (required)
        - public_key (required)
    - timeouts (block):
        - create (optional)
        - delete (optional)
EOT

  type = map(object({
    domain_name = string
    signing_attributes = optional(list(object({
      algorithm  = number
      flags      = number
      public_key = string
    })))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
    }))
  }))
}

