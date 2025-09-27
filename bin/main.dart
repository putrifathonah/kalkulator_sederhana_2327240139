import 'dart:io';
import 'kalkulator.dart'; // import file kalkulator.dart

void main() {
  var kalkulator = Kalkulator();
  bool ulang = true;

  while (ulang) {
    try {
      // Input bilangan pertama
      stdout.write("Masukkan bilangan ke-1: ");
      double pertama = double.parse(stdin.readLineSync()!);

      // Input bilangan kedua
      stdout.write("Masukkan bilangan ke-2: ");
      double kedua = double.parse(stdin.readLineSync()!);

      // memilih menu operaasi kalkulator
      print("\nPilih operasi: ");
      print("1. Tambah");
      print("2. Kurang");
      print("3. Kali");
      print("4. Bagi");

      // memasuki pilihan
      stdout.write("Masukkan pilihan dari (1-4): ");
      int pilihan = int.parse(stdin.readLineSync()!);

      double hasil;

      // perhitungan dari pertama dan kedua
      switch (pilihan) {
        case 1:
          hasil = kalkulator.tambah(pertama, kedua);
          print("Hasil: $hasil");
          break;
        case 2:
          hasil = kalkulator.kurang(pertama, kedua);
          print("Hasil: $hasil");
          break;
        case 3:
          hasil = kalkulator.kali(pertama, kedua);
          print("Hasil: $hasil");
          break;
        case 4:
          hasil = kalkulator.bagi(pertama, kedua);
          print("Hasil: $hasil");
          break;
        default:
          print("Pilihan tidak valid.");
      }
    } catch (e) {
      print("Terjadi kesalahan: $e");
    }

    // pertanyaan ingin mengulang atau tidak
    stdout.write("\nApakah ingin menghitung lagi? (y/t): ");
    String? jawab = stdin.readLineSync();
    if (jawab == null || jawab.toUpperCase() == "T") {
      ulang = false;
      print("Program selesai. Terima kasih!");
    }
  }
}