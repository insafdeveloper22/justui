import 'package:flutter/material.dart';

class NewLogin extends StatelessWidget {
  const NewLogin({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Color(0xffF0C165),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset("assets/images/logo.png"),
            SizedBox(height: 55),
            Center(
              child: Container(
                decoration: BoxDecoration(
                  color: Color(0xffFCEFDC),
                  borderRadius: BorderRadius.circular(20),
                ),
                width: double.infinity,

                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 25),
                child: Column(
                  children: [
                    Text(
                      'Hola!',
                      style: TextStyle(
                        fontSize: 39,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text("Please login to your account."),
                    SizedBox(height: 27),
                    TextField(
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: BorderSide.none,
                        ),
                        fillColor: Color(0xffFFFFFF),
                        filled: true,
                        hintText: "Email Address",
                        hintStyle: TextStyle(color: Colors.black, fontSize: 16),
                        prefixIcon: Icon(Icons.email),
                      ),
                    ),
                    SizedBox(height: 17),
                    TextField(
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: BorderSide.none,
                        ),
                        fillColor: Color(0xffFFFFFF),
                        filled: true,
                        hintText: "Password",
                        hintStyle: TextStyle(color: Colors.black, fontSize: 16),
                        prefixIcon: Icon(Icons.lock),
                      ),
                    ),
                    SizedBox(height: 17),
                    Align(
                      alignment: Alignment.centerRight,
                      child: Text(
                        "Forgot Password?",
                        style: TextStyle(color: Colors.black, fontSize: 16),
                      ),
                    ),
                    SizedBox(height: 17),
                    InkWell(
                      onTap: () {},
                      child: Container(
                        width: double.infinity,
                        height: 55,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(14),
                          color: Color(0xffEE8549),
                        ),
                        child: Center(
                          child: Text(
                            "LOGIN",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 17),
                    Row(
                      children: [
                        Expanded(
                          child: Divider(color: Colors.black, thickness: 1),
                        ),

                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          child: Text(
                            "OR",
                            style: TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),

                        Expanded(
                          child: Divider(color: Colors.black, thickness: 1),
                        ),
                      ],
                    ),
                    SizedBox(height: 17),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 52,
                          height: 52,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(14),
                            color: Color(0xffFFFFFF),
                          ),
                          child: Icon(
                            Icons.g_mobiledata_outlined,
                            color: Colors.red,
                            size: 50,
                          ),
                        ),
                        SizedBox(width: 18),
                        Container(
                          width: 52,
                          height: 52,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(14),
                            color: Color(0xffFFFFFF),
                          ),
                          child: Icon(
                            Icons.facebook_outlined,
                            color: Colors.blue,
                            size: 50,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 18),
                  ],
                ),
              ),
            ),
            SizedBox(
              height: 30,
            ),
            Center(
              child: GestureDetector(
                onTap: () {
                  // Signup screen
                },
                child: const Text(
                  "Create new account",
                  style: TextStyle(
                    color: Color(0xffEE8549),
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
