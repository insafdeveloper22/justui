import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SecLogin extends StatelessWidget {
  const SecLogin({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              HeaderText(),
              Image.asset("assets/images/sec_logo.png"),
              SizedBox(height: 75),
              CustomTextField(hintText: "Email Address"),
              SizedBox(height: 27),
              CustomTextField(hintText: "Pasword"),
              SizedBox(height: 40),
              ForgetPassword(),
              SizedBox(height: 40),
              LoginButton(),
              SizedBox(height: 40),
              SignUpText(),
            ],
          ),
        ),
      ),
    );
  }
}

class SignUpText extends StatelessWidget {
  const SignUpText({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      "Sign up",
      style: TextStyle(
        color: Color(0xff38A5F1),
        decoration: TextDecoration.underline,
        decorationThickness: 2,
        decorationColor: Color(0xff38A5F1),
        fontSize: 17,
        fontWeight: FontWeight.w500,
      ),
    );
  }
}

class LoginButton extends StatelessWidget {
  const LoginButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 145,
      height: 55,
      color: Colors.black,
      child: Center(
        child: Text(
          "Login",
          style: GoogleFonts.poppins(
            fontSize: 18,
            fontWeight: FontWeight.w500,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}

class ForgetPassword extends StatelessWidget {
  const ForgetPassword({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      "Forgot Password?",
      style: GoogleFonts.poppins(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: Colors.black,
        decoration: TextDecoration.underline,
      ),
    );
  }
}

class HeaderText extends StatelessWidget {
  const HeaderText({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 39),
      child: Align(
        alignment: Alignment.centerRight,
        child: RotatedBox(
          quarterTurns: 1,
          child: Text(
            "LOGIN",
            style: GoogleFonts.poppins(
              fontSize: 49,
              fontWeight: FontWeight.w200, // ExtraLight
              color: Colors.black,
            ),
          ),
        ),
      ),
    );
  }
}

// ignore: must_be_immutable
class CustomTextField extends StatelessWidget {
  const CustomTextField({super.key, required this.hintText});

  final String hintText;

  @override
  Widget build(BuildContext context) {
    return TextField(
      decoration: InputDecoration(
        hintText: hintText,

        hintStyle: GoogleFonts.poppins(
          fontSize: 18,
          fontWeight: FontWeight.w500,
          color: Colors.black,
        ),
        focusedBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: Color(0xff00DAC8), width: 1.5),
        ),
      ),
    );
  }
}
