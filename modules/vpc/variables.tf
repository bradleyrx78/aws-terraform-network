variable "vpc_cidr" {
    type = string
    description = "cidr block for vpc"
}

variable "vpc_name" {
    type = string
    description = "vpc name"
}

variable "vpc_public_cidr" {
    type=string
    description = "public subnet cidr block"
}

variable "az" {
    type = string
    description = "availability-zone" 
}