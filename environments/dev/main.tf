module "network" {
  source = "../../modules/network"
}

module "compute" {
  source          = "../../modules/compute"
  instance_type   = var.instance_type
  security_group_id = module.network.security_group_id
  repo_url        = var.repo_url
}