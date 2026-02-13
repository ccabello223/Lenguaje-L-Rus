%{
#include <stdio.h>
#include <stdlib.h>
%}

%option noyywrap
%option yylineno

/* ===== DEFINICIONES ===== */
DIGITO      [0-9]
LETRA       [a-zA-Z_]
ID          {LETRA}({LETRA}|{DIGITO})*
ENTERO      {DIGITO}+
FLOTANTE    {DIGITO}+"."{DIGITO}+
ESPACIO     [ \t\r]+

/* ===== PALABRAS RESERVADAS (RUST) ===== */
LET         "let"
MUT         "mut"
IF          "if"
ELSE        "else"
WHILE       "while"
FN          "fn"
PRINTLN     "println!"

/* ===== TIPOS ===== */
I32         "i32"
F32         "f32"
BOOL        "bool"

/* ===== OPERADORES ===== */
IGUAL       "="
SUMA        "+"
RESTA       "-"
MULT        "*"
DIV         "/"
MENOR       "<"
MAYOR       ">"
MENORIG     "<="
MAYORIG     ">="
IGUALIG     "=="
DISTINTO    "!="

/* ===== SÍMBOLOS ===== */
PARENT_A    "("
PARENT_C    ")"
LLAVE_A     "{"
LLAVE_C     "}"
PUNTOCOMA  ";"
DOSPT      ":"
COMA       ","

%%

{LET}       { printf("TOKEN LET (%s)\n", yytext); }
{MUT}       { printf("TOKEN MUT (%s)\n", yytext); }
{IF}        { printf("TOKEN IF (%s)\n", yytext); }
{ELSE}      { printf("TOKEN ELSE (%s)\n", yytext); }
{WHILE}     { printf("TOKEN WHILE (%s)\n", yytext); }
{FN}        { printf("TOKEN FN (%s)\n", yytext); }
{PRINTLN}   { printf("TOKEN PRINTLN (%s)\n", yytext); }

{I32}       { printf("TIPO I32 (%s)\n", yytext); }
{F32}       { printf("TIPO F32 (%s)\n", yytext); }
{BOOL}      { printf("TIPO BOOL (%s)\n", yytext); }

{FLOTANTE}  { printf("CONST FLOTANTE (%s)\n", yytext); }
{ENTERO}    { printf("CONST ENTERO (%s)\n", yytext); }

{IGUALIG}   { printf("OP ==\n"); }
{DISTINTO}  { printf("OP !=\n"); }
{MENORIG}   { printf("OP <=\n"); }
{MAYORIG}   { printf("OP >=\n"); }
{IGUAL}     { printf("OP =\n"); }
{SUMA}      { printf("OP +\n"); }
{RESTA}     { printf("OP -\n"); }
{MULT}      { printf("OP *\n"); }
{DIV}       { printf("OP /\n"); }
{MENOR}     { printf("OP <\n"); }
{MAYOR}     { printf("OP >\n"); }

{PARENT_A}  { printf("(\n"); }
{PARENT_C}  { printf(")\n"); }
{LLAVE_A}   { printf("{\n"); }
{LLAVE_C}   { printf("}\n"); }
{PUNTOCOMA} { printf(";\n"); }
{DOSPT}     { printf(":\n"); }
{COMA}      { printf(",\n"); }

{ID}        { printf("IDENTIFICADOR (%s)\n", yytext); }

{ESPACIO}   { /* ignorar */ }
\n          { /* salto de línea */ }

. {
    printf("ERROR LEXICO: simbolo invalido '%s' en linea %d\n", yytext, yylineno);
    exit(1);
}

%%

int main(int argc, char *argv[]) {
    if (argc < 2) {
        printf("Uso: lexer archivo.rs\n");
        return 1;
    }

    FILE *archivo = fopen(argv[1], "r");
    if (!archivo) {
        printf("No se pudo abrir el archivo\n");
        return 1;
    }

    yyin = archivo;
    yylex();
    fclose(archivo);

    return 0;
}
