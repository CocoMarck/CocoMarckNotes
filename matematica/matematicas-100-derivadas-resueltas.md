# 100 Derivadas resueltas
- [Video de 100 derivadas resueltas](https://www.youtube.com/watch?v=B5oxL1AQpLo)
- [10 derivadas con el número $e$ de euler](https://www.youtube.com/watch?v=kLOkAFfeg-g)

![image](./cat-delta.png)

### Ejercicio 80
> Tiempo en video `4:14:11`

```math
y = x \cdot {
    \sqrt{4 -x^{2}}
} 
+ 4 \text{arcsen} ( \frac{x}{2} )
```

"x" por la raíz de cuatro menos "x" al cuadrado, esto mas cuatro
arcoseno de "x" sobre dos

```math
y' = 
\sqrt{4 -x^2} + { 
    \frac{x \cdot -2x}{2 \cdot \sqrt{4 -x^2}} 
} + 4 \cdot 
{
    \frac{
        \frac{1}{2} 
    } { 
        \sqrt{ 1 -{\frac{x}{2}}^2 } 
    }
} 
``` 

```math
\text{=}
\sqrt{4 -x^2} + 
{ 
    \frac
    {x \cdot {\frac{-2x}{2}} }
    { \sqrt{4 -x^2} } 
} + 2
\cdot 
{
    \frac
    { 2 \cdot {\frac{1}{2}} }
    {  {\frac{1}{2}} \cdot \sqrt{ {4 -x^2} } } 
}
```

```math
\text{=}
\sqrt{4 -x^2} + { \frac{-x^2}{\sqrt{4 -x^2}}  }
+ { 
    \frac{ 
        2 \cdot ( \frac{2}{2} )
    }{ 
        \frac{1}{2} \cdot \sqrt{ {4 -x^2} } 
    } 
}
```

```math
\text{=}
\sqrt{4 -x^2} + { \frac{-x^2}{\sqrt{4 -x^2}}  }
+ { 
    \frac{2}{ 
        \frac{1}{2} \cdot \sqrt{ {4 -x^2} } 
    } 
}
```

```math
\text{=}
\sqrt{4 -x^2} - { \frac{x^2}{\sqrt{4 -x^2}}  }
+ { \frac{4}{ \sqrt{ {4 -x^2} } } }
```
```math
\text{=}
[ \sqrt{ 4 -x^2 } \cdot { \frac{\sqrt{ 4 -x^2 }}{\sqrt{ 4 -x^2 }}} ]
-{ \frac{x^2}{\sqrt{4 -x^2}}  }
+ { \frac{4}{ \sqrt{ {4 -x^2} } } }
```
```math
\text{= }
\frac{\sqrt{4-x^2}}{1} \cdot
\frac{
    \sqrt{4-x^2} -x^2 + 4
}{
    \sqrt{4-x^2}
}
```
```math
\text{= }
\frac{
    4 -x^2 -x^2 + 4
}{
    \sqrt{4-x^2}
}
=
\frac{
    4 + 4 -2x^2 
}{
    \sqrt{4-x^2}
}
=
\frac{
    (4 \cdot 2) (-1 \cdot 2 \cdot x^2 )
}{
    \sqrt{4-x^2}
}
```

```math
\text{Sacamos factor común al dos:}
```
```math
\text{= }
\frac{
    2 \cdot (4 -x^2 )
}{
    \sqrt{4-x^2}
}
=
\frac{
    2 \cdot (4 -x^2 )
}{
    \sqrt{4-x^2}
} \cdot
\frac{\sqrt{4-x^2}}{\sqrt{4-x^2}}
=
\frac{
    2 \cdot (4 -x^2 ) \cdot \sqrt{4-x^2}
}{
    \sqrt{4-x^2} \cdot \sqrt{4-x^2}
}
```
```math
\text{Resultado: }
```
```math
\text{= }
\frac{
    2 \cdot (4 -x^2 ) \cdot \sqrt{4-x^2}
}{
    4-x^2
}
=
2 \cdot \sqrt{4-x^2}
```


#### Contexto de soluciones
Resolución para:
```math
\sqrt{ 1 -\frac{x^2}{2^2}}
=
\sqrt{ \frac{4}{4} -\frac{x^2}{4}}
=
\sqrt{ \frac{4 -x^2}{4} }
=
{ \frac{ \sqrt{4 -x^2} }{ \sqrt{4} } }
=
{ \frac{ \sqrt{4 -x^2} }{2} }
=
\frac{1}{2} \cdot \sqrt{ {4 -x^2} }
```

Resolución para:
```math
{ 
    \frac{
        x \cdot { \frac{2 \cdot -1 \cdot x}{2}} 
    }{
        \sqrt{4 -x^2} 
    } 
}
= 
{ 
    \frac{
        x \cdot -1 \cdot x
    }{
        \sqrt{4 -x^2} 
    } 
}
=
{ \frac{-x^2}{\sqrt{4 -x^2}}  }
```

Resolución para:
```math
{ 
    \frac{ 
        2
    }{ 
        \frac{1}{2} \cdot \sqrt{ {4 -x^2} } 
    } 
}
=
{ 
    \frac{ 
        1 \cdot 2
    }{ 
        \frac{1}{2} \cdot \sqrt{ {4 -x^2} } 
    } 
}
=
{ 
    \frac{ 
        (1 \cdot 2) \cdot 2
    }{ 
        {( \frac{1}{2} \cdot 2)} \cdot \sqrt{ {4 -x^2} } 
    } 
}
=
{ \frac{  2 \cdot 2 }{ 1 \cdot \sqrt{ {4 -x^2} } } }
=
{ \frac{4}{ \sqrt{ {4 -x^2} } } }
```

Resolución para:
```math
\sqrt { 4 -x^2 }
= \sqrt{ 4 -x^2 } \cdot { \frac{\sqrt{ 4 -x^2 }}{\sqrt{ 4 -x^2 }} }
```

#### Reglas aplicadas
Primeramente la regla de derivación del producto. Para: 
```math
\sqrt{ 
    1 -{ 
        \frac{x^{2}}{2^{2}}
    }
}
```

- **Regla del producto**: $x \cdot y = x \cdot y' + y \cdot x'$

- **Propiedad de la raíz de una división**: $\sqrt{\frac{A}{B}} = \frac{\sqrt{A}}{\sqrt{B}}$

- **Esto es verdadero**: $\sqrt{x} = \sqrt{x} \cdot \frac{\sqrt{x}}{\sqrt{x}}$. Cualquier numero multiplicado por uno, es lo mismo.

---

### Ejercicio 81
> Momento: `4:17:36`

```math
y = sen^3(2x -3)
```
<p style="text-align: center;">Seno al cubo de dos "x" menos tres.</p>

```math
y' = 3 \cdot sen^{3-1}(2x -3) \cdot sen(2x -3)'
```
```math
\text{= }
3 \cdot sen^{2}(2x -3) \cdot [ cos(2x -3) \cdot (2x-3)' ]
```
```math
\text{= }
3 \cdot sen^{2}(2x -3) \cdot [ cos(2x -3) \cdot 2 ]
```
```math
\text{= }
6 \cdot sen^{2}(2x -3) \cdot cos(2x -3) 
```
<p style="text-align: center;">Podríamos dejarlo asi, pero vamos a seguir simplificando un poco mas.</p>

```math
\text{= }
6 \cdot sen(2x -3) \cdot [ sen(2x -3) \cdot cos(2x-3) ]
```
```math
\text{= }
6 \cdot sen(2x -3) \cdot \frac{sen[2 \cdot (2x-3)]}{2}
=
6 \cdot sen(2x -3) \cdot \frac{sen(4x-6)}{2}
```
```math
\text{= }
\frac{ [6 \cdot sen(2x -3)] \cdot sen(4x-6)}{2}
=
\frac{6}{2} \cdot sen(2x -3) \cdot sen(4x-6)
```
```math
\text{= }
3 sen(2x -3) \cdot sen(4x -6)
```
<p style="text-align: center;">¡Resultado!</p>

#### Reglas aplicadas
- **Regla de la potencia**: 
    $y = ax^b \text{; } y' = a \cdot bx^{b-1}$
- **Como derivar seno**: 
    $(sen{x})' = cos{x}$
- **Regla de la cadena**:
    $y = f(g(x)) {\text{; }} y' = f'[g(x)] \cdot g'(x)$
- **La derivada de una constante siempre es cero**.
- **Identidad**: $sen(a) \cdot cos(a) = \frac{sen(2a)}{2}$
- $\frac{x \cdot y}{2} = \frac{x}{2} \cdot y = x \cdot \frac{y}{2}$

---

### Ejercicio 82
```math
y = \frac{1}{2} tg(x) \cdot sen(2x)
```
Derivar: Unos sobre dos tangente de "x", por seno de "x".

Mirad. Seguramente si escribimos, esta excreción en función simplemente de "x". Evitar la "x". Podríamos simplificar las cosas.

```math
y = \frac{1}{2} \cdot \frac{sen(x)}{cos(x)} \cdot 2 \cdot \frac{sen(2x)}{2}
```
```math
\text{= }
\frac{1}{2} \cdot \frac{sen(x)}{cos(x)} \cdot 2 \cdot sen(x) \cdot cos(x)
```
```math
\text{= }
\frac{1}{2} \cdot \frac{2}{1} \cdot 
\frac{sen(x)}{cos(x)} \cdot \frac{cos(x)}{1} \cdot sen(x) 
=
\frac{2}{2} \cdot \frac{sen(x) \cdot cos(x)}{cos(x)} \cdot sen(x) 
```
```math
\text{= }
sen(x) \cdot sen(x)
=
sen(x)^2
```
Quedo algo bien simple. 

**Ahora si derivemos:**
```math
y' = 2 \cdot sen(x)^{2- 1} \cdot cos(x)
=
2 \cdot sen(x) \cdot cos(x)
=
\frac{2}{1} \cdot \frac{sen(2x)}{2}
=
\frac{2 \cdot sen(2x)}{2}
```

```math
\text{= }
sen(2x)
```

La deriva de "y" es seno de dos "x". Que bonito ejercicio.

### Contexto de soluciones
```math
sen(2x) = 
\frac{sen(2x)}{1} \cdot 1 =
\frac{sen(2x)}{1} \cdot \frac{2}{2} =
\frac{sen(2x) \cdot 2}{1 \cdot 2} =
\frac{sen(2x)}{2} \cdot \frac{2}{1}
```


### Reglas aplicadas
- $sen(a) \cdot cos(a) = \frac{sen(2a)}{2}$
- $tg(x) = \frac{sen(x)}{cos(x)}$
- **Regla de la potencia**: $y = ax^b \text{; } y' = a \cdot bx^{b-1}$
- **Como derivar seno**: $(sen{x})' = cos{x}$
- **Regla de la cadena**: $y = f(g(x)) {\text{; }} y' = f'[g(x)] \cdot g'(x)$

---

### Ejercicio 83
> Momento: `4:23:53`
```math
y = (\frac{x}{1+x})^5
```
Derivar "x" sobre uno mas "x", elevado a la quinta potencia.

```math
y' = 5 \cdot (\frac{x}{1+x})^{5-1} \cdot \frac{x' \cdot (1+x) -x \cdot (1+x)'}{(1+x)^2} 
=
\frac{5}{1} \cdot \frac{x^4}{(1+x)^4} \cdot 
\frac{1 \cdot (1+x) -x \cdot 1}{(1+x)\cdot(1+x)}
```
```math
\text{= }
\frac{5x^4}{(1+x)^4} \cdot
\frac{1 + x -x}{(1+x)\cdot(1+x)}
=
\frac{5x^4}{(1+x)^4} \cdot 
\frac{1}{(1+x)^2}
```
```math
\text{Resultado: } \frac{5x^4}{(1+x)^6}
```

Cinco "x" a la cuarta potencia, sobre uno mas "x", elevado a la sexta potencia.

### Reglas/Propiedades aplicadas
- **Regla la derivada de un cociente**: La derivada de un cociente tipo $f(x) : g(x)$, es; La “derivada del numerador” por el “denominador”, menos el “numerador”, por el “denominador derivado”. Esto dividido entre; el “denominador al cuadrado”.
```math
\frac{d}{dx} [\frac{f(x)}{g(x)}] = 
\frac{ 
    f'(x) \cdot g(x) -f(x) \cdot g'(x) 
}{ [g(x)]^2 }
```

- **Regla de la potencia**: $y = ax^b \text{; } y' = a \cdot bx^{b-1}$

- **Regla de la cadena**: $y = f(g(x)) {\text{; }} y' = f'[g(x)] \cdot g'(x)$

- **Dos potencias de la misma base que se están multiplicando, los exponentes, se suman:** $y^z \cdot y^x = y^{z + x}$

- **Cualquier valor multiplicado por uno, es igual ese valor.**

---

### Ejercicio 84
> Momento: `4:26:58`
```math
y = sen(\sqrt{x} \cdot ln(x))
```
Seno de raíz de "x" por logaritmo neperiano de "x".
```math
y' = cos(\sqrt{x} \cdot ln(x)) \cdot (
    [
        \frac{1}{2} \cdot x^{(\frac{1}{2} -{1})}
    ] \cdot ln(x) + 
    \frac{1}{x} \cdot \sqrt{x}
)
```
```math
\text{= } 
cos(\sqrt{x} \cdot ln(x)) \cdot (
    [\frac{1}{2} \cdot \frac{x^{(\frac{1}{2} -\frac{2}{2})}}{1}] \cdot
    ln(x) + \frac{1}{x} \cdot {\sqrt{x}}
)
=
cos(\sqrt{x} \cdot ln(x)) \cdot (
    [\frac{1}{2} \cdot \frac{x^{(-\frac{1}{2})}}{1}] \cdot 
    ln(x) + \frac{1}{x} \cdot \sqrt{x}
)
```
```math
\text{= }
cos(\sqrt{x} \cdot ln(x)) \cdot (
    [\frac{1}{2} \cdot \frac{1}{x^{(\frac{1}{2})}}] \cdot 
    ln(x) + \frac{1}{x} \cdot \sqrt{x}
)
=
cos(\sqrt{x} \cdot ln(x)) \cdot (
    \frac{1}{2 \cdot x^{(\frac{1}{2})}} \cdot 
    ln(x) + \frac{1}{x} \cdot \sqrt{x}
)
```
```math
\text{= }
cos(\sqrt{x} \cdot ln(x)) \cdot (
    [\frac{1}{2 \cdot x^{(\frac{1}{2})}} \cdot ln(x) ] +
    [\frac{1}{x} \cdot \sqrt{x}]
)
```
```math
cos(\sqrt{x} \cdot ln(x)) \cdot (
    [\frac{ln(x)}{2 \cdot \sqrt{x}} ] +
    [\frac{\sqrt{x}}{x}]
)
=
cos(\sqrt{x} \cdot ln(x)) \cdot (
    \frac{
        [ln(x) \cdot x] + [\sqrt{x} \cdot ({2} \cdot \sqrt{x})]
    }{
        2 \cdot \sqrt{x} \cdot {x}
    }
)
```
```math
\text{= }
cos(\sqrt{x} \cdot ln(x)) \cdot (
    \frac{
        [x \cdot ln(x)] + [2 \cdot x]
    }{
        2 \cdot x \cdot \sqrt{x}
    }
)
=
cos(\sqrt{x} \cdot ln(x)) \cdot (
    \frac{
        x \cdot [ln(x) + 2]
    }{
        2 \cdot x \cdot \sqrt{x}
    }
)
```
```math
\text{Resultado: }
cos(\sqrt{x} \cdot ln(x)) \cdot (
    \frac{ln(x) + 2}{ 2 \cdot \sqrt{x} }
)
```

#### Contexto de soluciones
**Regla del producto**:
```math
[\sqrt{x} \cdot \ln(x)]' = \frac{1}{2\sqrt{x}} \cdot \ln(x) + \sqrt{x} \cdot \frac{1}{x}
```
**Simplificación**:
```math
x^{-\frac{1}{2}} = \frac{1}{x^{\frac{1}{2}}} = \frac{1}{\sqrt{x}}
```

#### Reglas/Propiedades aplicadas

- **Regla de la cadena**: $y = f(g(x)) {\text{; }} y' = f'[g(x)] \cdot g'(x)$

- **Regla de la potencia**: $y = ax^b \text{; } y' = a \cdot bx^{b-1}$

- **Regla del producto**: $x \cdot y = x \cdot y' + y \cdot x'$

- **Como derivar logaritmo neperiano**: $ln'(x) = \frac{1}{x}$

- **Como derivar seno**: $sen'(x) = cos(x)$

- **Raíz cuadrada es exponente decimal `> 0; < 1`**: 
    $\sqrt{x} = x^{\frac{1}{2}}; \sqrt[y]{x} = x^{\frac{1}{y}}$

- **Logaritmo neperiano de "x", es lo mismo que logaritmo base "euler" de "x"**:
    $ln(x) = log_e{x}$

- **Regla del exponente negativo**: $\dfrac{x^{-y}}{1} = \dfrac{1}{x^{y}}$. Eso si, preferiblemente se usa bajo: `x != 0; y != 0`

- **Operar fracciones de forma cruzada:**
    $\dfrac{x}{y} + \dfrac{z}{w} = \dfrac{xw + zy}{yw}$

- **Dos raíces de "x" que se multiplican es igual a "x":** 
```math
\sqrt{x} \cdot \sqrt{x} = 
{x}^{\frac{1}{2}} \cdot {x}^{\frac{1}{2}} = 
x^{ (\frac{1}{2} + \frac{1}{2} )} =
x
```

- **Factor común**: $f(x) \times g(x) + f(x) \times h(x) = f(x) \times ( g(x) + h(x) )$

---

### Ejercicio 85
> Momento: `4:28:25`
```math
y = arctg(2x + 3)
```
$$\text{Derivar arco tangente de dos "x" mas tres.}$$

Esto es una derivada inmediata chaval.
```math
y' = \frac{2}{1 + (2x+3)^2} =
\frac{2}{1 + (4x^2 + 12x + 9)} =
\frac{2}{4x^2 + 12x + 10}
```

$$\text{Sacamos factor común, a un dos. Y cancelamos el dos.}$$
```math
= 
\frac{2}{ (2 \cdot 2 \cdot x^2) + (6 \cdot 2 \cdot x) + (2 \cdot 5)} =
\frac{2 \cdot 1}{ 2 \cdot (2x^2 + 6x + 5)}
```
$$\text{Resultado: } \frac{1}{ 2x^2 + 6x + 5}$$

#### Contexto de soluciones
Derivada:
$$(2x + 3)' = 2 \cdot 1 \cdot x^{1-1} + 0 = 2 \cdot x^{0} = 2$$

Simplificar:
$$(2x + 3)^2 = (2x + 3) \cdot (2x + 3)$$
$$= [ (2x \cdot 2x) + (2x \cdot 3) ] + [(3 \cdot 2x) + (3 \cdot 3)]$$
$$= [4x^2 + 6x] + [6x + 3^2] = 4x^2 + 12x + 9$$

#### Reglas/Propiedades aplicadas
- $arctg'(u) = \dfrac{u'}{1 + u^2}$: La derivada de arco tangente "u" es; "u" sobre uno mas "u" al cuadrado.
- **Regla de la potencia**: $y = ax^b \text{; } y' = a \cdot bx^{b-1}$
- **La derivada de una constante es cero**. No confundir con la regla del múltiplo constante.
- `x != 0; y != 0`:
```math
(x + y)^2 = 
(x + y) \cdot (x + y) =
[ (x \cdot x) + (x \cdot y) ] + [ (y \cdot x) + (y \cdot y) ] =
x^2 + xy + yx + y^2
```

---
### Ejercicio 86
```math
y = ( arcsen(x) )^2
```
<p style="text-align: center;">Derivar arco seno de "x", elevado al cuadrado.</p>

```math
y' = 2 \cdot ( arcsen(x) )^{2-1} \cdot \frac{x'}{1 -x^2}
```
```math
\text{Resultado: } 2 \cdot arcsen(x) \cdot \frac{1}{\sqrt{1 -x^2}}
```

### Contexto de soluciones
$$x' =  1 \cdot 1 \cdot x^{1-1} = x^{0} = 1$$

#### Reglas/Propiedades aplicadas
- **Regla de la potencia**: $y = ax^b \text{; } y' = a \cdot bx^{b-1}$
- **Regla de la cadena**: $y = f(g(x)) {\text{; }} y' = f'[g(x)] \cdot g'(x)$
- $arcsen'(u) = \dfrac{u'}{\sqrt{1 -u^2}}$: La derivada de arco seno de "u", es; derivada de "u", sobre raíz de uno menos "u" al cuadrado.
- Cualquier numero elevado a cero, es uno.

