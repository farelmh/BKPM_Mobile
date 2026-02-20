void main() async{
  print("Life");
  await Future.delayed(Duration(seconds: 2), () => print("is"));
  print("Never flat");
}