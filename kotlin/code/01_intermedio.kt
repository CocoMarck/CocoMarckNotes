// kotlinc -version info: kotlinc-jvm 1.3-SNAPSHOT (JRE 21.0.13.1+2-1-deb13u1-Debian). Por eso se usan métodos viejos.

package intermedio

data class Cat(val name: String, val size: Int)

fun repeatText(times: Int, action: (Int) -> String) = action(times)

interface Bird {
    fun fly(): String
}

open class Animal(val name: String)

class Pato(name: String) : Animal(name), Bird {
    override fun fly() = "$name se puso a volar"
}

sealed class State {
    object Loading : State()
    data class WithoutPermission(val permission: String) : State()
}

fun description(s: State) = when (s) {
    is State.Loading -> "Leyendo..."
    is State.WithoutPermission -> "Sin permiso de ${s.permission}"
}

fun String.isLowercaseBro() = this == this.toLowerCase()

fun main() {
    val cats = listOf(Cat("Torivio", 3), Cat("Lucio", 5), Cat("Chease", 4))
    val text: String = "Texto repetido"

    val heavyCats = cats.filter { it.size > 3 }
    val heavyCatsSorted = heavyCats.sortedBy { it.name }
    val heavyCatsNames = heavyCatsSorted.map { it.name }

    println(heavyCatsNames)
    println(repeatText(5) { text.repeat(it) })
    println(Pato("Donald").fly())
    println(description(State.WithoutPermission("fly in the moon")))
    println("hola".isLowercaseBro())

    val parsed = try {
        "abc".toInt()
    } catch (e: NumberFormatException) {
        println("No es número: $e")
        0
    }
    println(parsed)
}
