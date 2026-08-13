import 'package:flutter/material.dart';

class ExactSlantedAuthScreen extends StatelessWidget {
  const ExactSlantedAuthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F5AA6),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Column(
              children: [
             
                ClipPath(
                  clipper: TopCardClipper(),
                  child: Container(
                    color: Colors.white,
                    width: double.infinity,
                    padding: const EdgeInsets.fromLTRB(24, 20, 24, 60),
                    child: Column(
                      children: [
                        Icon(Icons.diversity_3, size: 90, color: Colors.blue.shade300),
                        const SizedBox(height: 10),
                        const Text(
                          "Welcome",
                          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 6),
                        RichText(
                          textAlign: TextAlign.center,
                          text: const TextSpan(
                            style: TextStyle(color: Colors.grey, fontSize: 12),
                            children: [
                              TextSpan(text: "By signing in you are agreeing our\n"),
                              TextSpan(
                                text: "Term and privacy policy",
                                style: TextStyle(color: Color(0xFF0088CC), fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 20),
                        TextField(
                          decoration: InputDecoration(
                            hintText: "Email Address",
                            suffixIcon: const Icon(Icons.email_outlined),
                            filled: true,
                            fillColor: const Color(0xFFF7F7F8),
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                          ),
                        ),
                        const SizedBox(height: 12),
                        TextField(
                          obscureText: true,
                          decoration: InputDecoration(
                            hintText: "Password",
                            suffixIcon: const Icon(Icons.lock_outline),
                            filled: true,
                            fillColor: const Color(0xFFF7F7F8),
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Checkbox(value: true, onChanged: (v) {}),
                            const Text("Remember password", style: TextStyle(color: Colors.grey, fontSize: 12)),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
            
                const SizedBox(height: 12),
            
                // ================= 2. BOTTOM CONTAINER =================
                ClipPath(
                  clipper: BottomCardClipper(),
                  child: Container(
                    color: Colors.white,
                    width: double.infinity,
                    padding: const EdgeInsets.fromLTRB(24, 60, 24, 25),
                    child: Column(
                      children: [
                        const Align(
                          alignment: Alignment.centerRight,
                          child: Text("Forget password", style: TextStyle(color: Color(0xFF0088CC), fontSize: 12)),
                        ),
                        const SizedBox(height: 15),
                        Row(
                          children: [
                            Expanded(
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF0088CC)),
                                onPressed: () {},
                                child: const Text("Login", style: TextStyle(color: Colors.white)),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: OutlinedButton(
                                onPressed: () {},
                                child: const Text("Register", style: TextStyle(color: Color(0xFF0088CC))),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),
                        const Text("Login with touch ID", style: TextStyle(color: Colors.grey, fontSize: 12)),
                        const SizedBox(height: 10),
                        Container(
                          height: 55,
                          width: 55,
                          decoration: BoxDecoration(color: const Color(0xFF0088CC), borderRadius: BorderRadius.circular(14)),
                          child: const Icon(Icons.fingerprint, color: Colors.white, size: 38),
                        ),
                        const SizedBox(height: 15),
                        const Text("or connect with", style: TextStyle(color: Colors.grey, fontSize: 12)),
                        const SizedBox(height: 12),
                        const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.facebook, color: Color(0xFF3B5998), size: 32),
                            SizedBox(width: 12),
                            Icon(Icons.camera_alt, color: Color(0xFF3F51B5), size: 32),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// Packages se azad pure Dart Custom Clippers
class TopCardClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();
    path.lineTo(0, size.height);
    path.lineTo(size.width, size.height - 60);
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}

class BottomCardClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();
    path.moveTo(0, 60);
    path.lineTo(size.width, 0);
    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}