---

### Ejercicio 87
> `4:33:45`
```math
y = \sqrt{ \frac{x-1}{x+1} } = ({ \frac{x-1}{x+1} })^{\frac{1}{2}}
```

Derivada de raíz de "x" menos uno, sobre "x" mas uno.

```math
y' = 
\frac{1}{2} \cdot 
({ \frac{x-1}{x+1} })^{\frac{1}{2} -1} \cdot
( \frac{x-1}{x+1} )'
=
\frac{1}{ 2 \cdot \sqrt{\frac{x-1}{x+1}} } \cdot 
\frac{ 2 }{(x+1)^2}
=
\frac{ 2 }{
    2 \cdot \sqrt{\frac{x-1}{x+1}} \cdot (x+1)^2
}
```
```math
\text{= }
\frac{ 1 }{
    \sqrt{\frac{x-1}{x+1}} \cdot (x+1)^2
}
=
\frac{1}{\frac{ (x-1)^{\frac{1}{2}} }{ (x+1)^{\frac{1}{2}} }} \cdot
\frac{ 1 }{(x+1)^2}
=
\frac{ (x+1)^{\frac{1}{2}} }{ (x-1)^{\frac{1}{2}} } \cdot
\frac{ 1 }{(x+1)^2}
```
```math
\text{= }
\frac{ (x+1)^{\frac{1}{2}} }{ (x-1)^{\frac{1}{2}} \cdot (x+1)^2} =
\frac{ 1 \cdot (x+1)^{\frac{1}{2}} }{ (x-1)^{\frac{1}{2}} \cdot (x+1)^2}
```
```math
\text{= }
\frac{ 1 }{ (x-1)^{\frac{1}{2}}} \cdot \frac{(x+1)^{\frac{1}{2}}}{(x+1)^2} =
\frac{ 1 }{ (x-1)^{\frac{1}{2}}} \cdot (x+1)^{-\frac{3}{2}} =
\frac{ 1 }{ (x-1)^{\frac{1}{2}}} \cdot \frac{1}{(x+1)^{\frac{3}{2}}}
```

