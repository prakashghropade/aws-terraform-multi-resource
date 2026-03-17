data "aws_instances" "all" {}

data "aws_instance" "devops_server" {
  for_each    = toset(data.aws_instances.all.ids)
  instance_id = each.value
}

output "ec2_details" {
  value = {
    for id, inst in data.aws_instance.devops_server :
    id => {
      public_ip  = inst.public_ip
      private_ip = inst.private_ip
      public_dns = inst.public_dns
      instance_type = inst.instance_type
      state = inst.instance_state
    }
  }
}