# ==========================================
# Latest Amazon Linux 2 AMI
# ==========================================

data "aws_ami" "amazon_linux" {

  most_recent = true

  owners = ["amazon"]

  filter {
    name   = "name"
    values = ["amzn2-ami-hvm-*-x86_64-gp2"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

# ==========================================
# Web Server Launch Template
# ==========================================

resource "aws_launch_template" "web_lt" {

  name_prefix   = "web-lt-"
  image_id      = data.aws_ami.amazon_linux.id
  instance_type = "t3.micro"

  vpc_security_group_ids = [
    aws_security_group.web_sg.id
  ]

  user_data = base64encode(<<EOF
#!/bin/bash
yum update -y
yum install -y httpd

systemctl enable httpd
systemctl start httpd

echo "<h1>Web Server - $(hostname)</h1>" > /var/www/html/index.html
EOF
  )

  tag_specifications {

    resource_type = "instance"

    tags = {
      Name = "Web-Server"
    }
  }
}

# ==========================================
# App Server Launch Template
# ==========================================

resource "aws_launch_template" "app_lt" {

  name_prefix   = "app-lt-"
  image_id      = data.aws_ami.amazon_linux.id
  instance_type = "t3.micro"

  vpc_security_group_ids = [
    aws_security_group.app_sg.id
  ]

  user_data = base64encode(<<EOF
#!/bin/bash
yum update -y

echo "Application Server" > /home/ec2-user/app.txt
EOF
  )

  tag_specifications {

    resource_type = "instance"

    tags = {
      Name = "App-Server"
    }
  }
}
