
variable "BOUNDARY_ADDR" {
	type = string
	description = "URL for Boundary (e.g. https://boundary.example.com:9200)"
}

variable "BOUNDARY_TOKEN" {
	type = string
	sensitive = true
	description = "Valid boundary token to the URL provided. A token can be obtained by using 'boundary authenticate'"
}

variable "worker_admin_username" {
	type = string
	description = "Username for the worker admin account to be created"
}


variable "worker_admin_password" {
	type = string
	sensitive = true
	description = "Password for the worker admin account to be created"
}