Resultado:
```math
\text{= }
\frac{ 1 }{ (x+1) \cdot \sqrt{x+1} \cdot \sqrt{x-1} } = 
\frac{ 1 }{ (x+1) \cdot \sqrt{(x+1) \cdot (x-1)} } =
\frac{ 1 }{ (x+1) \cdot \sqrt{x^2 -1} }
```

La derivada de $y$ es; uno sobre "x" mas uno, por raíz cuadrada de "x" al cuadrado menos uno.

#### Contexto de soluciones
1. Usando la regla de la potencia:
```math
\frac{1}{2} \cdot ({ \frac{x-1}{x+1} })^{\frac{1}{2} -1} =
\frac{1}{2} \cdot \frac{ ({ \frac{x-1}{x+1} })^{\frac{1}{2} -\frac{2}{2}} }{1}
=
\frac{1}{2} \cdot \frac{ 
    ({ \frac{x-1}{x+1} })^{ -\frac{1}{2}} 
}{1}
\text{= }
\frac{1}{2} \cdot 
\frac{1}{ ({ \frac{x-1}{x+1} })^{ \frac{1}{2}} }
=
\frac{1}{ 2 \cdot \sqrt{\frac{x-1}{x+1}} }
```

2. Usando la regla del cociente:
```math
( \frac{x-1}{x+1} )' = 
\frac{ 
    (x-1)' \cdot (x+1) -(x-1) \cdot (x+1)' 
}{(x+1)^2}
=
\frac{ 
    1 \cdot (x+1) [-1 \cdot (x-1)] \cdot 1
}{(x+1)^2}
```
```math
\text{= }
\frac{ x+1 -x+1 }{(x+1)^2} =
\frac{ x-x+1+1 }{(x+1)^2} =
\frac{ 2 }{(x+1)^2}
```

