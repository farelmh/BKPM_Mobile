Future<String> fetchUsername() async{
   Future.delayed(Duration(seconds: 2));
  return "John Doe";
}

Future<int> fetchUserAge() async {
   Future.delayed(Duration(seconds: 1));
  return 25;
}

void main() async {
  var username = await fetchUsername();
  var age = await fetchUserAge();
  print("User: $username, Age: $age");
}