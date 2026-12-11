resource "aws_db_subnet_group" "db" {
  name        = "three-tier-db-subnet-group"
  subnet_ids  = aws_subnet.db[*].id
  description = "Database subnet group for the three-tier architecture"

  tags = {
    Name = "three-tier-db-subnet-group"
  }
}

resource "aws_db_instance" "main" {
  identifier                  = "three-tier-postgres"
  engine                      = "postgres"
  instance_class              = "db.t3.micro"
  allocated_storage           = 20
  db_name                     = "appdb"
  username                    = "appadmin"
  manage_master_user_password = true

  db_subnet_group_name    = aws_db_subnet_group.db.name
  vpc_security_group_ids  = [aws_security_group.db.id]
  publicly_accessible     = false
  storage_encrypted       = true
  multi_az                = true
  backup_retention_period = 1
  deletion_protection     = false
  skip_final_snapshot     = true

  tags = {
    Name = "three-tier-postgres"
    Tier = "db"
  }
}