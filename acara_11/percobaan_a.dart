import 'dart:async';

void main() {
  print("Saya dijalankan pertama");
  var timer = Timer(Duration(seconds: 3), () => print('saya dijalankan terakhir'));
  print("Saya dijalankan kedua");
}
