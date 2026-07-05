import 'package:flutter/material.dart';
import 'package:yourdeadline/widgets/custom_button.dart';
import 'package:yourdeadline/widgets/custom_textfield.dart';

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool obscure = true;

  @override
  Widget build(BuildContext context) {

    return Column(
      children: [

        CustomTextField(
          controller: emailController,
          hintText: "Email",
          prefixIcon: Icons.email_outlined,
        ),

        const SizedBox(height: 20),

        CustomTextField(
          controller: passwordController,
          hintText: "Password",
          prefixIcon: Icons.lock_outline,
          obscureText: obscure,
          suffixIcon: IconButton(
            onPressed: (){
              setState(() {
                obscure = !obscure;
              });
            },
            icon: Icon(
              obscure
                  ? Icons.visibility_off
                  : Icons.visibility,
            ),
          ),
        ),

        const SizedBox(height: 30),

        CustomButton(
          text: "Masuk",
          onPressed: (){

          },
        ),

      ],
    );
  }
}