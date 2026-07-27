# ======================================
# RDS DB Subnet Group
# ======================================

resource "aws_db_subnet_group" "mysql_subnet_group" {

  name = "mysql-db-subnet-group"

  subnet_ids = [
    aws_subnet.private_subnet_1.id,
    aws_subnet.private_subnet_2.id
  ]

  tags = {
    Name = "MySQL-DB-Subnet-Group"
  }
}


# ======================================
# MySQL RDS Instance
# ======================================

resource "aws_db_instance" "mysql" {

  identifier = "three-tier-mysql-db"


  # Database Engine

  engine = "mysql"

  engine_version = "8.0"


  # Instance Configuration

  instance_class = "db.t3.micro"

  allocated_storage = 20

  storage_type = "gp2"


  # Database Credentials

  username = "admin"

  password = "Password12345"

  db_name = "applicationdb"


  # Network Configuration

  db_subnet_group_name = aws_db_subnet_group.mysql_subnet_group.name

  vpc_security_group_ids = [
    aws_security_group.rds_sg.id
  ]


  # Availability

  multi_az = false


  # Security

  publicly_accessible = false


  # Backup Configuration

  backup_retention_period = 0


  # Maintenance

  auto_minor_version_upgrade = true


  # Delete Protection

  deletion_protection = false

  skip_final_snapshot = true


  tags = {
    Name = "MySQL-RDS"
  }
}