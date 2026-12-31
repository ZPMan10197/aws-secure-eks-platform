# No egress rules. RDS accepts connections; it does not initiate them.
resource "aws_security_group" "rds" {
  name        = "${var.project}-rds"
  description = "PostgreSQL access for EKS worker nodes only"
  vpc_id      = aws_vpc.main.id

  tags = { Name = "${var.project}-rds" }
}

resource "aws_vpc_security_group_ingress_rule" "rds_from_nodes" {
  security_group_id            = aws_security_group.rds.id
  referenced_security_group_id = aws_eks_cluster.main.vpc_config[0].cluster_security_group_id
  from_port                    = 5432
  to_port                      = 5432
  ip_protocol                  = "tcp"
  description                  = "PostgreSQL from EKS worker nodes"
}
