let contador: i32 = 0;
let total: f64 = 0.0;

print("Iniciando proceso");

while contador < 5 {
    total = total + contador * 2;
    contador = contador + 1;
}

if total >= 10 {
    print("Resultado aceptable");
} else {
    print("Resultado bajo");
}