3. Usando la regla de la potencia:
```math
(x-1)' = 1 \cdot 1 \cdot x^{1-1} -0 = x^{0} = 1
```
```math
(x+1)' = 1 \cdot 1 \cdot x^{1-1} +0 = x^{0} = 1
```

4. Multiplicando por uno a conveniencia:
```math
(x+1)^2 = (x+1)^2 \cdot \frac{(x+1)^2}{(x+1)^2} =
 \frac{(x+1)^2 \cdot (x+1)^2}{(x+1)^2}
```

5. Simplificando:
```math
\frac{ 1 }{
    \frac{ (x-1)^{\frac{1}{2}}}{ (x+1)^{\frac{1}{2}} }
}
=
\frac{
    \frac{ (x+1)^{\frac{1}{2}} }{ (x-1)^{\frac{1}{2}} }
}{1}
=    
\frac{ (x+1)^{\frac{1}{2}} }{ (x-1)^{\frac{1}{2}} }
```

6. Simplificando:
```math
\frac{ (x+1)^{\frac{1}{2}} }{ (x+1)^2} =
\frac{ (x+1)^{\frac{1}{2}} }{ 1 } \cdot \frac{1}{(x+1)^2} =
\frac{ (x+1)^{\frac{1}{2}} }{ 1 } \cdot \frac{(x+1)^{-2}}{1} =
(x+1)^{\frac{1}{2} -2} =
```
```math
\text{= }
(x+1)^{\frac{1}{2} -\frac{2}{1}} =
(x+1)^{\frac{1}{2} -\frac{4}{2}} =
(x+1)^{-\frac{3}{2}}
```

7. Simplificando:
```math
(x+1)^{\frac{3}{2}} =
(x+1)^{\frac{1}{2} + \frac{2}{2}} =
(x+1)^{\frac{1}{2}} \cdot (x+1)^{\frac{2}{2}} =
(x+1) \cdot \sqrt{(x+1)} 
```

8. Simplificando:
```math
\sqrt{x+1} \cdot \sqrt{x-1} = 
(x+1)^{\frac{1}{2}} \cdot (x-1)^{\frac{1}{2}} =
[ (x-1) \cdot (x+1) ]^{\frac{1}{2}} = 
\sqrt{(x-1) \cdot (x+1)}
```


#### Reglas aplicadas
- **Regla la derivada de un cociente**: La derivada de un cociente tipo $f(x) : g(x)$, es; La “derivada del numerador” por el “denominador”, menos el “numerador”, por el “denominador derivado”. Esto dividido entre; el “denominador al cuadrado”.
```math
\frac{d}{dx} [\frac{f(x)}{g(x)}] = 
\frac{ 
    f'(x) \cdot g(x) -f(x) \cdot g'(x) 
}{ [g(x)]^2 }
```
- **Regla de la potencia**: $y = ax^b \text{; } y' = a \cdot bx^{b-1}$

- **Regla de la cadena**: $y = f(g(x)) {\text{; }} y' = f'[g(x)] \cdot g'(x)$

- **Esto es verdadero**: $\sqrt{x} = \sqrt{x} \cdot \frac{\sqrt{x}}{\sqrt{x}}$. Cualquier numero multiplicado por uno, es lo mismo.

- **Igualdad**:
```math
\frac{ a^{\frac{1}{2}} }{a^2} = a^{ \frac{1}{2} -2 } =  a^{-\frac{3}{2}}
```

- **Igualdad**:
```math
\frac{1}{\frac{x}{y}} = \frac{\frac{y}{x}}{1} = \frac{y}{x} 
\quad \text{Mientras: } x, y \neq 0
```

- **Igualdad:** $\dfrac{x^{-y}}{1} = \dfrac{1}{x^{y}} \quad x > 0$

- **Igualdad:** $x^{\frac{3}{2}} = \sqrt{x^3} \quad x \geq 0$ 

- **Igualdad:** 
```math
\sqrt{x^3} = 
x^{\frac{3}{2}} =
x^{\frac{1}{2} + \frac{2}{2}} =
x^{\frac{1}{2}} \cdot x^{\frac{2}{2}} =
x \cdot \sqrt{x} 

\quad \text{Mientras: } x \geq 0
```

- **Igualdad:**: 
```math
(x+1) \cdot (x-1) = 
(x \cdot x + x \cdot -1) + (1 \cdot x + 1 \cdot -1) = 
x^2 -x + x -1 = 
x^2 -1
```

- **Igualdad**:
```math
x^n \cdot y^n = (x \cdot y)^n
```

- En un producto, no importa el orden de los factores, el valor es el mismo. Propiedad conmutativa de la multiplicación.

---

