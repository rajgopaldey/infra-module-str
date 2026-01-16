variable "sqldb" {
    type = map(object({
        name = string
        server_id = string
        tags = map(string)
    }))
}
 variable "sqlserverids" {
    type = map(string)
 }