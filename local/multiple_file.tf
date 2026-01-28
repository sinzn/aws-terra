resource "local_file" "files" {
  for_each = {
    file1 = "Hello from file 1"
    file2 = "Hello from file 2"
    file3 = "Hello from file 3"
  }

  filename = "${path.module}/${each.key}.txt"
  content  = each.value
}

