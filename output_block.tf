output "ec2" {
  value = aws_instance.teflon.arn
}

output "ec21" {
  value = aws_instance.teflon.id
}

output "vpc" {
  value = aws_vpc.teflon.arn
}

output "vpc1" {
  value = aws_vpc.teflon.id
}

output "rt" {
  value = aws_route_table.teflon.id
}

output "ami" {
  value = data.aws_ami.teflon.id
}


/*output "maya" {
  value = aws_iam_user.users[0].arn
}

output "diana" {
  value = aws_iam_user.users[1].id
}

output "unknown" {
  value = aws_iam_user.users[4].name
}

 */

