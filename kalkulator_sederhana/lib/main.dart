import 'dart:io';
import 'kalkulator_sederhana.dart';

double baca_angka(String pesan) {
  while (true) {
    stdout.write(pesan);
    final input_angka = stdin.readLineSync();
    final angka = double.tryParse(input_angka?.replaceAll(',', '.') ?? "");
    if (angka != null) return angka;
    print("Input tidak valid. Masukkan angka.");
  }
}

int pilih_operasi() {
  print("\nPilih operasi:");
  print("[1] Tambah");
  print("[2] Kurang");
  print("[3] Kali");
  print("[4] Bagi");
  while (true) {
    stdout.write("Masukkan pilihan (1-4): ");
    final input_operasi = stdin.readLineSync();
    final pilihan = int.tryParse(input_operasi ?? "");
    if (pilihan != null && pilihan >= 1 && pilihan <= 4) {
      return pilihan;
    }
    print("Pilihan tidak valid. Masukkan angka.");
  }
}

void main() {
  bool jawab = true;

  while (jawab) {
    print("=== Kalkulator Sederhana ===");
    final bil1 = baca_angka("Masukkan bilangan pertama: ");
    final bil2 = baca_angka("Masukkan bilangan kedua: ");

    final kalkulator = Kalkulator(bil1, bil2);
    final operasi = pilih_operasi();

    try {
      double hasil_operasi;
      switch (operasi) {
        case 1:
          hasil_operasi = kalkulator.tambah();
          break;
        case 2:
          hasil_operasi = kalkulator.kurang();
          break;
        case 3:
          hasil_operasi = kalkulator.kali();
          break;
        case 4:
          hasil_operasi = kalkulator.bagi();
          break;
        default:
          print("Operasi tidak valid.");
          continue;
      }
      print("\nHasil: $hasil_operasi\n");
    } catch (e) {
      print("Error: $e");
    }

    stdout.write("Apakah anda ingin mengulang program ini? (Y/T): ");
    final ulang = stdin.readLineSync()?.trim().toUpperCase();
    jawab = (ulang == "Y");
  }

  print("Terima kasih!");
}
