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
Una interfaz define qué deba saber hacer una clase. Para heredar de una clase, esta debe marcarse como `open`.