### Ejercicio 88
> 4:36:38
```math
y = \frac{tg(2x)}{1 - cotg(2x)}
```
Tangente de dos "x", sobre uno menos cotangente de dos "x".

```math
y' = \frac{ tg'(2x) \cdot [1 -cotg(2x)] - tg(2x) \cdot [1 -cotg(2x)]' }{ [1 -cotg(2x)]^2 }
```
```math
\text{= }
\frac{ 
    [sec^2(2x) \cdot 2] \cdot [1 -cotg(2x)] - tg(2x) \cdot [csc^2(2x) \cdot 2] }{ 
    [1 -cotg(2x)]^2}
=
\frac{ 
    2 \cdot [ ( sec^2(2x) \cdot [1 -cotg(2x)] ) - (tg(2x) \cdot csc^2(2x)) ] }{
    [1 -cotg(2x)]^2}
```
```math
\text{= }
\frac{2}{1} \cdot
\frac{ 
    ( sec^2(2x) \cdot [1 -cotg(2x)] ) - (tg(2x) \cdot csc^2(2x)) }{
    [1 -cotg(2x)]^2}
```

Derivamos con la regla del cociente, la regla de la cadena, la regla de la potencia, y la regla del múltiplo constante.

```math
\text{= }
2 \cdot
\frac{ 
    ( sec^2(2x) -sec^2(2x) \cdot cotg(2x) ) - (tg(2x) \cdot csc^2(2x)) }{
    [1 -cotg(2x)]^2}
```
```math
\text{= }
2 \cdot
\frac{ 
    ( \frac{1}{cos^2(2x)} -\frac{1}{cos^2(2x)} \cdot \frac{cos(2x)}{sen(2x)} ) 
    -(\frac{sen(2x)}{cos{2x}} \cdot \frac{1}{sen^2(2x)}) }{
    [1 -cotg(2x)]^2}
```
```math
\text{= }
2 \cdot
\frac{ 
    sec^2(2x) -4cosec(4x)
} { [1 -cotg(2x)]^2 }
```

Resultado: La derivada de "y" es dos por secante cuadrada de dos "x", menos cuatro cosecante de cuatro "x", sobre uno menos cotangente de dos "x", elevado a dos.


#### Contexto de soluciones
```math
tg'(2x) = 
sec^2(2x) \cdot (2 \cdot [1 \cdot 1 \cdot x^{1-1}]) =
sec^2(2x) \cdot 2
```
```math
1 -cotg'(2x) =
1 -1 \cdot cotg'(2x) = 0 -1 \cdot -csc^2(2x) \cdot (2 \cdot [1 \cdot 1 \cdot x^{1-1}]) =
csc^2(2x) \cdot 2
```

1. Sacamos factor común:
```math
( sec^2(2x) \cdot 2 \cdot [1 -cotg(2x)] ) - (tg(2x) \cdot csc^2(2x) \cdot 2)
=
2 \cdot [ ( sec^2(2x) \cdot [1 -cotg(2x)] ) - (tg(2x) \cdot csc^2(2x)) ]
```

2. Simplificamos:
```math
sec^2(2x) \cdot [1 -cotg(2x)) =
(sec^2(2x) \cdot 1) + (sec^2(2x) \cdot -cotg(2x)) =
sec^2(2x) + [sec^2(2x) \cdot -cotg(2x)]
```

3. Distribuir:
```math
sec^2(2x) \cdot [1 -cotg(2x)] =
(sec^2(2x) \cdot 1) + (sec^2(2x) \cdot -cotg(2x))
```
```math
\text{= }
sec^2(2x) -(sec^2(2x) \cdot cotg(2x)) =
sec^2(2x) -sec^2(2x) \cdot cotg(2x)
```
> Este paso no me fue claro jajaj, pero si entiendo como jala. 

4. Simplificar:
```math
(
    \frac{1}{cos^2(2x)} -\frac{1}{cos^2(2x)} \cdot \frac{cos(2x)}{sen(2x)} 
) -(
    \frac{sen(2x)}{cos{2x}} \cdot \frac{1}{sen^2(2x)}
)
```
```math
\text{= }
(
    sec^2(2x) -\frac{cos(2x) }{cos^2(2x) \cdot sen(2x)}
) -\frac{sen(2x)}{cos{2x} \cdot sen^2(2x)}
```
```math
\text{= }
sec^2(2x) -\frac{1}{cos(2x) \cdot sen(2x)} -\frac{1}{cos(2x) \cdot sen(2x)}
=
sec^2(2x) -\frac{2}{cos(2x) \cdot sen(2x)}
```
```math
\text{= }
sec^2(2x) -\frac{2}{\frac{sen(4x)}{2}}
=
sec^2(2x) -\frac{1 \cdot 2}{\frac{sen(4x)}{1} \cdot \frac{1}{2}}
= 
sec^2(2x) -\frac{1}{sen(4x) \cdot \frac{1}{2}} \cdot \frac{2}{1}
```
```math
\text{= }
sec^2(2x) -\frac{1}{sen(4x)} \cdot \frac{2}{\frac{1}{2}}
=
sec^2(2x) -cosec(4x) \cdot \frac{4}{1}
=
sec^2(2x) -4cosec(4x)
```

#### Reglas aplicadas
- **Regla la derivada de un cociente**: La derivada de un cociente tipo $f(x) : g(x)$, es; La “derivada del numerador” por el “denominador”, menos el “numerador”, por el “denominador derivado”. Esto dividido entre; el “denominador al cuadrado”.
```math
\frac{d}{dx} [\frac{f(x)}{g(x)}] = 
\frac{ 
    f'(x) \cdot g(x) -f(x) \cdot g'(x) 
}{ [g(x)]^2 }
```
- **Derivada de tangente de "x"**: $tan'(x) = sec^2(x) \cdot x'$

- **Derivada de cotangente de "x"**: $cotg'(u) = -csc^2(x) \cdot u' = -\dfrac{1}{sin^2(x)} \cdot u'$

- **Regla de derivación del múltiplo constante**: $c \cdot f(x) = c \cdot f'(x)$

- La derivada de una constante, es cero.

- **Factor común**: $f(x) \times g(x) - f(x) \times h(x) = f(x) \times ( g(x) - h(x) )$

- $sec(x) = \frac{1}{cos(x)}$

- $cotg(x) = \frac{cos(x)}{sen(x)}$

- $tag(x) = \frac{sen(x)}{cos(x)}$

- $csc(x) = \frac{1}{sen(x)}$

- $cos(a) \cdot sen(a) = \frac{sen(2a)}{2}$

- Dividir entre una fracción equivale a multiplicar por su **recíproco** (darle la vuelta):
```math
\dfrac{x}{\dfrac{y}{z}} = \dfrac{x \cdot z}{y} \quad x, y, z > 0
```

- $\frac{1}{sen(a)} = cosec(a)$

---
### Ejercicio 89
> `4:45:20`
```math
y = 2x^2 \cdot \sqrt{2-x}
```
Dos "x" al cuadrado por raíz cuadrada de dos menos "x".

```math
y' = 2x^2 \cdot (\sqrt{2-x})' + \sqrt{2-x} \cdot (2x^2)'
```
Tenemos un producto de dos funciones, por lo que se usara la regla del producto. La regla de la cadena para la derivada de la raíz de dos menos "x". La regla de la potencia, y del múltiplo constante, para dos "x" elevado a dos.

