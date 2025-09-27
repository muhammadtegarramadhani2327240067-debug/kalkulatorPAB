class Kalkulator {
  double bil1;
  double bil2;

  Kalkulator(this.bil1, this.bil2);

  double tambah() => bil1 + bil2;
  double kurang() => bil1 - bil2;
  double kali() => bil1 * bil2;
  double bagi() {
    if (bil2 == 0) {
      throw Exception('Pembagian dengan nol tidak diperbolehkan');
    }
    return bil1 / bil2;
  }
}
