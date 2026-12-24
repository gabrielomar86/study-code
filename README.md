# study-code

Ejercicios de mi época universitaria (2010-2012): métodos numéricos en MATLAB con ventanas gráficas y un mapa interactivo de Ecuador en JavaScript.

Las ventanas originales se hicieron en MATLAB con GUIDE. Aquí también se pueden abrir con **GNU Octave**, que es gratuito.

## Demostración

Grabado en GNU Octave 9.4. Haz clic en una imagen para ver el video.

| Regla del trapecio | Bisección |
|---|---|
| [![Área bajo x² con la regla del trapecio](docs/trapecios.gif)](docs/trapecios.mp4) | [![Raíz de una función por bisección](docs/biseccion.gif)](docs/biseccion.mp4) |
| **Newton** | **Newton-Raphson** |
| [![Tabla de iteraciones de Newton](docs/newton.gif)](docs/newton.mp4) | [![Raíz y derivada con Newton-Raphson](docs/raphson.gif)](docs/raphson.mp4) |

| Menú principal | Derivada | Lagrange |
|---|---|---|
| ![Menú principal](docs/principal.png) | ![Derivada de sin(x)](docs/derivada.png) | ![Ventana de Lagrange](docs/lagrange.png) |

## Carpetas

| Carpeta | Contenido |
|---|---|
| `integral/` | Regla del trapecio y bisección, con un menú (`Principal.m`). |
| `matematicas/biseccion/` | Raíces por el método de bisección. |
| `matematicas/integral/` | Variante de `integral/`, cuya ventana calcula derivadas. |
| `matematicas/newton/` | Raíces por el método de Newton, con tabla de iteraciones. |
| `metodos-numericos/` | Newton-Raphson, Lagrange y capturas de otros métodos. |
| `javascript/mapas/` | Mapa de Ecuador por provincias. Abre `Mapa.htm` en un navegador. |
| `octave/` | Lo necesario para usar las ventanas en GNU Octave. |
| `docs/` | Videos y capturas de este README. |

## Cómo ejecutarlo en GNU Octave

Necesitas Octave con el paquete `symbolic` (usa Python y SymPy) para las ventanas que calculan derivadas. En Debian o Ubuntu:

```bash
sudo apt install octave octave-symbolic
```

Desde Octave, en la raíz del repositorio:

```matlab
addpath('octave')
abrir('trapecios')   % o: principal, biseccion, newton, raphson, derivada, lagrange
```

También puedes usar los cálculos sin ventana:

```matlab
addpath('integral')
FuncionTrapecio('x^2', 0, 3, 6)   % 9.1250 (el valor exacto es 9)
```

## Código principal

El centro de la regla del trapecio, en `integral/FuncionTrapecio.m` (resumido):

```matlab
f = inline(f);
h = (b-a) / n;
aprox = f(a) + f(b);
for i = 1 : n-1
    x = a + i * h;
    aprox = aprox + 2 * f(x);
end
aprox = (h/2) * aprox;
```

## Cambios respecto al original

El código original está en la etiqueta [`original`](../../tree/original). Lo único que se cambió en él fue quitar de los `.fig` nombres de personas y rutas personales. Después:

- Las carpetas pasaron a kebab-case y los archivos se cargan con rutas relativas al código.
- Los `.m` están en UTF-8.
- Dos resultados se convierten a texto con `num2str`, como exige Octave.
- Se agregó `octave/`: un lanzador, las ventanas convertidas y un complemento para derivar funciones escritas como texto.

## Limitaciones

- La ventana de Lagrange acepta un solo punto, igual que en el original.
- Los cambios se probaron en Octave, no en MATLAB. Las versiones recientes de MATLAB pueden necesitar ajustes.
- Al mapa le faltan algunas imágenes decorativas.
