# Lenguaje L - Subconjunto de Rust

Este proyecto implementa un analizador léxico (lexer) para el lenguaje L, un subconjunto del lenguaje Rust, utilizando el metacompilador FLEX.

## Requisitos

- Sistema operativo Windows o Linux
- FLEX: https://gnuwin32.sourceforge.net/packages/flex.htm
- GCC: (MinGW en Windows) https://sourceforge.net/projects/mingw/

## Instalación

1. Clonar el repositorio:
   ```bash
   git clone https://github.com/usuario/lenguaje-l-rust

2. Ejecutar programa 

- El archivo lexer.l contiene las reglas léxicas del lenguaje L.
  Para generar el archivo fuente en C a partir de FLEX, se debe ejecutar el siguiente comando desde la carpeta del proyecto:
   ```bash
   flex lexer.l

- Una vez generado el archivo lex.yy.c, se debe compilar utilizando el compilador GCC:
   ```bash
   gcc lex.yy.c -o lexer

- Finalmente va a ejecutar el ejemplo basado en Rust con el comando:
   ```bash
   .\lexer ejemplo.rs   

