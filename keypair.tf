resource "aws_key_pair" "dove" {
  key_name   = "dove-key"
  public_key = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIM0WLkvPS+/642TqLcnm/EbeIJ7ugERKYTXb0AxpZNB5 HP@Sufiyan"
}

resource "aws_key_pair" "web" {
  key_name   = "web-key"
  public_key = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIOjPhondVnSQnEVz3yGeK1jmbU/UNku7JcA3C/NGGcXW HP@Sufiyan"
}