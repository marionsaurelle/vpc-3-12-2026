resource "aws_instance" "web" {
  ami = "ami-02dfbd4ff395f2a1b" # Amazon Linux (example)
  instance_type = "t2.micro"
  subnet_id = aws_subnet.pubsub1.id
  vpc_security_group_ids = [ aws_security_group.web_server_sg.id ] 
  key_name = aws_key_pair.key1.key_name
  user_data = filebase64("setup.sh")
  
  tags = {
    Name = "Terraform_instance"
  }
}
