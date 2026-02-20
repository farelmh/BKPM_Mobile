class Lingkaran {
  double _jariJari;

  Lingkaran(this._jariJari);

  double get luas => 3.14 * _jariJari * _jariJari;

  set jariJari(double value) {
    if (value < 0) {
      _jariJari = value * -1;
    } else {
      _jariJari = value;
    }
  }
}

void main() {
  var lingkaran = Lingkaran(7);
  print(lingkaran.luas);
}