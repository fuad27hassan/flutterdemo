import 'package:material_ui/material_ui.dart';

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Belajar Widget')),
      body: const Text('Ini adalah Text'),
    );
  }
}

// keterangan membuat class:
// class = keyword penamaan kelas
// welcomepage = nama kelas
// extends = menandakan class mewarisi class lain
// statelesswidget = widget utama yang digunakan untuk membuat widget lain tanpa state internal yang lain

// ketengan Constructor :
// const = memungkinkan pembuatan instance konstan
// WelcomePage = nama constructor
// {} = named parameter
// super key = meneruskan parameter key ke superclass
