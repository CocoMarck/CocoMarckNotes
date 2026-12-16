fun repeatedHello(target: String, times: Int = 1): String {
    return "Hola $target ".repeat(times)
}

fun bateryStatus(porcentage: Int): String {
    var status: String = "Funcionamiento normal"
    when (porcentage) {
        100 -> status = "Carga completa"
        in 1..20 -> status = "Conecta el cargador"
    }
    return status
}

data class Tecnology(val brand: String, val androidVersion: Int)

fun main() {
    val mundo: String? = "Mundo"
    val crazy_lvl: Int = 2
    val bateria: Int = 85
    
    println(repeatedHello(mundo.toString(), crazy_lvl))
    println("Bataria: $bateria%" )
    println(bateryStatus(bateria))
    if (crazy_lvl >= 2) {
        println("El nivel de locura es demaciado alto... (crazy_lvl=$crazy_lvl)")
        println(Tecnology("Dia del platano", 4)) }
    
    println("\nApps instaladas: ")
    for (app in listOf("NewPipe", "F-Droid", "SuperTux")) {
        println("- Instalado: $app")}
}