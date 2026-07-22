# DB Subnet Group

resource "aws_db_subnet_group" "db_subnet_group" {

  name = "database-subnet-group"

  subnet_ids = [
    aws_subnet.database_1.id,
    aws_subnet.database_2.id
  ]

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name}-DB-Subnet-Group"
    }
  )
}

# MySQL RDS Instance

resource "aws_db_instance" "mysql" {

  identifier = "mysql-db"

  allocated_storage = 20
  storage_type      = "gp2"

  engine         = "mysql"
  engine_version = "8.0"

  instance_class = "db.t3.micro"

  db_name  = "mydatabase"
  username = "admin"
  password = "Teja2019"

  db_subnet_group_name   = aws_db_subnet_group.db_subnet_group.name
  vpc_security_group_ids = [aws_security_group.My-Sg.id]

  publicly_accessible = false
  skip_final_snapshot = true
  multi_az            = false

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name}-RDS"
    }
  )
}