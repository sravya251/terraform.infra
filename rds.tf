resource "aws_db_subnet_group" "private_rds" {
  name       = "testglobal-private-subnets"
  subnet_ids = aws_subnet.private[*].id
}
 
resource "aws_security_group" "rds_sg" {
  name   = "testglobal-rds-sg"
  vpc_id = aws_vpc.main.id
 
  ingress {
    from_port   = 3306
    to_port     = 3306
    protocol    = "tcp"
    cidr_blocks = ["10.0.0.0/16"]
  }
 
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}
 
resource "aws_db_instance" "mysql" {
  identifier              = "testglobal-mysql-db"
  engine                  = "mysql"
  engine_version          = "8.0"
  instance_class          = "db.t3.micro"
  allocated_storage       = 20
  db_subnet_group_name    = aws_db_subnet_group.private_rds.name
  vpc_security_group_ids  = [aws_security_group.rds_sg.id]
  username                = "emsadmin"
  password                = var.db_password
  skip_final_snapshot     = true
  backup_retention_period = 7
}
 
 
 