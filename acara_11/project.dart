Future<List<String>> fetchMahasiswa (bool isSuccess) async {
  Future.delayed(Duration(seconds: 3));

  if (isSuccess) {
    return['Farel', 'Manalif', 'Habibie'];
  } else {
    return throw 'Gagal mengambil data';
  }
}

Future<void> main() async {
  print('Ambil data mahasiswa...');
  try {
    var mahasiswa = await fetchMahasiswa(true);
    for (var mhs in mahasiswa) {
      print('$mhs');
    }
  } catch (err) {
    print('Error: $err');
  }
  
}