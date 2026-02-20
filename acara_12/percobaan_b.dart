Future<void> main() async {
  print("Ready. sing");

  await line1();
  await line2();
  await line3();
  await line4();
}

Future<void> line1() async {
  await Future.delayed(Duration(seconds: 5));
  print("pernahkah kau merasa");
}

Future<void> line2() async {
  await Future.delayed(Duration(seconds: 3));
  print("pernahkah kau merasa ........");
}

Future<void> line3() async {
  await Future.delayed(Duration(seconds: 2));
  print("pernahkah kau merasa");
}
Future<void> line4() async {
  await Future.delayed(Duration(seconds: 1));
  print("hatimu hampa pernahkah kau merasa hati mu kosong .......");
}