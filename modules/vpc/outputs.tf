output "vpc_id" {
    value = aws_vpc.this.id
    description = "ID of the created VPC"
}

output "igw_id" {
    value = aws_internet_gateway.this.id
    description = "id of internet gateway"
}