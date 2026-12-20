## Introducción
Para este tutorial se recomiendan unas bases intermedias sobre uso de algun lenguaje de programación. Ejemplos: `python, gdscript, c#, java, jvscript`. Kotlin es simple.

#### Convenciones de Nombres (Naming)
El naming es like Java. Predomuna el `camelCase` y `PascalCase`.
* **Clases, Interfaces y Objetos (`PascalCase`):** Primera letra en mayúscula.
  ```kotlin
  class DispositivoMovil
  data class InfoBateria(val nivel: Int)
  ```
* **Funciones, Variables y Parámetros (`camelCase`):** Primera letra en minúscula y cada palabra nueva en mayúscula.
  ```kotlin
  val nivelBateria = 85
  fun calcularTiempoRestante(consumoActual: Int) { }
  ```
* **Constantes de tiempo de compilación (`UPPER_SNAKE_CASE`):** Todo en mayúsculas con guion bajo (solo para `const val` o valores estáticos inmutables).
  ```kotlin
  const val MAX_INTENTOS = 3
  ```
* **Paquetes (`lowercase`):** Siempre todo en minúsculas, sin guiones bajos ni mayúsculas.
  ```kotlin
  package com.usuario.miapp
  ```

### Instalación
> Instalación de aplicación enfocada en Debian 13.

#### 1. Instala OpenJDK y utilidades básicas
```bash
sudo apt update; sudo apt install openjdk-17-jdk wget unzip gradle
```

