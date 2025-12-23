// toko online
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:p11/navbar.dart';
import 'package:p11/pages/profile_page.dart';
import 'package:p11/pages/settings_page.dart';
import 'chart/cart_cubit.dart';
// import 'pages/home_page.dart';
import 'pages/cart_page.dart';
import 'pages/about_page.dart';

void main() {
  runApp(
    // BlocProvider ditaruh di root agar state keranjang awet
    // meskipun pindah-pindah halaman.
    BlocProvider(
      create: (_) => CartCubit(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Toko Online BLoC',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const TabBasePage(),
        '/cart': (context) => const CartPage(),
        '/about': (context) => const AboutPage(),
        '/profile': (context) => const ProfilePage(),
        '/settings': (context) => const SettingsPage(),
      },
    );
  }
}




// kalkulator

// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'bloc/calculator_cubit.dart';
// import 'pages/home_page.dart';

// void main() {
//   runApp(BlocProvider(create: (_) => CalculatorCubit(), child: const MyApp()));
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Flutter Calculator BLoC',
//       theme: ThemeData(
//         primarySwatch: Colors.blue,
//         useMaterial3: true,
//         colorScheme: ColorScheme.fromSeed(
//           seedColor: Colors.blue,
//           brightness: Brightness.light,
//         ),
//       ),
//       home: const HomePage(),
//       debugShowCheckedModeBanner: false,
//     );
//   }
// }
