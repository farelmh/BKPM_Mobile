Future<String> task1() async {
  await Future.delayed(Duration(seconds: 2));
  return "Task 1 completed";
}

Future<String> task2() async {
  await Future.delayed(Duration(seconds: 2));
  return "Task 2 completed";
}

void main() async {
  var start = DateTime.now();

  var results = await Future.wait([task1(), task2()]);

  var end = DateTime.now();
  var differencce = end.difference(start);

  print("Results: $results");
  print("Total time: ${differencce.inSeconds} seconds");
}