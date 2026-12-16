# Gabinete de madera ATX
- [Tamaños de placas base](https://www.wikiversus.com/informatica/placas-base/formatos/)
- [Tamaños de fuentes de alimentación](https://www.wikiversus.com/informatica/fuentes-alimentacion/dimensiones-y-formatos/)
 
## Componentes
- ATX `Vector2D`: $(305, 244)mm = (30.5, 24.4)cm$. 
- FuenteDePoder `Vector3D`: $(86, 140, 150)mm = (8.6, 14, 15)cm$

## Lógica
- Medición en centímetros.

### Tipos de madera
- Madera flaca: Grosor 1.2 mm.
- Madera gruesa: Grosor 1.0 cm.

### Colores
- Tonos verdes, placa base/motherboard.
- Tonos amarillos, madera.
- Tonos azules, huecos.
- Tonos celestes, solido traslucido.

### Pijas
- Tipo 1: Pija para madera de cabeza arandela. *Presión soft.*
- Tipo 2: Pija para madera #10, largo 3/4. *Para conectar maderas*
> Puedes tener algo así, no tiene que ser exactamente lo mismo.

### Tipado
- `Vector2D`: Tiene `x horizontal`, `y vertical`.
- `Vector3D`: `x, y, z`

## Piezas

### Base: donde estará la placa el cablerio, y discos duros con tornillo.
- MaderaFlacaBase `Vector2D`:

    ```math
    round(ATX.y \cdot 1.75, ATX.x + FuenteDePoder.x \cdot 1.1) 
    ```
    ```math
    \text{= }
    round(24.4 \cdot 1.75, 30.5 + 8.6 \cdot 1.2) =
    43, 41
    ```

    > El valor esta redondeado para no batallar.

    Rotaremos 90 grados la placa. Los dispositivos, puertos. Deberán estar al aire.

    Imagen ilustrativa:
    
    <svg xmlns="http://www.w3.org/2000/svg" width="43" height="41">
        <rect x="0" y="0" width="43" height="41" fill="yellow" />
        <rect x="0" y="0" width="24" height="30" fill="green" />
    </svg>

#### Soportes para placa base
Haremos 6 maderas gruesas de `Vector2D`: $4x4cm$. Si puedes de menos size mejor, eso si, tiene que caber el tornillo.

#### Para atornillar en la madera
Asi como se vio en la imagen anterior marcaremos en la tabla un punto por cada hueco que hay en la placa. Quitamos la placa, y después  haremos agujeros en cada punto marcado en la madera.

En cada hueco, ponemos los soportes de la placa base, con tornillos tipo 2.

Imagen ilustrativa:

<svg xmlns="http://www.w3.org/2000/svg" width="43" height="41">
    <rect x="0" y="0" width="43" height="41" fill="yellow" />
    <rect x="0" y="0" width="4" height="4" fill="rgb(64, 64, 0)" />
    <rect x="20" y="0" width="4" height="4" fill="rgb(64, 64, 0)" />
    <rect x="0" y="11" width="4" height="4" fill="rgb(64, 64, 0)" />
    <rect x="20" y="11" width="4" height="4" fill="rgb(64, 64, 0)" />
    <rect x="0" y="26" width="4" height="4" fill="rgb(64, 64, 0)" />
    <rect x="20" y="26" width="4" height="4" fill="rgb(64, 64, 0)" />
</svg>

#### Soporte estructural de la base
- Dos madera gruesa `Vector2D`: $(43-8), 4 = 35, 4$
- Dos madera gruesa `Vector2D`: $4, 41$

Los las maderas alrededor de la base, cara opuesta donde están los soportes.

Imagen ilustrativa, como se ve la cara opuesta:

<svg xmlns="http://www.w3.org/2000/svg" width="43" height="41">
    <rect x="0" y="0" width="43" height="41" fill="yellow" />
    <rect x="0" y="0" width="4" height="41" fill="rgb(128, 128, 0)" />
    <rect x="39" y="0" width="4" height="41" fill="rgb(128, 128, 0)" />
    <rect x="4" y="0" width="35" height="4" fill="rgb(64, 64, 0)" />
    <rect x="4" y="37" width="35" height="4" fill="rgb(64, 64, 0)" />
</svg>

### Espacio huecos para cablerio
Tres huecos de `Vector2` $8, 4$. En posiciones `Vector2D`:
1. $30, 4$
2. $30, 12$
3.  $30, 20$

Imagen ilustrativa:

<svg xmlns="http://www.w3.org/2000/svg" width="43" height="41">
    <rect x="0" y="0" width="43" height="41" fill="yellow" />
    <rect x="0" y="0" width="4" height="4" fill="rgb(64, 64, 0)" />
    <rect x="20" y="0" width="4" height="4" fill="rgb(64, 64, 0)" />
    <rect x="0" y="11" width="4" height="4" fill="rgb(64, 64, 0)" />
    <rect x="20" y="11" width="4" height="4" fill="rgb(64, 64, 0)" />
    <rect x="0" y="26" width="4" height="4" fill="rgb(64, 64, 0)" />
    <rect x="20" y="26" width="4" height="4" fill="rgb(64, 64, 0)" />
    <rect x="30" y="4" width="8" height="4" fill="blue" />
    <rect x="30" y="12" width="8" height="4" fill="blue" />
    <rect x="30" y="20" width="8" height="4" fill="blue" />
</svg>

---

### Soportes duplicados
#### SoporteLocoTipo1
- Madera gruesa.
- Tamaño `Vector2D`: $MaderaFlacaBase.x, 4 = 43, 4$

Imagen ilustrativa:

<svg xmlns="http://www.w3.org/2000/svg" width="43" height="4">
    <rect x="0" y="0" width="43" height="4" fill="yellow"/>
</svg>

#### SoporteLocoTipo2
- Madera gruesa.
- Tamaño `Vector2D`: $(FuenteDePoder.z \cdot 1.1)-8, 4 = 17-8, 4 = 9, 4$

Imagen ilustrativa:

<svg xmlns="http://www.w3.org/2000/svg" width="9" height="4">
    <rect x="0" y="0" width="9" height="4" fill="yellow"/>
</svg>

### Madera con patas
- MaderaFlacaNeedPatas `Vector2D`:  
    ```math
    round(MaderaFlacaBase.x, FuenteDePoder.z \cdot 1.1)
    ```
    ```math
    \text{= }
    round(43, 15 \cdot 1.1) =
    43, 17
    ```

    Imagen ilustrativa:

    <svg xmlns="http://www.w3.org/2000/svg" width="43" height="17">
        <rect x="0" y="0" width="43" height="17" fill="yellow"/>
    </svg>

Le integramos los SoporteLocoTipo1, y SoporteLocoTipo2:

<svg xmlns="http://www.w3.org/2000/svg" width="43" height="17">
    <rect x="0" y="0" width="43" height="17" fill="yellow"/>
    <rect x="0" y="0" width="43" height="4" fill="rgb(127, 127, 0)"/>
    <rect x="0" y="13" width="43" height="4" fill="rgb(127, 127, 0)"/>
    <rect x="0" y="4" width="4" height="9" fill="rgb(63, 63, 0)"/>
    <rect x="39" y="4" width="4" height="9" fill="rgb(63, 63, 0)"/>
</svg>


#### Patas 
- `Vector2D`: $4 \cdot 4$

Estas irán en las esquinas de MaderaConPatas, van encima de los soportes locos:

<svg xmlns="http://www.w3.org/2000/svg" width="43" height="17">
    <rect x="0" y="0" width="43" height="17" fill="yellow"/>
    <rect x="0" y="0" width="4" height="4" fill="yellow"/>
    <rect x="0" y="0" width="43" height="4" fill="rgb(127, 127, 0)"/>
    <rect x="0" y="13" width="43" height="4" fill="rgb(127, 127, 0)"/>
    <rect x="0" y="4" width="4" height="9" fill="rgb(63, 63, 0)"/>
    <rect x="39" y="4" width="4" height="9" fill="rgb(63, 63, 0)"/>
    <rect x="0" y="0" width="4" height="4" fill="rgb(31, 31, 0)"/>
    <rect x="0" y="13" width="4" height="4" fill="rgb(31, 31, 0)"/>
    <rect x="39" y="0" width="4" height="4" fill="rgb(31, 31, 0)"/>
    <rect x="39" y="13" width="4" height="4" fill="rgb(31, 31, 0)"/>
</svg>

---

### Madera techo
- MaderaFlacaTecho `Vector2D`:  
    ```math
    round(MaderaFlacaBase.x, FuenteDePoder.z \cdot 1.1)
    ```
    ```math
    \text{= }
    round(43, 15 \cdot 1.1) =
    43, 17
    ```

    Imagen ilustrativa:

    <svg xmlns="http://www.w3.org/2000/svg" width="43" height="17">
        <rect x="0" y="0" width="43" height="17" fill="yellow"/>
    </svg>

Le integramos los SoporteLocoTipo1, y SoporteLocoTipo2:

<svg xmlns="http://www.w3.org/2000/svg" width="43" height="17">
    <rect x="0" y="0" width="43" height="17" fill="yellow"/>
    <rect x="0" y="0" width="43" height="4" fill="rgb(127, 127, 0)"/>
    <rect x="0" y="13" width="43" height="4" fill="rgb(127, 127, 0)"/>
    <rect x="0" y="4" width="4" height="9" fill="rgb(63, 63, 0)"/>
    <rect x="39" y="4" width="4" height="9" fill="rgb(63, 63, 0)"/>
</svg>

---
### Madera frontal
- MaderaFlacaFrontal `Vector2D`:

    ```math
    MaderaFlacaTecho.y, MaderaFlacaBase.y + 2
    ```
    ```math
    \text{= }
    17, (41+2) = 17, 43
    ```
    > El ocho es el el grosor de la tablas base.

    Imagen ilustrativa:

    <svg xmlns="http://www.w3.org/2000/svg" width="17" height="43">
        <rect x="0" y="0" width="17" height="43" fill="yellow"/>
    </svg>

---

### Tapa (Opcional)
- Solido traslucido flaco (acriliico por ejemplo) `Vector2D`:

    ```math
    MaderaFlacaBase.x + 2, MaderaFlacaBase.y + 2 = 
    43 + 2, 41 + 2 =
    45, 43
    ```

    Imagen ilustrativa:
    
    <svg xmlns="http://www.w3.org/2000/svg" width="43" height="41">
        <rect x="0" y="0" width="43" height="41" fill="skyblue" />
    </svg>

---
## Armado

Imagen ilustrativa

<svg xmlns="http://www.w3.org/2000/svg" width="100" height="100">
    <rect x="0" y="0" width="43" height="17" fill="yellow"/>
    <rect x="0" y="0" width="43" height="4" fill="rgb(127, 127, 0)"/>
    <rect x="0" y="13" width="43" height="4" fill="rgb(127, 127, 0)"/>
    <rect x="0" y="4" width="4" height="9" fill="rgb(63, 63, 0)"/>
    <rect x="39" y="4" width="4" height="9" fill="rgb(63, 63, 0)"/>
    <rect x="0" y="17" width="43" height="41" fill="yellow" />
    <rect x="0" y="17" width="4" height="4" fill="brown" />
    <rect x="20" y="17" width="4" height="4" fill="brown" />
    <rect x="0" y="30" width="4" height="4" fill="brown" />
    <rect x="20" y="30" width="4" height="4" fill="brown" />
    <rect x="0" y="43" width="4" height="4" fill="brown" />
    <rect x="20" y="43" width="4" height="4" fill="brown" />
    <rect x="30" y="22" width="8" height="4" fill="blue" />
    <rect x="30" y="30" width="8" height="4" fill="blue" />
    <rect x="30" y="38" width="8" height="4" fill="blue" />
    <rect x="43" y="16" width="17" height="43" fill="yellow"/>
    <rect x="0" y="58" width="43" height="17" fill="yellow"/>
    <rect x="0" y="58" width="4" height="4" fill="yellow"/>
    <rect x="0" y="58" width="43" height="4" fill="rgb(127, 127, 0)"/>
    <rect x="0" y="71" width="43" height="4" fill="rgb(127, 127, 0)"/>
    <rect x="0" y="62" width="4" height="9" fill="rgb(63, 63, 0)"/>
    <rect x="39" y="62" width="4" height="9" fill="rgb(63, 63, 0)"/>
    <rect x="0" y="58" width="4" height="4" fill="rgb(31, 31, 0)"/>
    <rect x="0" y="71" width="4" height="4" fill="rgb(31, 31, 0)"/>
    <rect x="39" y="58" width="4" height="4" fill="rgb(31, 31, 0)"/>
    <rect x="39" y="71" width="4" height="4" fill="rgb(31, 31, 0)"/>
</svg>