// ignore_for_file: avoid_print

void main() {
  int a = 5;
  int b = 10;

  //operator aritmatika
  /* int hasiltambah = a + b;
  int hasilkurang = a - b;
  int hasilkali = a * b;
  double hasilbagi = a / b;
  int moduls = a % b;

print("hasil penambahan = $hasiltambah\nhasil pengurangan = $hasilkurang\nhasil perkalian = $hasilkali\nhasil pembagian =$hasilbagi\nhasil moduls =$moduls\n");
*/

  //operator perbandingan
  /*bool samadengan = a == b;
bool tidaksamadengan = a != b;
bool lebihkecil = a < b;
bool lebihbesar = a > b;
bool lebihkecilsama = a <= b;
bool lebihbesarsama = a >= b;

print("$samadengan, $tidaksamadengan, $lebihkecil, $lebihbesar, $lebihkecilsama, $lebihbesarsama");
*/

  // operator logika
  bool kondisiA = a > 0;
  bool kondisiB = b > 0;
  bool logikaAND = kondisiA && kondisiB; // keduanya harus bernilai true
  bool logikaOR = kondisiA || kondisiB; // salah satunya bernilai true
  bool logikaNOT = !kondisiA; // pembalikan

  print("$logikaAND, $logikaOR, $logikaNOT");
}
