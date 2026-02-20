import 'dart:async';

Future<int> unduhFile(String nama, int durasiDetik) async {
  print('--- Mulai mengunduh $nama ($durasiDetik detik) ---');
  
  for (int i = 1; i <= 3; i++) {
    await Future.delayed(Duration(seconds: (durasiDetik / 3).round()));
    print('Progress $nama: ${(i * 33.3).toStringAsFixed(0)}%');
  }
  
  print('==> $nama SELESAI.');
  return durasiDetik;
}

void main() async {
  print("=== SIMULASI PENGUNDUHAN FILE ===\n");

  final files = {
    'Video.mp4': 3,
    'Laporan.pdf': 1,
    'File.zip': 5,
  };

  print(">>> MEMULAI PENGUNDUHAN SERIAL...");
  var stopwatchSerial = Stopwatch()..start();
  
  for (var entry in files.entries) {
    await unduhFile(entry.key, entry.value);
  }
  
  stopwatchSerial.stop();
  int waktuSerial = stopwatchSerial.elapsed.inSeconds;

  print("\n" + "="*30);

  print(">>> MEMULAI PENGUNDUHAN PARALEL (Future.wait)...");
  var stopwatchParalel = Stopwatch()..start();

  List<Future<int>> daftarUnduhan = files.entries
      .map((e) => unduhFile(e.key, e.value))
      .toList();

  await Future.wait(daftarUnduhan);

  stopwatchParalel.stop();
  int waktuParalel = stopwatchParalel.elapsed.inSeconds;

  print("\n" + "="*30);
  print("HASIL AKHIR:");
  print("Total Waktu Serial  : $waktuSerial detik");
  print("Total Waktu Paralel : $waktuParalel detik");
  // print("Efisiensi Waktu     : ${((waktuSerial - waktuParalel) / waktuSerial * 100).toStringAsFixed(1)}%");
  print("="*30);
}