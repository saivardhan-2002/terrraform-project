# Latest Ubuntu AMI

data "aws_ami" "ubuntu" {
  most_recent = true

  owners = ["099720109477"]

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}


# Launch Template

resource "aws_launch_template" "public_lt" {

  name_prefix   = "public-launch-template-"
  image_id      = data.aws_ami.ubuntu.id
  instance_type = "t3.micro"

  vpc_security_group_ids = [
    aws_security_group.My-Sg.id
  ]

  user_data = base64encode(file("nginx-installation.sh"))

  tag_specifications {

    resource_type = "instance"

    tags = merge(
      local.common_tags,
      {
        Name = "${local.common_name}-Web-Server"
      }
    )
  }

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name}-Launch-Template"
    }
  )
}