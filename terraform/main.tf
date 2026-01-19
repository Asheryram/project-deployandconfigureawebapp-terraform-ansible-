module "security" {
  source = "./modules/security"
  my_ip  = var.my_ip
  common_tags = local.common_tags
}

module "keypair" {
  source = "./modules/keypair"
}

module "compute" {
  source   = "./modules/compute"
  key_name = module.keypair.key_name
  sg_id    = module.security.sg_id
  common_tags = local.common_tags
}
