Future<void> fetchUserOrder() {
  return Future.delayed(Duration(seconds: 2), ()=> print("Selamat datang peserta Bootcamp FLutter"));
}

void main() {
  fetchUserOrder();
  print('Ambil Datanya');
}