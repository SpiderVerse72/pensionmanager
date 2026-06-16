# 1. Use the Default VPC
data "aws_vpc" "default" {
  default = true
}

# 2. Generate a secure random password automatically
resource "random_password" "db_password" {
  length           = 24
  special          = true
  override_special = "!#$%&*()-_=+[]{}<>:?" # Avoiding characters that might cause connection string issues
}

# 3. Store the password in AWS SSM Parameter Store as a SecureString
resource "aws_ssm_parameter" "rds_password" {
  name        = "/dev/database/password"
  description = "The master password for the dev MySQL RDS instance"
  type        = "SecureString"
  value       = random_password.db_password.result
}

# 4. Strict Security Group restricting access ONLY to your laptop
resource "aws_security_group" "rds_sg" {
  name        = "my-laptop-rds-access"
  description = "Allow MySQL traffic from my home laptop only"
  vpc_id      = data.aws_vpc.default.id

  ingress {
    description = "MySQL access from laptop"
    from_port   = 3306
    to_port     = 3306
    protocol    = "tcp"
    # IMPORTANT: Replace this with your actual public IP followed by /32
    cidr_blocks = var.allowed_mysql_cidr_blocks
  }

  egress {
    description = "Allow all outbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

# 5. Free Tier Compliant RDS MySQL Instance
resource "aws_db_instance" "mysql_db" {
  identifier           = var.db_identifier
  engine               = "mysql"
  engine_version       = var.db_engine_version
  instance_class       = var.db_instance_class  # Free-tier eligible
  allocated_storage    = var.db_allocated_storage             # Max free storage tier (20GB)
  storage_type         = "gp2"

  db_name              = var.db_name
  username             = var.db_username

  # Fetch password dynamically from the generated random password resource
  password             = random_password.db_password.result

  # Network & Security Settings
  vpc_security_group_ids = [aws_security_group.rds_sg.id]
  publicly_accessible    = var.db_publicly_accessible # Required for direct local connections
  skip_final_snapshot    = var.db_skip_final_snapshot # Avoids hanging or charging when destroying

  # Free Tier cost optimizations
  multi_az                = false
  backup_retention_period = var.db_backup_retention_period
}
