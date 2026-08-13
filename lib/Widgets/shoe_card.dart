import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/shoe_model.dart';

class ShoeCard extends StatelessWidget {
  final ShoeModel shoe;
  final VoidCallback? onTap;

  const ShoeCard({super.key, required this.shoe, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,

      child: Container(
        height: 235,
        width: 165,

        padding: const EdgeInsets.all(10),

        decoration: BoxDecoration(
          color: Color(shoe.cardColor),
          borderRadius: BorderRadius.circular(16),
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ================= NAME =================
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,

              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    Text(
                      shoe.name,
                      style: GoogleFonts.inter(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),

                    Text(
                      shoe.subtitle,
                      style: GoogleFonts.inter(
                        fontSize: 11,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),

                const Icon(
                  Icons.check_circle_outline,
                  color: Colors.white,
                  size: 27,
                ),
              ],
            ),

            // ================= HERO IMAGE =================
            Expanded(
              child: Center(
                child: Transform.translate(
                  offset: const Offset(25, 0),
                  child: Hero(
                    tag: shoe.image,
                    child: Image.asset(shoe.image, fit: BoxFit.contain),
                  ),
                ),
              ),
            ),

            // ================= PRICE =================
            Align(
              alignment: Alignment.bottomRight,

              child: Text(
                "\$${shoe.price.toStringAsFixed(2)}",

                style: GoogleFonts.inter(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: Colors.black,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
