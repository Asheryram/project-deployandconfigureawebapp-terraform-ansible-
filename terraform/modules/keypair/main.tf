resource "tls_private_key" "this" {
  algorithm = "RSA"
  rsa_bits  = 4096
}

resource "local_file" "private_key" {
  content         = tls_private_key.this.private_key_pem
  filename        = "${path.root}/id_rsa"
  file_permission = "0600"
}

resource "aws_key_pair" "this" {
  key_name   = "tf-ansible-key"
  public_key = tls_private_key.this.public_key_openssh
  tags = {
    Name        = "tf-ansible-key"
    Environment = "dev"
    Project     = "webapp"
    Owner       = "Yram"
  }
}
