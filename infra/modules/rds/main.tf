resource "aws_db_subnet_group" "main" {
  name       = "ai-db-subnet-group"
  subnet_ids = var.private_subnet_ids

  tags = {
    Name = "AI DB Subnet Group"
  }
}

resource "aws_db_instance" "postgres" {
  identifier = "ai-postgres-db"

  engine         = "postgres"
  engine_version = "17.5"
  instance_class = "db.t4g.micro"

  allocated_storage = 20
  storage_type      = "gp3"

  db_name  = "aidb"
  username = "postgres"
  password = "ChangeThisPassword123!"

  publicly_accessible = false

  skip_final_snapshot = true
  deletion_protection  = false

  db_subnet_group_name   = aws_db_subnet_group.main.name
  vpc_security_group_ids  = [var.security_group_id]
  multi_az                = false

  tags = {
    Name = "AI PostgreSQL"
  }
}