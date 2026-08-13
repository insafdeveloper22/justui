import 'package:flutter/material.dart';

class MyBottomBar extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onTap;

  const MyBottomBar({
    super.key,
    required this.selectedIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 85,
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.topCenter,
        children: [
          // ================= WHITE BOTTOM BAR =================
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              height: 65,
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(0),
                  topRight: Radius.circular(0),
                  bottomLeft: Radius.circular(28),
                  bottomRight: Radius.circular(28),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 10,
                    offset: Offset(0, -3),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  // Trending
                  IconButton(
                    onPressed: () => onTap(0),
                    icon: Icon(
                      Icons.trending_up,
                      size: 28,
                      color: selectedIndex == 0
                          ? Colors.blue
                          : Colors.black,
                    ),
                  ),

                  // Favorite
                  IconButton(
                    onPressed: () => onTap(1),
                    icon: const Icon(
                      Icons.favorite_border,
                      size: 29,
                      color: Colors.black,
                    ),
                  ),

                  // Center space
                  const SizedBox(width: 65),

                  // Cart
                  IconButton(
                    onPressed: () => onTap(2),
                    icon: const Icon(
                      Icons.shopping_cart_outlined,
                      size: 29,
                      color: Colors.black,
                    ),
                  ),

                  // Settings
                  IconButton(
                    onPressed: () => onTap(3),
                    icon: const Icon(
                      Icons.settings_outlined,
                      size: 30,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ================= CENTER HOME BUTTON =================
          Positioned(
            top: -8,
            child: Container(
              height: 68,
              width: 68,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.25),
                    blurRadius: 5,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              padding: const EdgeInsets.all(4),
              child: Container(
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0xff42B0EA),
                ),
                child: const Icon(
                  Icons.home_outlined,
                  color: Colors.white,
                  size: 32,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}