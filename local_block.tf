locals {
  Name = var.key
  #ami  = var.ami
  #ec2  = var.tag
  maya   = "${var.maya}-${var.prod}"
  diana  = "${var.diana}-${var.prod}"
  mickiy = "${var.mickiy}-${var.dev}"
  tatam  = "${var.tatam}-${var.dev}"
}

