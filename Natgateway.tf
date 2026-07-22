# Elastic IP

resource "aws_eip" "eip" {
  domain = "vpc"

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name}-eip"
    }
  )
}


# NAT Gateway

resource "aws_nat_gateway" "nat" {
  allocation_id = aws_eip.eip.id
  subnet_id     = aws_subnet.public_1.id

  depends_on = [
    aws_internet_gateway.igw
  ]

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name}-nat"
    }
  )
}