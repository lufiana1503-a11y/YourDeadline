import 'package:flutter/material.dart';
import 'package:yourdeadline/widgets/app_logo.dart';

class LoginHeader extends StatelessWidget {
  const LoginHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [

        AppLogo(),

        SizedBox(height: 30),

        Text(
          "Selamat Datang Kembali",
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
        ),

        SizedBox(height: 10),

        Text(
          "Silakan masuk untuk melanjutkan",
          style: TextStyle(
            color: Colors.grey,
            fontSize: 16,
          ),
        ),

      ],
    );
  }
}