variable "instance_type" {
  type    = string
  default = "t3.micro"
}

variable "instance_type1" {
  type    = string
  default = "t3.small"
}

variable "key" {
  type = string
  #default = "recovery1"
}

variable "key1" {
  type = string
  #default = "corrupt"
}

variable "cidr_block" {
  type    = string
  default = "10.0.0.0/16"
}

variable "az" {
  type = string
  #default = "us-east-1a"
}

variable "pub1_cidr_block" {
  type    = string
  default = "10.0.1.0/24"
}

variable "az1" {
  type = string
  #default = "us-east-1b"
}

variable "pub2_cidr_block" {
  type    = string
  default = "10.0.2.0/24"
}

variable "pri1_cidr_block" {
  type    = string
  default = "10.0.3.0/24"
}

variable "pri2_cidr_block" {
  type    = string
  default = "10.0.4.0/24"
}

variable "rt_cidr_block" {
  type    = string
  default = "0.0.0.0/0"
}

variable "maya" {
  type    = string
  default = "maya"
}

variable "diana" {
  type    = string
  default = "diana"
}

variable "mickiy" {
  type    = string
  default = "Mickiy"
}

variable "tatam" {
  type    = string
  default = "Tatam"
}

variable "prod" {
  type    = string
  default = "Dev"
}

variable "dev" {
  type    = string
  default = "prod"
}

variable "region" {
  type = string
  #default = "us-east-1"
}

variable "region1" {
  type = string
  #default = "eu-central-1"
}

variable "user" {
  type    = list(string)
  default = ["maya", "diana", "jenny", "tatam", "michael", ]
}

variable "ingress" {
  type = list(number)
  #default = [ 23, 80, 8080, 443, 22 ]

}

variable "egress" {
  type = list(number)
  #default = [0]
}
