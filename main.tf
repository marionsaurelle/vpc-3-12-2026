#vpc code 
resource "aws_vpc" "vpc1" {
  cidr_block = "172.120.0.0/16"  
  instance_tenancy = "default"
  enable_dns_hostnames = true
  enable_dns_support = true
  
  tags = {
    Name = "utc-app"
    env = "Dev"
    Team = "Devops"
  }
}
#internet gateway
resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.vpc1.id


  tags = {
    Name = "utc-app"
    env = "Dev"
    Team = "Devops"
  }
}
#public subnets
resource "aws_subnet" "pubsub1" {
  vpc_id     = aws_vpc.vpc1.id
  map_public_ip_on_launch = true
  cidr_block = "172.120.1.0/24"
  availability_zone = "us-east-1a"

   tags = {
    Name = "pubic-useast-1a"
   }
}
resource "aws_subnet" "pubsub2" {
  vpc_id     = aws_vpc.vpc1.id
  cidr_block = "172.120.2.0/24"
  availability_zone = "us-east-1b"

   tags = {
    Name = "pubic-useast-1b"
   }
}
#private subnets
resource "aws_subnet" "privsub1" {
  vpc_id     = aws_vpc.vpc1.id
  
  cidr_block = "172.120.3.0/24"
  availability_zone = "us-east-1a"

   tags = {
    Name = "private-useast-1a"
   }
}
resource "aws_subnet" "privsub2" {
  vpc_id     = aws_vpc.vpc1.id
  
  cidr_block = "172.120.4.0/24"
  availability_zone = "us-east-1b"

   tags = {
    Name = "private-useast-1b"
   }
} 
# Nat gateway
resource "aws_eip" "nat" {
}

resource "aws_nat_gateway" "nat" {
  allocation_id = aws_eip.nat.id
  subnet_id     = aws_subnet.pubsub1.id
  tags= {
    Name = "Nategateway"
    env = "dev"
  }

  depends_on = [aws_internet_gateway.igw]
}

# Private route table 
resource "aws_route_table" "privrt" {
  vpc_id = aws_vpc.vpc1.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_nat_gateway.nat.id
  }
}

# Public route table
resource "aws_route_table" "pubrt" {
  vpc_id = aws_vpc.vpc1.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw.id
  }
}

# private route table association 
resource "aws_route_table_association" "privrta1" {
  subnet_id      = aws_subnet.privsub1.id
  route_table_id = aws_route_table.privrt.id
}

resource "aws_route_table_association" "privrta2" {
  subnet_id      = aws_subnet.privsub2.id
  route_table_id = aws_route_table.privrt.id
}

# public route table association
resource "aws_route_table_association" "pubrta1" {
  subnet_id = aws_subnet.pubsub1.id
  route_table_id = aws_route_table.pubrt.id
}
resource "aws_route_table_association" "pubrta2" {
  subnet_id = aws_subnet.pubsub2.id
  route_table_id = aws_route_table.pubrt.id
}