```math
\text{= }
[2x^2 \cdot \frac{1}{2 \cdot \sqrt{2-x}} \cdot -1] + [\sqrt{2-x} \cdot 4x]
=
[\frac{2x^2}{2 \cdot \sqrt{2-x}} \cdot -1] + [\frac{\sqrt{2-x}}{1} \cdot 4x]
```
```math
\text{= }
[\frac{x^2 \cdot -1}{\sqrt{2-x}}] + [\frac{\sqrt{2-x} \cdot \sqrt{2-x}}{1 \cdot \sqrt{2-x}} \cdot 4x]
=
\frac{-x^2}{\sqrt{2-x}} + \frac{(2-x) \cdot 4x}{\sqrt{2-x}}
```
```math
\text{= }
\frac{-x^2 + [(2-x) \cdot 4x]}{\sqrt{2-x}} =
\frac{8x -4x^2 -x^2}{\sqrt{2-x}} =
\frac{8x -5x^2}{\sqrt{2-x}}
```
```math
\text{= }
\frac{x \cdot (8 -5x)}{\sqrt{2-x}}
```
Resultado: "x" por ocho menos cinco "x", sobre raíz cuadrada de dos menos "x".

#### Contexto de operaciones
1. Operar:
```math
\sqrt{2-x}' = 
[(2-x)^{\frac{1}{2}}]' \cdot (2-x)'
```
```math
\text{= }
\frac{1}{2} \cdot 1 \cdot (2-x)^{ \frac{1}{2} -1} \cdot 0 -x^{1-1} =
\frac{1}{2} \cdot (2-x)^{ -\frac{1}{2} } \cdot -x^0
```
```math
\text{= }
\frac{1}{2} \cdot \frac{1}{(2-x)^{ \frac{1}{2} }} \cdot -1 =
\frac{1}{2 \cdot \sqrt{2-x}} \cdot -1
```

2. Operar:
```math
(2x^2)' = 2 \cdot 2 \cdot x^{2-1} = 4x
```

3. Simplificar:
```math
(2-x) \cdot 4x = (4x \cdot 2) + (4x \cdot -x) = 8x - 4x^2
```

4. Sacar factor común:
```math
8x -5x^2 = (8 \cdot x) -(5 \cdot (x \cdot x)) = x \cdot (8 -5x)
```

#### Reglas aplicadas
- **Regla del producto**: $x \cdot y = x \cdot y' + y \cdot x'$
- **Regla de la potencia**: 
    $y = ax^b \text{; } y' = a \cdot bx^{b-1}$
- **Regla de la cadena**:
    $y = f(g(x)) {\text{; }} y' = f'[g(x)] \cdot g'(x)$
- Recuerda el orden de prioridades de operaciones, primero están las multiplicación sobre las sumas.
- **Factor común**: $f(x) \times g(x) + f(x) \times h(x) = f(x) \times ( g(x) + h(x) )$

---

### Ejericio 90
```math
y = arccos(x^2)
```
Derivar arco coseno de "x" al cuadrado.

```math
y = \frac{ (-x^2)' }{\sqrt{1 -[ (x^2)^2 ] }} =
\frac{ -2x }{\sqrt{1 -x^4 }}
```

Listo se a terminado el ejercicio, un respirito jejej.

#### Contexto de soluciones
```math
(-x^2)' = 2 \cdot -x^{2-1} = -2x
```

```math
-[ (x^2)^2 ] = -[ x^{2+2} ] = -x^4
```

#### Reglas aplicadas
Tenemos que recordar que si arco coseno de "u", entonces la derivada sera igual, a menos derivada de "u", dividido entre raíz cuadrada de uno menos "u" al cuadrado.
- $arccos(u)' = \dfrac{-u'}{\sqrt{1 -u^2}}$
- Regla de derivación de la potencia.

---
### Ejercicio 91
```math
y = e^x \cdot (1 -x^2)
```

```math
y' = [(e^x) \cdot (1 -x^2)'] + [(e^x)' \cdot (1 -x^2)] =
[ e^x \cdot -2x ] + [e^x \cdot (1 -x^2)]
```
```math
\text{= }
e^x \cdot (1 -x^2 -2x)
```
Resultado: La derivada de "y" es euler elevado a "x", por; uno menos "x" al cuadrado, menos dos "x".

#### Contexto de soluciones
1. Derivamos:
```math
(1 -x^2)' = 0 + (2 \cdot -x^{2-1}) = -2x
```
2. Derivamos:
```math
(e^x)' = x' \cdot e^x \cdot ln(x) = 1 \cdot e^x \cdot 1 = e^x
```
3. Derivamos:
```math
x' = 1 \cdot x^{1-1} = x^{0} = 1
```
4. Sacamos factor común:
```math
[ e^x \cdot -2x ] + [e^x \cdot (1 -x^2)] =
e^x \cdot [-2x + (1 -x^2)]
```

#### Reglas aplicadas
- **Regla del producto**: $(x \cdot y)' = x \cdot y' + y \cdot x'$.
- **Derivada de la función exponencial de base "e"**: $(e^w)' = w' \cdot e^w \cdot ln(e)$.
- **Logaritmo neperiano de euler es uno**: $ln(e) = 1$
- **Factor común**: $f(x) \times g(x) + f(x) \times h(x) = f(x) \times ( g(x) + h(x) )$


---

## Ejercicio 92
```math
y = ln(\frac{e^x}{1 + e^x}) =
ln(e^x) - ln(1 + e^x) =
[ x \cdot ln(e) ] - ln(1 + e^x) =
x  -ln(1 + e^x)
```

Esto tal cual como esta, es muy bonito, porque ¿sabéis que?, hay una propiedad que nos dice que: neperiano de "a" partido  de "b", se puede escribir como neperiano de "a" menos neperiano de "b'.

```math
y' = 1 \cdot [ -\frac{1}{1 + e^x} \cdot e^x ] =
\frac{1 + e^x}{1 + e^x} \cdot [-\frac{e^x}{1 + e^x}] =
\frac{ (1 + e^x) -e^x }{ 1 + e^x } = 
\frac{1}{1 + e^x}
```

Listo esta seria la solución

#### Contexto de soluciones
```math
ln(e^x) = x \cdot ln(e) = x \cdot 1
```

```math
x' = 1 \cdot 1 \cdot x^{1-1} = x^0 = 1
```

```math
[-ln(1 + e^x)]' = 
-\frac{1}{1 + e^x} \cdot (1 + e^x)' =
-\frac{1}{1 + e^x} \cdot e^x = 
-\frac{e^x}{1 + e^x}
```

```math
(1 + e^x)' = 0 + e^x = e^x
```

#### Reglas aplicadas
- $ln(\dfrac{a}{b}) = ln(a) -ln(b)$
- $log_e(e) = ln(e) = 1$
- Un logaritmo en base euler, es lo mismo que un logaritmo neperiano.
    - $log_e(x) = ln(x)$.
- Recuerda la **propiedad de la potencia**. Esta regla dice que el exponente del argumento de un logaritmo puede "bajar" a multiplicar el logaritmo completo.
    - $log_b(M^k) = k \cdot log_b(M)$
- Recuerda la **propiedad fundamental; el logaritmo de un producto es igual a la sumo de los logaritmos de cada factor**.
    - $log(e^3) = log(e \cdot e \cdot e) = log(e) + log(e) + log(e)$

- **La derivada de neperiano de “x”, es uno sobre “x"**: 
    $ln(x) = \dfrac{1}{x}$

