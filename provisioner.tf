resource "null_resource" "ansible_provision" {

  depends_on = [aws_instance.web]

  provisioner "local-exec" {
    command = "ansible-playbook -i inventory.ini nginx.yml"
  }
}
