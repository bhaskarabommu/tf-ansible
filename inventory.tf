resource "local_file" "ansible_inventory" {
  filename = "inventory.ini"
  content  = templatefile("${path.module}/inventory.tpl", {
    public_ip = aws_instance.web.public_ip
  })
}
