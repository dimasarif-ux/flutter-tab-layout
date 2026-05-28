import 'package:flutter/material.dart';
import 'package:pertemuan_10/auth/login_page.dart';
import 'package:pertemuan_10/auth/register_page.dart';

class AuthPage extends StatefulWidget {
  const AuthPage({super.key});

  @override
  State<AuthPage> createState() => _AuthPageState();
}

class _AuthPageState extends State<AuthPage> {
  bool isLogin = true;

  @override
  Widget build(BuildContext context) {
    return isLogin ? LoginPage() : RegisterPage();
  }
}