
import 'package:flutter/material.dart';
import 'package:shoppe/core/theming/app_colors.dart';

class MostPopularProducts extends StatelessWidget {
  const MostPopularProducts({super.key});

  // 🧩 Sample data
  final List<Map<String, dynamic>> products = const [
    {
      "image": "assets/images/most_popular.png",
      "likes": 1780,
      "count": 135,
      "label": "New",
    },
    {
      "image": "assets/images/most_popular.png",
      "likes": 1780,
      "count": 0,
      "label": "Sale",
    },
    {
      "image": "assets/images/most_popular.png",
      "likes": 1780,
      "count": 147,
      "label": "Hot",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 200,
      child: ListView.builder(
        shrinkWrap: true,

        scrollDirection: Axis.horizontal,
        itemCount: products.length,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemBuilder: (context, index) {
          final product = products[index];

          return Container(
            width: 160,
            margin: const EdgeInsets.only(right: 16),
            decoration: ShapeDecoration(
              color: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(9),
              ),
              shadows: [
                BoxShadow(
                  color: Color(0x1A000000),
                  blurRadius: 10,
                  offset: Offset(0, 5),
                  spreadRadius: 0,
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // 🖼 Image with orange badge
                Stack(
                  children: [
                    ClipRRect(
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(16),
                        topRight: Radius.circular(16),
                      ),
                      child: Image.asset(
                        product["image"],
                        height: 160,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),

                    if (product["count"] > 0)
                      Positioned(
                        top: 8,
                        left: 8,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFD84315), // orange-red badge
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            product["count"].toString(),
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                              fontSize: 13,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),

                const SizedBox(height: 8),

                // ❤️ Likes + Label
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        product["likes"].toString(),
                        style: const TextStyle(
                          fontSize: 15,
                          fontFamily: 'Raleway',
                          fontWeight: FontWeight.w700,
                          color: Colors.black,
                          letterSpacing: -0.15,
                        ),
                      ),
                      const SizedBox(width: 4),
                      const Icon(
                        Icons.favorite,
                        color: AppColors.primaryColor, // blue heart like figma
                        size: 18,
                      ),
                      const SizedBox(width: 19),
                      Text(
                        products[index]['label'],
                        textAlign: TextAlign.right,
                        style: TextStyle(
                          color: const Color(0xFF202020),
                          fontSize: 13,
                          fontFamily: 'Raleway',
                          fontWeight: FontWeight.w500,
                          height: 1.31,
                          letterSpacing: -0.13,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