#### 2. Descarga los Command-line Tools de Android:
Baja el zip de `Command line tools only` desde la página oficial de [Android Developers](https://www.google.com/url?sa=t&source=web&rct=j&url=https%3A%2F%2Fdeveloper.android.com%2Ftools%3Fhl%3Des-419&ved=0CAAQ6vwSahgKEwiQ9-nQhNeYAxUAAAAAHQAAAAAQzBQ&opi=89978449) (para Linux) y extráelo en una carpeta como `$HOME/Android/Sdk/cmdline-tools/latest`.

> Te recomiendo hacerlo en `$HOME/Android/Sdk/cmdline-tools/latest`, ya que así lo demás explicado sera coherente.

#### 3. Configura tus variables de entorno (en tu `$HOME/.bashrc` o `~/.zshrn`):
```bash
nano $HOME/.bashrc
```
```bashrc
export JAVA_HOME=/usr/lib/jvm/java-21-openjdk-amd64
export PATH=$JAVA_HOME/bin:$PATH

export ANDROID_HOME=$HOME/Android/Sdk
export PATH=$PATH:$ANDROID_HOME/cmdline-tools/latest/bin:$ANDROID_HOME/platform-tools
```

> Para no reiniciar sesión para empezar a usarlo, recomiendo hacer los exports en la terminal donde piensas usar este sdk.

#### 4. Acepta licencias e instala las plataformas necesarias
```bash
sdkmanager --licenses
sdkmanager "platform-tools" "platforms;android-34" "build-tools;34.0.0"
```
> Esto debe descargar `Android CLI`.

**Ejemplo de output deseado:**
```

WARNING: The SDK Manager CLI tool (sdkmanager) is deprecated. Android CLI will be used instead.
The 'android' binary can also be found in the cmdline-tools directory, and 'android sdk' is the replacement for 'sdkmanager'.
To learn more about the Android CLI and how to use it, see the documentation (https://d.android.com/tools/agents/android-cli)

Tip: For the best experience using Android CLI with agents, we strongly recommend running android init to install the necessary skills and resources.

Downloading Android CLI...
Unpacking embedded installation...

Terms of Service and License Agreement for the Android Software Development Kit

https://developer.android.com/studio/terms

Google collects usage data for the Android CLI, such as commands, sub-commands, and flags used. This data does not include custom parameters or identifiable information. This information helps improve the tool and is collected in accordance with Google's Privacy Policy.

https://policies.google.com/privacy

Disable Android CLI metrics collection by using the --no-metrics flag.

Tip: For the best experience using Android CLI with agents, we strongly recommend running android init to install the necessary skills and resources.
...oogle.com/android/repository/platform-tools_r37.0.3-linux.zip [##########] 100% (   9.1 MB/   9.1 MB) ETA: ----- 
...s://dl.google.com/android/repository/platform-34-ext7_r03.zip [##########] 100% (  60.3 MB/  60.3 MB) ETA: ----- 
...://dl.google.com/android/repository/build-tools_r34-linux.zip [##########] 100% (  58.4 MB/  58.4 MB) ETA: ----- 
Unzipping platform-tools... [###############################################] 100% (  21.8 MB/  21.8 MB) ETA: ----- 
Unzipping platforms/android-34... [#########################################] 100% (  94.5 MB/  94.5 MB) ETA: ----- 
Unzipping build-tools/34.0.0... [###########################################] 100% ( 150.1 MB/ 150.1 MB) ETA:
```

---

### Como practicar Kotlin rápido
No hace falta armar un proyecto Android completo para practicar la sintaxis. Puedes instalar el compilador puro de `Kotlin` en tu terminal:
```bash
sudo apt install kotlin
```

**Creas un archivo `hola.kt` como adentro:** `fun main() { println("¡Hola Mundo!") }`

**Lo compilas con:** `kotlinc hola.kt -include-runtime -d hola.jar`
Y lo corres con `java -jar hola.jar`.

#### Entorno de trabajo
Recomiendo usar `VSCode`/`Codium`, con la extensión: [Kotlin IDE for Visual Studio Code](https://marketplace.visualstudio.com/items?itemName=fwcd.kotlin)

---

### Kotlin de 0 a básico
Kotlin es de tipado estatico, pero es simple. Digamos que es un python con tipado estatico.

#### Variables y tipos
En Kotlin decides si una variable puede cambiar `var` o es inmutable `val`. Dale prioridad a usar full `val`, te obliga a ser mas coherente con el code.
```kotlin
val nombre = "CeluViejo"
var bateria = 85
var version: Double = 6.0
```

**Seguridad contra Nulos (Null Safety)**

Kotlin te obliga a declarar si algo puede ser nulo usando `?`:
```kotlin
var modelo: String? = null
println(modelo?.length)             // Llamada segura: imprime "null" sin crashear
val texto = modelo ?: "Genérico"    // Operador Elvis: valor por defecto si es null.
```
> Recordatorio: Si no puede ser nulo, y le metes `null`, crash directo.

**Funciones**

Se declaran con `fun`. Sí es da una sola línea, puedes usar `=`:
```kotlin
fun saludar(usuario: String, veces: Int = 1): String {
    return "Hola $usuario ".repeat(veces) // Interpolación de strings con `$`
}

fun sumar(a: Int, b: Int) = a + b
```

**Condicionales y bucles**
`if` y `when` (el equivalente al `math/case` de Python) devuelve valores:
```kotlin
val estado = if (bateria > 20) "OK" else "Baja"

when (bateria) {
    100 -> println("Carga completa")
    in 1..20 -> println("Conecta el cargador")
    else -> println("Funcionando normal")
}

// Bucle for
val apps = listOf("NewPipe", "VLC", "Auxio")
for (app in apps) {
    println("Instalado $app")
}
```

**Clases de datos (Data Classes)**
Te crea automáticamente el constructor, `toString()`, `equals()` y `copy()` en una sola línea:
```kotlin
data class Dispositivo(val marca: String, val androidVersion: Int)
val miCelu = Dispositivo("Moto G", 6)
println(miCelu) // Imprime: `Dispositivo(marca=Moto G, androidVersion=6)`
```

---

### Ejemplo de código
```kotlin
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
        println(Tecnology("Dia del platano", 4)) }
    
    println("\nApps instaladas: ")
    for (app in listOf("NewPipe", "F-Droid", "SuperTux")) {
        println("- Instalado: $app")}
}
```