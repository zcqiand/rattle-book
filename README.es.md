# Rattle de principiante a práctica de proyecto - Listados de código

[English](README.md) | [日本語](README.ja.md) | [简体中文](README.zh-CN.md) | [繁體中文](README.zh-TW.md) | [Deutsch](README.de.md) | Español

## Sobre este libro

Rattle es un lenguaje de programación de sistemas orientado a la verificación, publicado como código abierto por Anthropic el 2026-12-17: estilo Rust, con tipos dependientes, en el que un programa debe entregar demostraciones matemáticas junto con el código para pasar la compilación; el código sin demostraciones ni siquiera compila. Traslada la verificación formal de la «muestra a posteriori» a la «totalidad en tiempo de compilación», pero también trae barreras: cómo escribir demostraciones, cómo leer fallos de verificación y si merece la pena invertir en esta cadena de herramientas son temas que, fuera de la documentación oficial, casi nadie ha explicado de forma sistemática.

Este libro está dirigido a ingenieros y estudiantes con base en Rust o lenguajes de sistemas similares que quieran experimentar con la verificación formal sobre una cadena de herramientas real: parte de recibir el primer recibo de verificación, pasa por la redacción de contratos y el diagnóstico de fallos, y llega a reproducir los ejemplos oficiales de verificación, todo ello sobre la cadena de herramientas real de Bazel.

Al terminar el libro no solo se lleva la sintaxis: el volumen 5 responde a «qué es exactamente lo que has demostrado» con los 3 errores de analizador (parser) publicados al día siguiente del lanzamiento, y entrega una lista de decisión de tres niveles sobre permanecer o abandonar y una tabla de activos de pensamiento de verificación trasladable a sistemas vecinos como Lean y SPARK; aunque deje de usar Rattle en el futuro, este marco seguirá siendo útil.

## Características del libro

- **Posición del repositorio complementario**: Todos los listados de código del libro se recogen por capítulos en el repositorio complementario zcqiand/rattle-book y se corresponden uno a uno con los bloques de título «Listado N-M» del texto, para consulta cotejada.
- **Entregables por capítulo**: Cada capítulo está vinculado a entregables ejecutables: tarjetas de comandos, tablas comparativas, listas de comprobación de diagnóstico y marcos de retrospectiva. Lo que se lleva al terminar son archivos reutilizables, no un «más o menos lo entiendo».
- **Disciplina de medición**: Las afirmaciones oficiales y las mediciones del autor se presentan por separado; todo comando o cifra que el autor no haya ejecutado en su máquina se marca honestamente como «no reproducido en esta máquina» allí donde aparece, sin hacerlo pasar por medición.
- **Tres casos de reproducción**: El volumen 4 reproduce los tres ejemplos oficiales de rattle con el enfoque «contrato primero»: zlib (capítulo de esqueleto), ray_tracer y exprc (de esqueleto a verificación superada de principio a fin + reverificación con errores inyectados deliberadamente); además, un capítulo de desglose de cobertura de contratos de bob v1.1.1.
- **Postura honesta sobre la divulgación de un proyecto huérfano**: rattle es una research preview; el upstream no se mantiene, no acepta contribuciones y tiene cero releases. El libro divulga esta situación con honestidad y la cambia por la claridad del lector: «quizá el registro único de un lenguaje ya discontinuado».
- **Atribución en tres capas de errores reales**: Tomando como material los 3 errores de analizador de la issue #53 publicada por la comunidad al día siguiente del lanzamiento, se revisa cada caso con el marco de tres capas «especificación / demostración / modelo».

## Repositorios de ejemplo

El repositorio complementario del libro es el repositorio de extractos de código zcqiand/rattle-book; el código de reproducción se organiza por capítulos en subdirectorios del repositorio complementario, y los repositorios oficiales originales se enlazan en la tabla siguiente, reproducidos sin modificación alguna.

| Repositorio | Descripción |
| :--------- | :------------- |
| zcqiand/rattle-book | Repositorio complementario del libro: listados de código por capítulo en directorios separados, con código de reproducción y erratas |
| anthropics/rattle | Repositorio oficial de rattle (research preview): compilador, antt, x86-model y los tres ejemplos zlib/ray_tracer/exprc |
| Bndrwe/bob | Repositorio oficial de bob: el objeto de análisis de este libro es la etiqueta v1.1.1 (licencia MIT) |

## Sobre los listados de código

Todos los listados de código del libro están recogidos en este directorio y corresponden a los bloques de título «Listado N-M» del manuscrito.

### Entorno de ejecución

```bash
El código y los comandos del libro se midieron con las siguientes versiones congeladas (los lectores de Windows/macOS, véanse las notas honestas más abajo):

| Componente | Versión |
|------|------|
| rattle | commit-3237c14 (lanzamiento inicial 2026-12-17, único commit del repositorio) |
| bob | 1.1.1 |
| bazel | 9.3.1 (pin oficial de .bazelversion de rattle) |
| rules_rust | 0.74.0 |
| rust_toolchain | nightly-2026-08-15 |

- Alcance del entorno: medido en un host Linux x86-64 (conjunto de instrucciones AVX2 obligatorio). El umbral oficial de arranque es 12 núcleos / 32 GiB de RAM (16 GiB para la ejecución de la verificación); el autor completó la colocación del código fuente y la comprobación del entorno en un host en la nube de 2 núcleos y 1,9 GiB. El arranque completo y las ejecuciones de verificación no se reprodujeron en la máquina del autor; todos los lugares del texto que lo mencionan están señalados.
- Lectores de Windows: entren en un entorno Linux mediante WSL y sigan el mismo camino (criterio de la documentación oficial; no medido por el autor); macOS no medido.
- El libro no usa Docker/contenedores en ningún momento; el compilador de rattle no tiene distribución precompilada y la única vía de obtención es el arranque desde el código fuente (criterio del README oficial). La compilación con Bazel requiere red; los entornos sin conexión deben precolocar un directorio de dependencias (distdir).
```

### Estructura de directorios

```
src/
├── 代码清单2-* … 代码清单24-*   # Capítulos 2-24, 99 archivos de listado en total (denominación «代码清单N-M_ 描述.扩展名»)
└── extracted_code_manifest.json   # Índice de todos los listados (title/lang/chapter_file/line/extracted_file/source)
```

## Recursos adicionales

- Repositorio de código del libro: https://github.com/zcqiand/rattle-book
- Erratas y comentarios de problemas: https://github.com/zcqiand/rattle-book/issues
- Correo electrónico: 1282301776@qq.com
