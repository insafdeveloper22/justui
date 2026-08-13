import 'package:flutter/material.dart';
import 'package:flutter_custom_clippers/flutter_custom_clippers.dart';
import 'package:google_fonts/google_fonts.dart';

class ThirdLogin extends StatefulWidget {
  const ThirdLogin({super.key});

  @override
  State<ThirdLogin> createState() => _ThirdLoginState();
}

class _ThirdLoginState extends State<ThirdLogin> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: SingleChildScrollView(
        child: SizedBox(
          height: MediaQuery.of(context).size.height,
          child: Stack(
            children: [
              _orangeBackground(),
              _greenHeader(),
              _loginCard(),
            ],
          ),
        ),
      ),
    );
  }

  // ============================================================
  // ORANGE BACKGROUND
  // ============================================================

  Widget _orangeBackground() {
    return Container(
      width: double.infinity,
      height: MediaQuery.of(context).size.height,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Color(0xffff8a1f),
            Color(0xffffd21c),
          ],
        ),
      ),
    );
  }

  // ============================================================
  // GREEN HEADER
  // ============================================================

  Widget _greenHeader() {
    return ClipPath(
      clipper: OvalBottomBorderClipper(),
      child: Container(
        width: double.infinity,
        height: 360,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xff2FDD92),
              Color(0xff2F86A6),
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 20,
            ),
            child: _welcomeText(),
          ),
        ),
      ),
    );
  }

  // ============================================================
  // WELCOME TEXT
  // ============================================================

  Widget _welcomeText() {
    return ListTile(
      title: const Text(
        "Welcome 🖖",
        style: TextStyle(
          color: Colors.white,
          fontSize: 36,
          fontWeight: FontWeight.w600,
        ),
      ),
      subtitle: Text(
        "Lorem ipsum dolor sit amet,\n"
        "consetetur sadipscing elitr, sed diam nonumy\n"
        "eirmod tempor",
        style: GoogleFonts.poppins(
          color: Colors.white,
          fontSize: 13,
          fontWeight: FontWeight.w400,
        ),
      ),
    );
  }

  // ============================================================
  // LOGIN CARD
  // ============================================================

  Widget _loginCard() {
    return Transform.translate(
      offset: const Offset(0, 220),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          _whiteCard(),
          _arrowButton(),
        ],
      ),
    );
  }

  // ============================================================
  // WHITE CARD
  // ============================================================

  Widget _whiteCard() {
    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: 20,
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 30,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _loginTabs(),

          const SizedBox(height: 25),

          _emailField(),

          const SizedBox(height: 16),

          _passwordField(),

          const SizedBox(height: 18),

          _forgotPassword(),

          const SizedBox(height: 35),
        ],
      ),
    );
  }

  // ============================================================
  // LOGIN / SIGN UP TABS
  // ============================================================

  Widget _loginTabs() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _loginTab(),
        _signUpTab(),
      ],
    );
  }

  // ============================================================
  // LOGIN TAB
  // ============================================================

  Widget _loginTab() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Text(
          "Login",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),

        const SizedBox(height: 6),

        Container(
          height: 3,
          width: 40,
          color: Colors.redAccent,
        ),
      ],
    );
  }

  // ============================================================
  // SIGN UP TAB
  // ============================================================

  Widget _signUpTab() {
    return const Text(
      "Sign up",
      style: TextStyle(
        fontSize: 18,
        color: Colors.grey,
      ),
    );
  }

  // ============================================================
  // EMAIL FIELD
  // ============================================================

  Widget _emailField() {
    return TextField(
      decoration: InputDecoration(
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(
            color: Color(0xffE5E5EA),
          ),
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(
            color: Color(0xffFF6961),
          ),
        ),

        labelText: 'Email Address',

        labelStyle: const TextStyle(
          color: Color(0xff1C1C1E),
        ),

        floatingLabelStyle: const TextStyle(
          color: Color(0xffFF6961),
        ),
      ),
    );
  }

  // ============================================================
  // PASSWORD FIELD
  // ============================================================

  Widget _passwordField() {
    return TextField(
      obscureText: true,
      decoration: InputDecoration(
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(
            color: Color(0xffE5E5EA),
          ),
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(
            color: Color(0xffFF6961),
          ),
        ),

        labelText: 'Password',

        labelStyle: const TextStyle(
          color: Color(0xff1C1C1E),
        ),

        floatingLabelStyle: const TextStyle(
          color: Color(0xffFF6961),
        ),

        suffixIcon: const Icon(
          Icons.visibility_outlined,
        ),
      ),
    );
  }

  // ============================================================
  // FORGOT PASSWORD
  // ============================================================

  Widget _forgotPassword() {
    return Text(
      "Forgot Password?",
      style: GoogleFonts.poppins(
        color: const Color(0xffFF9500),
        fontSize: 14,
        fontWeight: FontWeight.w400,
      ),
    );
  }

  // ============================================================
  // ARROW BUTTON
  // ============================================================

  Widget _arrowButton() {
    return Positioned(
      bottom: -27,
      left: 0,
      right: 0,
      child: Center(
        child: Container(
          height: 58,
          width: 58,
          decoration: const BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Container(
              height: 45,
              width: 45,
              decoration: BoxDecoration(
                color: const Color(0xFFFF4081),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFFFF4081)
                        .withOpacity(0.4),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: const Icon(
                Icons.arrow_forward,
                color: Colors.white,
                size: 24,
              ),
            ),
          ),
        ),
      ),
    );
  }
}