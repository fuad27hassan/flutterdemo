// ignore_for_file: avoid_print

void main() {
  fungsi1();
  print(fungsi2(5, 10));
}

// fungsi tanpa parameter
void fungsi1() {
  print('hello, ini adalah fungsi');
}

// fungsi dengan parameter
int fungsi2(int parameter1, int parameter2) {
  return parameter1 + parameter2;
}
