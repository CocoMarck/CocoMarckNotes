# Gabinete de madera ATX
- [Tamaños de placas base](https://www.wikiversus.com/informatica/placas-base/formatos/)
- [Tamaños de fuentes de alimentación](https://www.wikiversus.com/informatica/fuentes-alimentacion/dimensiones-y-formatos/)
 
## Componentes
- ATX `Vector2D`: $(305, 244)mm = (30.5, 24.4)cm$. 
- FuenteDePoder `Vector3D`: $(86, 140, 150)mm = (8.6, 14, 15)cm$

## Lógica
- Medición en centímetros.

### Tipos de madera
- Madera flaca: Grosor $3.2 mm = 0.32cm$.
- Madera gruesa: Grosor $1.0 cm$.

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
    round(ATX.y \cdot 1.75, ATX.x + FuenteDePoder.z \cdot 1.2) 
    ```
    ```math
    \text{= }
    round(24.4 \cdot 1.75, 30.5 + 15 \cdot 1.2) =
    43, 49
    ```

    > El valor esta redondeado para no batallar.

    Rotaremos 90 grados la placa. Los dispositivos, puertos. Deberán estar al aire.

    Imagen ilustrativa:

    ![Base](gabinete-atx/base.svg)

#### Soportes para placa base
Haremos 6 maderas gruesas de `Vector2D`: $4x4cm$. Si puedes de menos size mejor, eso si, tiene que caber el tornillo.

#### Para atornillar en la madera
Asi como se vio en la imagen anterior marcaremos en la tabla un punto por cada hueco que hay en la placa. Quitamos la placa, y después  haremos agujeros en cada punto marcado en la madera.

En cada hueco, ponemos los soportes de la placa base, con tornillos tipo 2.

Imagen ilustrativa:

![Base con soportes para placa](gabinete-atx/base-soportes-placa.svg)

#### Soporte estructural de la base
- Dos madera gruesa `Vector2D`: $(43-8), 4 = 35, 4$
- Dos madera gruesa `Vector2D`: $4, 49$

Los las maderas alrededor de la base, cara opuesta donde están los soportes.

Imagen ilustrativa, como se ve la cara opuesta:

![Base soporte estructural](gabinete-atx/base-soporte-estructural.svg)

### Espacio huecos para cablerio
Tres huecos de `Vector2` $8, 4$. En posiciones `Vector2D`:
1. $30, 4$
2. $30, 12$
3.  $30, 20$

Imagen ilustrativa:

![Base con huecos para cablerio](gabinete-atx/base-huecos-cablerio.svg)

---

### Soportes duplicados
#### SoporteLocoTipo1
- Madera gruesa.
- Tamaño `Vector2D`: $MaderaFlacaBase.x, 4 = 43, 4$

Imagen ilustrativa:

![SoporteLocoTipo1](gabinete-atx/soporte-loco-tipo1.svg)

#### SoporteLocoTipo2
- Madera gruesa.
- Tamaño `Vector2D`: $(FuenteDePoder.z \cdot 1.1)-8, 4 = 17-8, 4 = 9, 4$

Imagen ilustrativa:

![SoporteLocoTipo2](gabinete-atx/soporte-loco-tipo2.svg)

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

    ![Madera con patas](gabinete-atx/madera-patas.svg)

Le integramos los SoporteLocoTipo1, y SoporteLocoTipo2:

![Madera con patas y soportes](gabinete-atx/madera-patas-soportes.svg)


#### Patas 
- `Vector2D`: $4 \cdot 4$

Estas irán en las esquinas de MaderaConPatas, van encima de los soportes locos:

![Madera con patas y patas](gabinete-atx/madera-patas-patas.svg)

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

    ![Madera techo](gabinete-atx/madera-techo.svg)

Le integramos los SoporteLocoTipo1, y SoporteLocoTipo2:

![Madera techo con soportes](gabinete-atx/madera-techo-soportes.svg)

---
### Madera frontal
- MaderaFlacaFrontal `Vector2D`:

    ```math
    MaderaFlacaTecho.y, MaderaFlacaBase.y + 2
    ```
    ```math
    \text{= }
    17, (49+2) = 17, 51
    ```
    > El adicional es por el espacio del grosor de la tablas.

    Imagen ilustrativa:

    ![Madera frontal](gabinete-atx/frontal.svg)

---

---

### Agarrador de PCI thing
- Dos cuadradosPCI `Vector2D`: $4, 4$
- Una flacaPCI `Vector2D`: $4, MaderaFlacaBase.y-1 = 4, 49-1 = 4, 48$

Cada cuadrado en MaderaFlacaNeedPatas, y MaderaFlacaTecho De forma lateral se pone en los cuadros el flacaPCI. De tal forma que si se pone un puerto PCI, su braquet se pueda atornillar, con Pija tipo 1.


---

### Agarrador de fuente de poder
- Dos flacaFuente `Vector2D`: $4, FuenteDePoder.z = 4, 15$

Puestos con pijas tipo 2 en MaderaFlacaNeedPatas de tal forma que se pueda atornillar la fuente de poder con pijas tipo 1.

---

### Tapa (Opcional)
- Solido traslucido flaco (acriliico por ejemplo) `Vector2D`:

    ```math
    MaderaFlacaBase.x + 2, MaderaFlacaBase.y + 2 = 
    43 + 2, 49 + 2 =
    45, 51
    ```

    Imagen ilustrativa:

    ![Tapa](gabinete-atx/tapa.svg)

---

## Agujeros
- Para HW, agregar agujeros para tornillos de HW en MaderaFlacaFrontal, y en MaderaFlacaBase.

---

## Armado

1. Atornillar maderas con pijas tipo 2.

Imagen ilustrativa:

![Armado](gabinete-atx/armado.svg)


Render ilustrativo:

![render](image.png)