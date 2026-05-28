import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'firebase_options.dart';
import 'package:pertemuan_10/auth/auth_page.dart';
import 'package:pertemuan_10/auth/login_page.dart';
import 'package:pertemuan_10/auth/register_page.dart';
import 'package:pertemuan_10/pages/home_page.dart';

void main() async {
  // Memastikan binding Flutter engine sudah siap sebelum inisialisasi
  WidgetsFlutterBinding.ensureInitialized();
  // Inisialisasi Firebase sesuai opsi platform saat ini
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pertemuan 10',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: StreamBuilder<User?>(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (context, snapshot) {
          // Jika masih loading
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Scaffold(
              body: Center(
                child: CircularProgressIndicator(),
              ),
            );
          }
          
          // Jika user sudah login, tampilkan HomePage
          if (snapshot.hasData && snapshot.data != null) {
            return HomePage();
          }
          
          // Jika user belum login, tampilkan AuthPage (Login/Register)
          return AuthPage();
        },
      ),
      routes: {
        '/login': (context) => LoginPage(),
        '/register': (context) => RegisterPage(),
      },
    );
  }
}