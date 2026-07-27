# ======================================
# Public Route Table
# ======================================

resource "aws_route_table" "public_rt" {

  vpc_id = aws_vpc.main.id

  tags = {
    Name = "Public-Route-Table"
  }
}

# ======================================
# Public Route to Internet Gateway
# ======================================

resource "aws_route" "public_route" {

  route_table_id         = aws_route_table.public_rt.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.igw.id
}

# ======================================
# Associate Public Subnet 1
# ======================================

resource "aws_route_table_association" "public_assoc_1" {

  subnet_id      = aws_subnet.public_subnet_1.id
  route_table_id = aws_route_table.public_rt.id
}

# ======================================
# Associate Public Subnet 2
# ======================================

resource "aws_route_table_association" "public_assoc_2" {

  subnet_id      = aws_subnet.public_subnet_2.id
  route_table_id = aws_route_table.public_rt.id
}

# ======================================
# Private Route Table
# ======================================

resource "aws_route_table" "private_rt" {

  vpc_id = aws_vpc.main.id

  tags = {
    Name = "Private-Route-Table"
  }
}

# ======================================
# Associate Private Subnet 1
# ======================================

resource "aws_route_table_association" "private_assoc_1" {

  subnet_id      = aws_subnet.private_subnet_1.id
  route_table_id = aws_route_table.private_rt.id
}

# ======================================
# Associate Private Subnet 2
# ======================================

resource "aws_route_table_association" "private_assoc_2" {

  subnet_id      = aws_subnet.private_subnet_2.id
  route_table_id = aws_route_table.private_rt.id
}
