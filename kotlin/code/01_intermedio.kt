data class Cat(val name: String, val size: Int)

fun repeatText(times: Int, action: (Int) -> String) = action(times)

interface Bird {
    fun fly(): String }

open class Animal(val name: String)

class Pato(name: String) : Animal(name), Bird {
    override fun fly() = "$name se puso a volar" } 

fun main() {
    val cats = listOf(Cat("Torivio", 3), Cat("Lucio", 5), Cat("Chease", 4))
    var text: String = "Texto repetido"

    val heavy_cats = cats.filter { it.size > 3 }
    val heavy_cats_sorted = heavy_cats.sortedBy {it.name}
    val heavy_cats_names = heavy_cats_sorted.map { it.name }
    
    println(heavy_cats_names)
    println(repeatText(5) { text.repeat(it) } )
    println( Pato("Donald").fly() )
}