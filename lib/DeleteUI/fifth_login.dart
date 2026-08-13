import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class FifthLogin extends StatefulWidget {
  const FifthLogin({super.key});

  @override
  State<FifthLogin> createState() => _FifthLoginState();
}

class _FifthLoginState extends State<FifthLogin> {
  bool RememberMe = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: const Color(0xff3F3B6C),

      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 60),
            Expanded(
              child: Center(
                child: Image.asset(
                  "assets/images/fifth_logo.png",
                  fit: BoxFit.contain,
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 25),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  BuildHeader(
                    "Login",
                    "Lorem ipsum dolor sit amet, conset elitr, sed diam nonumy",
                  ),
                  SizedBox(height: 24),
                  buildTextField(
                    hintText: "Email Address",
                    prefixIcon: Icon(
                      Icons.email_outlined,
                      color: Color(0xff3F3B6C),
                    ),
                  ),
                  SizedBox(height: 16),
                  buildTextField(
                    hintText: "Password",
                    prefixIcon: Icon(Icons.lock, color: Color(0xff3F3B6C)),
                    suffixIcon: Icon(
                      Icons.visibility,
                      color: Color(0xff9F73AB),
                    ),
                  ),
                  SizedBox(height: 16),
                  BulidButton("LOGIN"),
                  SizedBox(height: 16),
                  rememberMeRow("Remember Me", "ForgetPassword?"),
                  SizedBox(height: 80),
                  signUpSection(
                    message: "Don’t have an account?",
                    buttonText: "Register now",
                  ),
                  SizedBox(height: 42),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget BulidButton(String text) {
    return InkWell(
      onTap: () {},
      child: Container(
        width: double.infinity,
        height: 55,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: Color(0xffA3C7D6),
        ),
        child: Center(
          child: Text(
            text,
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  Widget buildTextField({
    required String hintText,
    Widget? prefixIcon,
    Widget? suffixIcon,
  }) {
    return TextField(
      decoration: InputDecoration(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
        fillColor: const Color(0xff624F82),
        filled: true,
        hintText: hintText,
        hintStyle: const TextStyle(color: Color(0xff9F73AB), fontSize: 16),
        prefixIcon: prefixIcon,
        suffixIcon: suffixIcon,
      ),
    );
  }

  Widget BuildHeader(String title, String subTitle) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: GoogleFonts.poppins(
            fontSize: 39,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 6),
        Text(
          subTitle,
          style: GoogleFonts.poppins(
            fontSize: 14,
            color: Colors.white,
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }

  Widget rememberMeRow(String checkboxTitle, String forgetText) {
    return Row(
      children: [
        Checkbox(
          value: RememberMe,
          onChanged: (value) {
            setState(() {
              RememberMe = value!;
            });
          },
          shape: const CircleBorder(),
          activeColor: const Color(0xffA3C7D6),
        ),

        RememberMe
            ? Text(
                checkboxTitle,
                style: GoogleFonts.poppins(
                  color: const Color(0xff9F73AB),
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                ),
              )
            : const SizedBox(),

        const Spacer(),

        TextButton(
          onPressed: () {},
          child: Text(
            forgetText,
            style: GoogleFonts.poppins(
              color: const Color(0xffA3C7D6),
              fontSize: 14,
            ),
          ),
        ),
      ],
    );
  }

  Widget signUpSection({required String message, required String buttonText}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          message,
          style: GoogleFonts.poppins(
            color: const Color(0xffF2F2F7),
            fontSize: 12,
            fontWeight: FontWeight.w400,
          ),
        ),

        const SizedBox(width: 5),

        Text(
          buttonText,
          style: GoogleFonts.poppins(
            color: const Color(0xffA3C7D6),
            fontSize: 14,
            fontWeight: FontWeight.w400,
            decoration: TextDecoration.underline,
          ),
        ),
      ],
    );
  }
}
