resource "aws_instance" "teflon" {
  instance_type          = var.instance_type
  ami                    = data.aws_ami.teflon.id
  vpc_security_group_ids = [aws_security_group.teflon.id]
  subnet_id              = aws_subnet.teflon.id
  key_name               = var.key
  user_data              = file("web.sh")

  lifecycle {
    create_before_destroy = true
  }
  tags = {
    Name = local.maya
  }
}

resource "aws_instance" "teflon1" {
  instance_type          = var.instance_type1
  ami                    = data.aws_ami.tony.id
  vpc_security_group_ids = [aws_security_group.tony.id]
  subnet_id              = aws_subnet.teflon1.id
  provider               = aws.europe
  key_name               = var.key1
  user_data              = file("web1.sh")

  lifecycle {
    prevent_destroy = false
  }

  tags = {
    Name = local.diana
  }
}

resource "aws_instance" "teflon2" {
  instance_type          = var.instance_type
  ami                    = data.aws_ami.teflon.id
  vpc_security_group_ids = [aws_security_group.teflon.id]
  subnet_id              = aws_subnet.teflon2.id
  key_name               = var.key

  lifecycle {
    create_before_destroy = true
  }
  tags = {
    Name = local.mickiy
  }
}

resource "aws_instance" "teflon3" {
  instance_type          = var.instance_type1
  ami                    = data.aws_ami.tony.id
  vpc_security_group_ids = [aws_security_group.tony.id]
  subnet_id              = aws_subnet.teflon3.id
  provider               = aws.europe
  key_name               = var.key1

  lifecycle {
    ignore_changes = [tags]
  }

  tags = {
    Name = local.tatam
  }
}