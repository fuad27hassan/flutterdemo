import 'package:flutterdemo/apps/pages/login_pages.dart';
import 'package:flutterdemo/apps/pages/menu_navbar.dart';
import 'package:flutterdemo/apps/themes/colors.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Trip App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: kPrimary),
        useMaterial3: true,
        fontFamily: 'Roboto'
        ),
        routes: {
          '/home': (context) => const MenuNavbar(),
        },
      home: LoginPages()
    );
  }
}
