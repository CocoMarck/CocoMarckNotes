// kotlinc -version info: kotlinc-jvm 1.3-SNAPSHOT (JRE 21.0.13.1+2-1-deb13u1-Debian). Por eso se usan métodos viejos.

package intermedio

import java.util.Scanner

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

data class Option(val id: Int, val name: String)

fun renderMenu(options: List<Option>): String {
    var text: String = ""
    for (o: Option in options) {
        text += "${o.id}: ${o.name}\n"
    }
    return text
}
fun renderCats(cats: List<Cat>): String {
    var text: String = ""
    for (c: Cat in cats) {
        text += "${c.name} mide ${c.size} metros\n"
    }
    return text
}
fun catOptions(cats: List<Cat>): List<Option>{
    var options: MutableList<Option> = mutableListOf()
    var index: Int = 0
    for (c: Cat in cats){
        options.add(Option(index, c.name))
        index += 1
    }
    return options
}

fun lopiloops(cats: MutableList<Cat>, options: List<Option>) {
    var loop: Boolean = true
    val scanner = Scanner(System.`in`)
    while (loop) {
        println( renderMenu(options) )
        println("Option: ")
        val id: Int = scanner.nextInt()
        for (o: Option in options){
            if (id == o.id){
                when (o.name){
                    "list" -> println(renderCats(cats))
                    "remove" -> {
                        println( renderMenu(catOptions(cats)) )
                        println("Write index")
                        val index: Int = scanner.nextInt()
                        cats.removeAt(index)
                    }
                    "add" -> {
                        println("Name: ")
                        val name: String = scanner.next()
                        println("Size: ")
                        val size: Int = scanner.nextInt()
                        cats.add(Cat(name, size))
                    }
                    "exit" -> loop = false }
                break } 
            } 
        }
}

fun main() {
    val cats = mutableListOf(Cat("Torivio", 3), Cat("Lucio", 5), Cat("Chease", 4))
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

    val options: List<Option> = listOf(
        Option(1, "list"), Option(2, "add"), Option(3, "remove"), Option(0, "exit")
    )
    lopiloops(cats, options)
}
