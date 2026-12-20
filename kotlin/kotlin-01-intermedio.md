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
    is Estado.Fallo -< "Error: ${e.motivo}" }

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