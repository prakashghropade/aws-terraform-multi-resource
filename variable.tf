variable "bucket_name" {
   type = set(string)
   default = [ "prakash-bucket-100000", "prakash-bucket-2", "prakash-bucket-3"]
}

variable "instances" {
    type = map(object({
      instance_type : string
      ami = string
      volume_size: number
      name: string
    }))

    default = {

      "sever1" = {
      instance_type : "t3.micro"
      ami = "ami-0a14f53a6fe4dfcd1"
      volume_size: 20
      name: "devops-instance"
      },

      "sever2" = {
      instance_type : "c7i-flex.large"
      ami = "ami-0a14f53a6fe4dfcd1"
      volume_size: 15
      name: "testing-instance"
      },

      "sever3" = {
      instance_type : "t3.small"
      ami = "ami-0a14f53a6fe4dfcd1"
      volume_size: 22
      name: "development-instance"
      },
    }
  
}

variable "env" {
    type = string
    default = "dev"
}

variable "vpc_name" {
    type = string
    default = "devops-vpc"
}