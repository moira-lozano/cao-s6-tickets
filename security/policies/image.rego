package main

deny contains msg if {
  input[0].Config.User == ""
  msg := "La imagen debe ejecutarse con un usuario no-root."
}

deny contains msg if {
  input[0].Config.User == "root"
  msg := "No se permite ejecutar la imagen como root."
}

deny contains msg if {
  input[0].Config.User == "0"
  msg := "No se permite ejecutar la imagen como UID 0."
}

deny contains msg if {
  count(input[0].Config.Cmd) == 0
  msg := "La imagen debe definir un comando de ejecución."
}
