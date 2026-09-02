resource "aws_instance" "example" {
  ami           = "ami-0332d564d76dbd8d6"

  instance_type = "t3.micro"
  key_name = aws_key_pair.deployer.key_name
  subnet_id = aws_subnet.main1.id          #this is a dynamic reference to the subnet resource created in vpc.tf
                                       # so we dont need to provide which VPC because subnet knows which VPC belongs
  vpc_security_group_ids = [aws_security_group.allow_tls.id]
  user_data = file("apache.sh")


  tags = {
    Name = "HelloWorld"
  }
}

# ami does not excist => might be because this ami is in different Region 
# for Security groups use VPC security group id

output "ec2_public_ip" {
  value = aws_instance.example.public_ip    #aws_instance.example.user_data
  
}
