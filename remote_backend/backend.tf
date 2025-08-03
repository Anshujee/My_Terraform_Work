 terraform {
    backend "s3" {
        bucket         = "anshujee-terraform-state-bucket"
        key            = "anshu/terraform.tfstate"
        region         = "us-east-1"
        encrypt = true
        dynamodb_table = "terraform-lock-table"
 
    }
}