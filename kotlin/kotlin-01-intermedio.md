# Kotlin intermedio
#### 1. Lambdas
Una lambda es una función sin nombre que puedes guardar o pasar a otra función. Si tiene un solo parámetro, se llama `it`.
```kotlin
fun aplicar(n: Int, operacion: (Int) -> Int) = operacion(n)

fun main() {
    val doble { x: Int -> x * 2}
    println(doble(4))               // 8
    println(aplicar(5) {it + 1})    // 6
}
```
Si la lambda es el último parámetro, puede ir fuera de los paréntesis.

#### 2. Colecciones
`listOf` crea una lista de solo lectura y `mutableListOf` una que puedes modificar. Estas operaciones devuelven resultados nuevos sin cambiar la lista original.
```kotlin
data class App(val nombre: String, val mb: Int)

fun main() {
    val apps = listOf(App("NewPipe", 12), App("VLC", 40))

    val ligeras = apps.filter { it.mb < 20 }
    val nombres = apps.map { it.nombre }
    val ordenadas = apps.shorterBt {it.mb }

    println(ligeras)
    println(nombres)
    println(ordenadas.first().nombre)
    println(apps.sumOf { it.mb })
}
```

#### 3. Clases e interfaces
Una interfaz define qué debe saber hacer una clase. Para heredar de una clase, esta debe marcarse como `open`.
```kotlin
interface Encendible {
    fun encender(): String }

open class Dispositivo(val marca: String)

class Celular(marca: String) : Dispositivo(marca), Encendible {
    override fun encender() = "$marca encendido" }

fun main() {
    println(Celular("Moto").encender()) }
```

#### 4. Sealed class
Sirve para representar un conjunto cerrado de casos. El compilador comprueba que `when` los cubra todos, así que no necesitas `else`.
```kotlin
sealed calss Estado {
    object Cargando: Estado()
    data class Listo(val nivel: Int) : Estado()
    data class Fallo(val motivo: String : Estado() }

fun describir(e: Estado) = when (e) {
    is Estado.Cargando -> "Leyenda batería..."
    is Estado.Listo -> "Nivel: ${e.nivel}%"
    is Estado.Fallo -> "Error: ${e.motivo}" }

fun main() {
    println( describir(Estado.Listo(85)) ) }
```

#### 5. Funciones de extensión
Agregar funciones a un tipo que ya exista, sin modificador ni heredar de él.
```kotlin
fun Int.comoPorcentaje() = "$this%"

fun main() {
    println(85.comoPorcentaje()) }
```

#### 6. Excepciones
En Kotlin `try` también devuelve un valor. Para conversiones simples suele bastar una función `OnNull` con el operador Elvis.
```kotlin
func main() {
    val a = try {
        "abc".ToInt() 
    } catch (e: NumberFormatException) {
        0
    }

    val b = "abc".toIntOrNull() ?: 0
    println("$a $b") // 0 0
}
```

---

#### Ejemplo de code:
```kotlin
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
```