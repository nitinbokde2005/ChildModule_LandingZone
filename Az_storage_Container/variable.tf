variable "strg_acc" {}

variable "containers" {
  type = map(object({
    name            = string
    storage_acc_key = string
  }))
}