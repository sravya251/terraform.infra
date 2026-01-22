resource "aws_s3_bucket" "innovative" {
  bucket = "testglobal-artifacts-2026"
 
  tags = {
    Name = "testglobal Artifacts"
  }
}
 
resource "aws_s3_bucket" "log" {
  bucket = "testglobal-logs-2026"
 
  tags = {
    Name = "Innovative Logs"
  }
}
 