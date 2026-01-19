resource "aws_instance" "this" {
  ami                    = data.aws_ami.amazon_linux_2.id
  instance_type          = "t2.micro"
  key_name               = var.key_name
  vpc_security_group_ids = [var.sg_id]

 tags = merge(var.common_tags, {
    Name = "terraform-ansible-web-instance"
  })
}
