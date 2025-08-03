# this code is used to create an ec2 instance using a module reference.
# reference file is module/ec2_module/main.tf.

provider"aws"  {
    region = "us-east-1"
}

module "ec2_instance_creation_using_module_reference" {
    source = "/Users/anshujee/Work/Learn_Terraform/Tf_Basic/module/ec2_module"
    ami_value = "ami-020cba7c55df1f615"
    instance_value = "t2.micro"
    cidr_block_vpc = "10.0.0.0/16"
    subnet_cidr_block = "10.0.0.0/24"
    
}