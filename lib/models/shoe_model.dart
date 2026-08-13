class ShoeModel {
  final String name;
  final String subtitle;
  final String image;
  final double price;

  // Card ka background color
  final int cardColor;

  // Selected size ka color
  final int selectedSizeColor;

  ShoeModel({
    required this.name,
    required this.subtitle,
    required this.image,
    required this.price,
    required this.cardColor,
    required this.selectedSizeColor,
  });
}

List<ShoeModel> shoes = [
  ShoeModel(
    name: "Blue",
    subtitle: "A pair",
    image: "assets/images/blue_shoe.png",
    price: 220.00,
    cardColor: 0xff18A8F0,
    selectedSizeColor: 0xff0D8ED1,
  ),

  ShoeModel(
    name: "White",
    subtitle: "A pair",
    image: "assets/images/white_shoe.png",
    price: 220.00,
    cardColor: 0xff70C5EF,
    selectedSizeColor: 0xff3FA8DC,
  ),

  ShoeModel(
    name: "Black",
    subtitle: "A pair",
    image: "assets/images/black_shoe.png",
    price: 220.00,
    cardColor: 0xffF0F51C,
    selectedSizeColor: 0xffD4D900,
  ),

  ShoeModel(
    name: "Black",
    subtitle: "A pair",
    image: "assets/images/black_shoe_2.png",
    price: 220.00,
    cardColor: 0xffF04BC2,
    selectedSizeColor: 0xffD92AA5,
  ),
];