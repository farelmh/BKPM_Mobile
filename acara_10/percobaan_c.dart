class Titan {
  int _powerPoint = 0;

  int get powerPoint => _powerPoint < 5 ? 5 : _powerPoint;
  set powerPoint (int value) => _powerPoint = value;
}

class ArmorTitan extends Titan {
  String terjang() => "dush.. dush..";
}

void main() {
  var armor = ArmorTitan();
  armor.powerPoint = 3;
  print("power point: ${armor.powerPoint}");
  print(armor.terjang());
}