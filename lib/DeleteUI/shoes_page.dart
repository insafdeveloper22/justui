import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:justui/Details/shoe_detail_screen.dart';
import 'package:justui/Widgets/my_bottom_bar.dart';

import 'package:justui/Widgets/shoe_card.dart';
import 'package:justui/models/shoe_model.dart';

class ShoesPage extends StatefulWidget {
  const ShoesPage({super.key});

  @override
  State<ShoesPage> createState() => _ShoesPageState();
}

class _ShoesPageState extends State<ShoesPage> {
  int selectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: MyBottomBar(
        selectedIndex: selectedIndex,
        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
      ),
      appBar: AppBar(
        title: const Icon(Icons.arrow_back_ios_new, size: 33),

        actionsPadding: const EdgeInsets.symmetric(horizontal: 20),

        actions: const [Icon(Icons.menu, size: 33)],
      ),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 28),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            // ================= TITLE =================
            Text(
              "Nike shoe store",

              style: GoogleFonts.inter(
                fontSize: 27,
                color: Colors.black,
                fontWeight: FontWeight.w500,
              ),
            ),

            const SizedBox(height: 21),

            // ================= SEARCH =================
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),

                color: const Color(0xffF8F6F6),

                boxShadow: [
                  BoxShadow(
                    offset: const Offset(0, 4),
                    blurRadius: 4,

                    color: Colors.black.withValues(alpha: 0.25),
                  ),
                ],
              ),

              child: TextField(
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),

                    borderSide: BorderSide.none,
                  ),

                  hintText: "search",

                  hintStyle: GoogleFonts.inter(
                    color: const Color(0xff818181),
                    fontSize: 18,
                  ),

                  prefixIcon: const Icon(
                    Icons.search_outlined,
                    size: 24,
                    color: Color(0xff818181),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 30),

            // ================= GRID =================
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.all(10),

                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 20,
                  childAspectRatio: 0.72,
                ),

                itemCount: shoes.length,

                itemBuilder: (context, index) {
                  return ShoeCard(
                    shoe: shoes[index],
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              ShoeDetailScreen(shoe: shoes[index]),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