- **Regla de la cadena**:
    $y = f(g(x)) {\text{; }} y' = f'[g(x)] \cdot g'(x)$

- $(e^x)' = e^x$: Es la una función que hace esta cosa tan impresionante. La derivas y ni se inmuta. derivada de euler elevada a "x", es igual a euler elevada a "x".

---
## Ejercicio 93
```math
y = \sqrt{sen(x)} = (sen(x))^{\frac{1}{2}}
```

```math
y' = ((sen(x))^{\frac{1}{2}})' = 
\frac{1}{2} \cdot (sen(x))^{ \frac{1}{2} -1} \cdot (sen(x))' =
```
```math
\text{= }
\frac{1}{2} \cdot \frac{(sen(x))^{ -\frac{1}{2} }}{1} \cdot cos(x) =
\frac{1}{2 \cdot (sen(x))^{\frac{1}{2}}} \cdot cos(x)
```
```math
\text{= }
\frac{cos(x)}{2 \cdot (sen(x))^{\frac{1}{2}}}
```
**Listo este es el resultado. Coseno de "x" sobre dos, por raíz cuadrada de "x".**



#### Reglas aplicadas
- La regla de la cadena.
- La regla de la potencia.
- Recuerda que raíz cuadrada de "x", es lo mismo que "x" elevado a un medio.
- La derivada de seno de “x” es coseno de “x”: $sin(x)' = cos(x)$
    $\dfrac{x^{-y}}{1} = \dfrac{1}{x^y}$
- 
```math
\sqrt{x} \cdot x = 
x^{\frac{1}{2}} \cdot x^{1} = 
x^{\frac{1}{2} + \frac{2}{2}} =
x^{\frac{3}{2}}
```

---
## Ejercicio 94
```math
y = arccos(ln(x))
```

Vamos a recordar que si nosotros tenemos el arco-coseno de una función "u" la derivada sera menos la derivada de "u" dividido entre raíz cuadrada de uno menos "u" al cuadrado.

```math
y' = \frac{ -\frac{1}{x}  }{ \sqrt{1 -ln(x)^2}} =
\frac{-1}{ {x} \cdot \sqrt{1 -ln(x)^2}}
```
**Resultado: menos uno sobre "x" por la raíz cuadrada de uno menos neperiano de "x", al cuadrado**

#### Contexto de soluciones
```math
\frac{ -\frac{1}{x}  }{ \sqrt{1 -ln(x)^2}} = 
1 \cdot \frac{ -\frac{1}{x}  }{ \sqrt{1 -ln(x)^2}} =
\frac{x}{x} \cdot \frac{ -\frac{1}{x}  }{ \sqrt{1 -ln(x)^2}}
```
```math
\text{= }
\frac{ \frac{x}{1} \cdot -\frac{1}{x}  }{ {x} \cdot \sqrt{1 -ln(x)^2}} =
\frac{-1}{ {x} \cdot \sqrt{1 -ln(x)^2}}
```

#### Reglas aplicadas
- **Derivada de arco-coseno de "u"**: 
    $arccos(u)' = \dfrac{-u'}{\sqrt{1 -u^2}}$
- **La derivada de neperiano de “x”, es uno sobre “x"**: 
    $ln(x) = \dfrac{1}{x}$

---
## Ejercicio 95
```math
y = [sen(x)]^x; 
ln(y) = ln([sen(x)]^x) = 
x \cdot ln(sen(x)) =
```

```math
[ln(y)]' = [x \cdot ln(sen(x))]';
\frac{1}{y} \cdot y' = 
x \cdot [ln(sen(x))]' + ln(sen(x)) \cdot x'
```
Utilizamos la regla del producto, y la regla de la cadena. 
```math
\frac{1}{y} \cdot y' =
x \cdot cotg(x) + ln(sen(x)) \cdot 1
```
```math
\frac{y}{1} \cdot \frac{1}{y} \cdot y' = 
[ x \cdot cotg(x) + ln(sen(x)) ] \cdot \frac{y}{1}
```
```math
y' = 
[ x \cdot cotg(x) + ln(sen(x)) ] \cdot y
```
Ahora despejamos $y'$ utilizando la propiedad de la igualdad.

```math
\text{= }
( x \cdot cotg(x) + ln(sen(x)) ) \cdot [sen(x)]^2
```
Recuerda lo que vale y.

Resultado: La derivada de "y" es x por cotangente de "x" mas logaritmo neperiano de "x", por seno de "x", al cuadrado.

#### Contexto de soluciones
```math
x' = x^{1-1} = 1; y' = 1
```

```math
ln(sen(x))' = 
\frac{1}{sen(x)} \cdot sen(x)' =
\frac{1}{sen(x)} \cdot cos(x)  =
\frac{cos(x)}{sen(x)}  =
cotg(x)
```

#### Reglas aplicadas
- **Regla del producto**: $x \cdot y = x \cdot y' + y \cdot x'$
- **Regla de la cadena**:
    $y = f(g(x)) {\text{; }} y' = f'[g(x)] \cdot g'(x)$
- **Regla de la potencia**:
    $y = ax^b \text{; } y' = a \cdot bx^{b-1}$
- $sen(x)' = cos(x)$
- **Propiedad de la igualdad**: Todo lo que haga de un lado lo hago en el otro, y sera equivalente.
- **La derivada de neperiano de “x”, es uno sobre “x"**: 
    $ln(x) = \dfrac{1}{x}$
- Recuerda la **propiedad de la potencia**. Esta regla dice que el exponente del argumento de un logaritmo puede "bajar" a multiplicar el logaritmo completo.
    - $log_b(M^k) = k \cdot log_b(M)$
- $\dfrac{cos(x)}{sen(x)} = cotg(x)$

---

## Ejercicio 96
```math
y = a^{x^2}
```

¿Como carambas derivamos esto?. Pues mira "y" prima es igual a "a" elevado a "x" elevada al cuadrado, por logaritmo neperiano de "a", por la derivada de "x" al cuadrado, que es; dos "x". Es decir; utilizamos la regla de derivación de una función base a. 
```math
y' = a^{x^2} \cdot ln(a) \cdot (x^2)' = 
a^{x^2} \cdot ln(a) \cdot 2x
```

Listo este es el resultado.

#### Reglas aplicadas
- **Regla de derivación de función exponencial base $a$**:
    $(a^u)' = a^u \cdot ln(a) \cdot u'$
- **Regla de la potencia**:
    $y = ax^b \text{; } y' = a \cdot bx^{b-1}$

---
## Ejercicio 97
```math
y = \frac{sen(x)}{2 \cdot cos^2(x)}
```
```math
y' = \frac{
    sen(x)' \cdot [2 \cdot cos^2(x)] -sen(x) \cdot [2 \cdot cos^2(x)]'}{
        [2 \cdot cos^2(x)]^2 }
```
```math
\text{= }
\frac{
    cos(x) \cdot [2 \cdot cos^2(x)] 
    -sen(x) \cdot 2 \cdot [2 \cdot cos(x) \cdot -sen(x)]}{
        4 \cdot cos^4(x) }
```
```math
\text{= }
\frac{
    cos(x) \cdot 2  \cdot ( cos^2(x) + 2 \cdot sen^2(x) ) }{
        2 \cdot 2 \cdot cos^3(x) \cdot cos(x)} =
\frac{
    cos^2(x) + 2 \cdot sen^2(x) }{
        2 \cdot cos^3(x)}
```
Simplificamos. Recordamos $sen^2(x) + cos^2(x) = 1$

