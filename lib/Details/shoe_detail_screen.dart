import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../models/shoe_model.dart';

class ShoeDetailScreen extends StatefulWidget {
  final ShoeModel shoe;

  const ShoeDetailScreen({super.key, required this.shoe});

  @override
  State<ShoeDetailScreen> createState() => _ShoeDetailScreenState();
}

class _ShoeDetailScreenState extends State<ShoeDetailScreen> {
  String selectedSize = "7";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      // ================= APP BAR =================
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,

        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },

          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black),
        ),

        actions: [
          IconButton(
            onPressed: () {},

            icon: const Icon(Icons.favorite_border, color: Colors.black),
          ),

          const SizedBox(width: 10),
        ],
      ),

      // ================= BODY =================
      body: SingleChildScrollView(
        child: Column(
          children: [
            // ================= HERO IMAGE =================
            Container(
              width: double.infinity,
              height: 330,

              margin: const EdgeInsets.symmetric(horizontal: 20),

              decoration: BoxDecoration(
                color: Color(widget.shoe.cardColor),

                borderRadius: BorderRadius.circular(25),
              ),

              child: Center(
                child: Hero(
                  tag: widget.shoe.image,

                  child: Image.asset(
                    widget.shoe.image,

                    width: 300,
                    height: 280,

                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 25),

            // ================= DETAILS =================
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  // ================= NAME + PRICE =================
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,

                    children: [
                      Text(
                        widget.shoe.name,

                        style: GoogleFonts.inter(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),

                      Text(
                        "\$${widget.shoe.price.toStringAsFixed(2)}",

                        style: GoogleFonts.inter(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 8),

                  Text(
                    widget.shoe.subtitle,

                    style: GoogleFonts.inter(fontSize: 15, color: Colors.grey),
                  ),

                  const SizedBox(height: 25),

                  // ================= DESCRIPTION =================
                  Text(
                    "Nike Shoes",

                    style: GoogleFonts.inter(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    "Comfortable and stylish Nike shoes "
                    "designed for everyday use. Perfect "
                    "for sports, walking and casual wear.",

                    style: GoogleFonts.inter(
                      fontSize: 14,
                      color: Colors.grey,
                      height: 1.5,
                    ),
                  ),

                  const SizedBox(height: 25),

                  // ================= SIZE =================
                  Text(
                    "Select Size",

                    style: GoogleFonts.inter(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  const SizedBox(height: 15),

                  Row(
                    children: [
                      sizeButton("7"),
                      sizeButton("8"),
                      sizeButton("9"),
                      sizeButton("10"),
                      sizeButton("11"),
                    ],
                  ),

                  const SizedBox(height: 30),

                  // ================= ADD TO CART =================
                  SizedBox(
                    width: double.infinity,
                    height: 55,

                    child: ElevatedButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text("Shoe added to cart!"),
                            behavior: SnackBarBehavior.floating,
                            backgroundColor: Colors.green,
                            duration: Duration(milliseconds: 300),
                          ),
                        );
                      },

                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black,

                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),

                      child: Text(
                        "Add To Cart",

                        style: GoogleFonts.inter(
                          color: Colors.white,
                          fontSize: 17,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 25),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ================= SIZE BUTTON =================
  Widget sizeButton(String size) {
    bool isSelected = selectedSize == size;

    return InkWell(
      onTap: () {
        setState(() {
          selectedSize = size;
        });
      },

      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),

        margin: const EdgeInsets.only(right: 10),

        height: 45,
        width: 45,

        alignment: Alignment.center,

        decoration: BoxDecoration(
          color: isSelected
              ? Color(widget.shoe.selectedSizeColor)
              : Colors.white,

          border: Border.all(
            color: isSelected
                ? Color(widget.shoe.selectedSizeColor)
                : Colors.grey.shade300,
          ),

          borderRadius: BorderRadius.circular(10),
        ),

        child: Text(
          size,
          style: GoogleFonts.inter(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: isSelected ? Colors.white : Colors.black,
          ),
        ),
      ),
    );
  }
}
