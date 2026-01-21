variable "instance_count" {
  description = "Number of instances to create"
  type        = number
  default     = 2
}

variable "instance" {
  type        = string
  description = "type of an instance"
  default     = "t3.small"
}

variable "environment" {
  type        = string
  description = "default environment prod"
  default     = "prod"
}

variable "outbound_ports" {
  type    = number
  default = 0
}


variable "instance_name" {
  type        = list(string)
  description = "Names of the instances (master-node or agent-node)"
  default     = ["master-node", "agent-node"]

  validation {
    condition     = alltrue([for name in var.instance_name : contains(["master-node", "agent-node"], name)])
    error_message = "instance_name must be master-node or agent-node"
  }
}
