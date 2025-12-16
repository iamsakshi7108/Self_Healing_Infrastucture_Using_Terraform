variable "vpc_cidr" {
    default = "10.0.0.0/16" 
}

variable "public_cidr1" {
    default = "10.0.0.0/20"
  
}

#for public subnet1
variable "AZ1" {
    default = "us-west-1a"
  
}

variable "public_cidr2" {
    default = "10.0.16.0/20"
  
}

#for public subnet2
variable "AZ2" {
    default = "us-west-1c"
  
}

variable "IGW_cidr" {
  default = "0.0.0.0/0"
}