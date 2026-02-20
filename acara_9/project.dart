import 'dart:io';

tambah(a, b) {
  return a + b;
}

kurang(a, b) {
  return a - b;
}

kali(a, b) {
  return a * b;
}

bagi(a, b) {
  if (a == 0 || b == 0) {
    return "Tidak bisa melakukan pembagian dengan nol";
  }
  return a / b;
}

void main() {
  stdout.write("Masukkan bilangan pertama: ");
  var bil1 = double.parse(stdin.readLineSync()!);

  stdout.write("Masukkan bilangan kedua: ");
  var bil2 = double.parse(stdin.readLineSync()!);

  stdout.write("Masukkan operator (+, -, *, /): ");
  var operator = stdin.readLineSync();

  switch (operator) {
    case "+":
      print(tambah(bil1, bil2));
      break;
    case "-":
       print(kurang(bil1, bil2));
       break;
    case "*":
       print(kali(bil1, bil2));
       break;
    case "/":
       print(bagi(bil1, bil2));
       break;
    default:
      print("Operator tidak valid");
  }
}