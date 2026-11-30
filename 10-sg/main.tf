module "sg" {
    source = "../../terraform-aws-sg"
    project = var.project
    environment = var.environment
    vpc_id = local.vpc_id
}