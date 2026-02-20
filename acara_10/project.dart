import 'dart:io';
import 'dart:math';

class BangunDatar {
  double luas() => 0;
  double keliling() => 0;
}

class Persegi extends BangunDatar{
  double _sisi;

  Persegi(this._sisi);

  double luas() => _sisi * _sisi;
  double keliling() => 4 * _sisi;
}

class Segitiga extends BangunDatar {
  double _alas;
  double _tinggi;

  Segitiga(this._alas, this._tinggi);

  double luas() => 0.5 * _alas * _tinggi;

  double keliling() {
    double sisiMiring = ((_alas * _alas) + (_tinggi * _tinggi));
    sisiMiring = sqrt(sisiMiring);

    return _alas + _tinggi + sisiMiring;
  }
}

class Lingkaran extends BangunDatar {
  double _jariJari;

  Lingkaran(this._jariJari);

  double luas() => 3.14 * _jariJari * _jariJari;
  double keliling() => 2 * 3.14 * _jariJari;
}

void main() {
  print("\n1. Persegi\n2. Segitiga\n3. Lingkaran");
  stdout.write("Pilih bangun datar (1 - 3): ");
  var pilih = stdin.readLineSync();

  switch (pilih) {
    case "1":
      stdout.write("\nMasukkan sisi: ");
      double sisi = double.parse(stdin.readLineSync()!);
      Persegi persegi = Persegi(sisi);
      print("Luas: ${persegi.luas()}");
      print("Keliling: ${persegi.keliling()}");
      break;

     case "2":
      stdout.write("\nMasukkan alas: ");
      double alas = double.parse(stdin.readLineSync()!);
      stdout.write("Masukkan tinggi: ");
      double tinggi = double.parse(stdin.readLineSync()!);
      Segitiga segitiga = Segitiga(alas, tinggi);
      print("Luas: ${segitiga.luas()}");
      print("Keliling: ${segitiga.keliling()}");
      break;

    case "3": 
      stdout.write("\nMasukkan Jari - Jari: ");
      double jariJari = double.parse(stdin.readLineSync()!);
      Lingkaran lingkaran = Lingkaran(jariJari);
      print("Luas: ${lingkaran.luas()}");
      print("Keliling: ${lingkaran.keliling()}");
      break;

    default:
      print("Pilihan tidak valid");
      return;
    }
}