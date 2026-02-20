class BangunDatar {
  double luas() => 0;
  double keliling()=> 0;
}

class Persegi extends BangunDatar {
  double sisi;

  Persegi(this.sisi);

  @override
  double luas() => sisi * sisi;

  @override
  double keliling() => 4 * sisi;
}

void main() {
  BangunDatar bangun = Persegi(5);
  print("Luas: ${bangun.luas()}");
  print("Keliling: ${bangun.keliling()}");
}