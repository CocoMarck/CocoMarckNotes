package intro

fun repeatedHello(target: String, times: Int = 1): String {
    return "Hola $target ".repeat(times)
}

fun batteryStatus(percentage: Int): String {
    var status: String = "Funcionamiento normal"
    when (percentage) {
        100 -> status = "Carga completa"
        in 1..20 -> status = "Conecta el cargador"
    }
    return status
}

data class Technology(val brand: String, val androidVersion: Int)

fun main() {
    val mundo: String? = "Mundo"
    val crazyLvl: Int = 2
    val bateria: Int = 85

    println(repeatedHello(mundo ?: "Mundo", crazyLvl))
    println("Batería: $bateria%")
    println(batteryStatus(bateria))

    if (crazyLvl >= 2) {
        println("El nivel de locura es demasiado alto... (crazyLvl=$crazyLvl)")
        println(Technology("Día del plátano", 4))
    }

    println("\nApps instaladas: ")
    for (app in listOf("NewPipe", "F-Droid", "SuperTux")) {
        println("- Instalado: $app")
    }
}
