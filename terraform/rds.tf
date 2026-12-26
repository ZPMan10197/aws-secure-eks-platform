resource "aws_db_subnet_group" "main" {
  name       = "${var.project}-rds"
  subnet_ids = [aws_subnet.private_a.id, aws_subnet.private_b.id]
  tags       = { Name = "${var.project}-rds" }
}