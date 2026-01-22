# terraform {
#   backend "s3" {
#     bucket         = "sprint3-terraform-state-22012026"
#     key            = "infra/terraform.tfstate"
#     region         = "ap-southeast-1"
#     dynamodb_table = "terraform-locks"
#     encrypt        = true
#   }
# }