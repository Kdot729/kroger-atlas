table "category_upc" {
  schema = schema.public
  column "category" {
    null = false
    type = text
  }
  column "target_upc" {
    null = false
    type = text
  }
  primary_key {
    columns = [column.target_upc]
  }
}
schema "public" {
  comment = "standard public schema"
}
