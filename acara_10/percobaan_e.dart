class Employee {
  int id;
  String name;
  String department;

  Employee(this.id, this.name, this.department);

  void display() {
    print("ID: $id, Name: $name, Department: $department");
  }
}

void main() {
  var emp = Employee(1, "Budi", "IT");
  emp.display();
}