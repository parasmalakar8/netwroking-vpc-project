resource "aws_vpc" "paras_vpc" {
  cidr_block = "10.0.0.0/16"    
}       

resource "aws_subnet" "paras_subnet" {
  vpc_id     = aws_vpc.paras_vpc.id
  cidr_block = "10.0.1.0/24"
    availability_zone = "ap-south-1a"
    map_public_ip_on_launch = true
}

resource "aws_subnet" "parasharpreet_subnet" {
    vpc_id = aws_vpc.paras_vpc.id
    cidr_block = "10.0.2.0/24"
    availability_zone = "ap-south-1a"
    map_public_ip_on_launch = false
  
}

resource "aws_internet_gateway" "paras_igw" {
  vpc_id = aws_vpc.paras_vpc.id
}

resource  "aws_eip" "paras_eip" {
  domain = "vpc"
}

resource "aws_nat_gateway" "paras_nat_gateway" {
  allocation_id = aws_eip.paras_eip.id
  subnet_id     = aws_subnet.paras_subnet.id
}

resource "aws_route_table" "paras_route_table" {
  vpc_id = aws_vpc.paras_vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.paras_igw.id
  }
}

resource "aws_route_table" "paras_route_table_2" {
  vpc_id = aws_vpc.paras_vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_nat_gateway.paras_nat_gateway.id
  }
}

resource "aws_route_table_association" "paras_route_table_association" {
  subnet_id      = aws_subnet.paras_subnet.id
  route_table_id = aws_route_table.paras_route_table.id
}

resource "aws_route_table_association" "paras_aws_route_table_association" {
  subnet_id        = aws_subnet.parasharpreet_subnet.id
  route_table_id = aws_route_table.paras_route_table_2.id
}
