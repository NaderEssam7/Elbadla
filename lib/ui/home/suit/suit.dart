import 'package:elbadla/core/app_color.dart';
import 'package:elbadla/ui/home/suit/imageDetals.dart';
import 'package:flutter/material.dart';

class Suit extends StatelessWidget {
  Suit({super.key});

  final List<Map<String, String>> products = [
    {"image": "assets/papy.png", "price": "300 EGP"},
    {"image": "assets/tarek1.JPG", "price": "1200 EGP"},
    {
      "image": "assets/nfb85f0f7-4886-406f-beb3-972488fa4f44.png",
      "price": "1400 EGP"
    },
    {"image": "assets/papy.png", "price": "200 EGP"},
    {"image": "assets/papy.png", "price": "200 EGP"},
    {"image": "assets/papy.png", "price": "200 EGP"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.BacckgriundColor,
      appBar: AppBar(
        backgroundColor: AppColors.BacckgriundColor,
        iconTheme: IconThemeData(color: AppColors.texitColor),
        centerTitle: true,
        title: Text(
          "Elbadla",
          style: TextStyle(color: AppColors.texitColor),
        ),
        actions: [
          Icon(Icons.shopping_cart, color: AppColors.texitColor),
          SizedBox(width: 10),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: GridView.builder(
          itemCount: products.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            childAspectRatio: 0.7,
          ),
          itemBuilder: (context, index) {
            return productCard(
              context,
              products[index]["image"]!,
              products[index]["price"]!,
            );
          },
        ),
      ),
    );
  }

  Widget productCard(BuildContext context, String imagePath, String price) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ImageDetailsPage(
              imagePath: imagePath,
              price: price,
            ),
          ),
        );
      },
      child: Column(
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                image: DecorationImage(
                  image: AssetImage(imagePath),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          Container(
            height: 50,
            decoration: BoxDecoration(
              color: AppColors.texitColor,
              borderRadius:
              BorderRadius.vertical(bottom: Radius.circular(20)),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    price,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Icon(
                  Icons.shopping_cart,
                  color: AppColors.BacckgriundColor,
                ),
              ],
            ),

          ),
        ],
      ),
    );
  }
}