```math
\text{= }
\frac{
    1 -sen^2(x) + 2 \cdot sen^2(x) }{
    2 \cdot cos^3(x)} = 
\frac{
    1 + sen^2(x) }{
    2 \cdot cos^3(x)}     
```
Resultado: La derivada de "y" es uno mas seno cuadrado de "x", sobre dos coseno cubo de "x".

#### Contexto de soluciones
- Contexto 1
```math
[cos^2(x)]' = 2 \cdot cos(x)^{2-1} \cdot [cos(x)]' = 
2 \cdot cos(x) \cdot -sen(x)
```

- Contexto 2
```math
[2 \cdot cos^2(x)]' = 2 \cdot [cos^2(x)]' =
2 \cdot [2 \cdot cos(x) \cdot -sen(x)]
```

- Contexto 3
```math
cos(x) \cdot [2 \cdot cos^2(x)] -sen(x) \cdot 2 \cdot [2 \cdot cos(x) \cdot -sen(x)]
```
```math
\text{= }
[2 \cdot cos(x) \cdot cos^2(x)] + [-sen(x) \cdot -sen(x) \cdot 2 \cdot 2 \cdot cos(x)]
```
```math
\text{= }
[2 \cdot cos^3(x)] + [sen^2(x) \cdot 4 \cdot cos(x)] =
[2 \cdot cos^3(x)] + [4 \cdot sen^2(x) \cdot cos(x)]
```

4. Contexto
```math
[2 \cdot cos^2(x) \cdot cos(x)] + [2 \cdot 2 \cdot sen^2(x) \cdot cos(x)] =
```
```math
\text{= }
cos(x) \cdot 2 \cdot ( cos^2(x) + 2 \cdot sen^2(x) )
```
Sacamos factor común al coseno y al dos.

#### Reglas aplicadas
- **Regla la derivada de un cociente**: La derivada de un cociente tipo $f(x) : g(x)$, es; La “derivada del numerador” por el “denominador”, menos el “numerador”, por el “denominador derivado”. Esto dividido entre; el “denominador al cuadrado”.
```math
\frac{d}{dx} [\frac{f(x)}{g(x)}] = 
\frac{ 
    f'(x) \cdot g(x) -f(x) \cdot g'(x) 
}{ [g(x)]^2 }
```

- **Regla del producto**: $x \cdot y = x \cdot y' + y \cdot x'$

- **La derivada de una constante es cero.**

- **La regla del múltiplo constante**.

- **Como derivar seno**: 
    $(sen{x})' = cos{x}$

- **Regla de la cadena**:
    $y = f(g(x)) {\text{; }} y' = f'[g(x)] \cdot g'(x)$

- **La derivada del coseno es igual a menos seno**: $[cos(x)]' = -sen(x)$ 

- $sen^2(x) + cos^2(x) = 1$

- $cos^2(x) = 1 - sen^2(x)$

---

## Ejercicio 98
```math
y = ln^3(x)
```

Derivar logaritmo neperiano cubo de "x". ¡Que interesante!.

```math
y' = 3 \cdot ln^{3-1}(x) \cdot (x)' \cdot \cdot (ln(x))'
= 3 \cdot ln^{2}(x) \cdot (1 \cdot x^{1-1}) \cdot \frac{1}{x}
```
```math
\text{= }
3 \cdot ln^{2}(x) \cdot \frac{1}{x} =
ln^{2}(x) \cdot \frac{3}{x}
```
Con regla de la potencia, regla de la cadena, y derivación de neperiano.

¡Ejercicio completado!, resultado: derivada de "y" es logaritmo neperiano al cuadrado de "x" por tres sobre "x".

### Reglas aplicadas
- **Regla de la cadena**:
    $y = f(g(x)) {\text{; }} y' = f'[g(x)] \cdot g'(x)$
- **Regla de la potencia**: 
    $y = ax^b \text{; } y' = a \cdot bx^{b-1}$
- **Como derivar logaritmo neperiano**: $ln'(x) = \frac{1}{x}$

---

## Ejercicio 99
```math
y = sen{\sqrt{1 -2^x}}
```
```math
y' =
cos{ \sqrt{1 -2^x} } \cdot [ (1 -2^x)^{\frac{1}{2}} ]' =
```
```math
\text{= }
cos{ \sqrt{1 -2^x} } \cdot [
    \frac{-2^{x} \cdot ln(2)}{2 \cdot \sqrt{1 -2^x}} ] =
\frac{cos{ \sqrt{1 -2^x} } \cdot -2^{x} \cdot ln(2)}{2 \cdot \sqrt{1 -2^x}}
```
```math
\text{= }
\frac{ln(2)}{2} \cdot \frac{cos{ \sqrt{1 -2^x} } \cdot -2^{x} }{\sqrt{1 -2^x}}
```
Sacamos las constantes.

Resultado: La derivada de "y" es neperiano de dos sobre dos, por fracción; coseno de raíz de uno menos dos elevado a "x", por menos dos "x", sobre raíz de uno menos dos "x" elevado a "x".

**LISTO. ¡Terminado!**

### Contexto de soluciones
Usando la regla del exponente:
```math
(1 -2^x)' = 0 -(2^{x} \cdot ln(2) \cdot 1) =
-2^{x} \cdot ln(2)
```

Usando la regla de la cadena:
```math
([1 -2^x)^{\frac{1}{2}})' = 
\frac{1}{2} \cdot (1 -2^x)^{\frac{1}{2} -1} \cdot (1 -2^x)' 
```
```math
\text{= }
\frac{1}{2} \cdot (1 -2^x)^{-\frac{1}{2}} \cdot (-2^{x} \cdot ln(2))
```
```math
\text{= }
\frac{1}{2} \cdot \frac{-2^{x} \cdot ln(2)}{\sqrt{1 -2^x}} =
\frac{-2^{x} \cdot ln(2)}{2 \cdot \sqrt{1 -2^x}} 
```

Simplificando:
```math
(1 -2^x)^{-\frac{1}{2}} \cdot (-2^{x} \cdot ln(2)) =
\frac{1}{(1 -2^x)^{\frac{1}{2}}} \cdot (-2^{x} \cdot ln(2)) 
```
```math
\text{= }
\frac{
    -2^{x} \cdot ln(2)}{
    \sqrt{1 -2^x}
} 
```

Usamos la regla de la cadena: Derivada de seno, pos coseno. Raíz de "x", es lo mismo que "x" elevado a un medio, por lo que podemos usar la regla de la potencia.

### Reglas aplicadas
- **Regla de la potencia**: 
    $y = ax^b \text{; } y' = a \cdot bx^{b-1}$
- **Como derivar seno**: 
    $(sen{x})' = cos{x}$
- **Regla de la cadena**:
    $y = f(g(x)) {\text{; }} y' = f'[g(x)] \cdot g'(x)$
- **Regla de derivación de la función exponencial (cuando el exponente no es constante)**:
    $(a^x)' = a^x \cdot ln(a)$
- **Recuerda que raíz cuadrada de "x", es lo mismo que "x" elevado a un medio**
- **Regla del exponente negativo**: $\dfrac{x^{-y}}{1} = \dfrac{1}{x^{y}}$. Eso si, preferiblemente se usa bajo: `x != 0; y != 0`