import 'package:elbadla/core/app_color.dart';
import 'package:elbadla/ui/home/suit/imageDetals.dart';
import 'package:flutter/material.dart';

class Shirt extends StatelessWidget {
  const Shirt({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.BacckgriundColor,
      appBar: AppBar(
        backgroundColor: AppColors.BacckgriundColor,
        iconTheme: IconThemeData(color: AppColors.texitColor),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(child: Text("Elbadla",style: TextStyle(color: AppColors.texitColor),)),
            Icon(
              Icons.person_pin,
              color: AppColors.texitColor,
            ),
            SizedBox(width: 20,),
            Icon(
              Icons.shopping_cart,
              color: AppColors.texitColor,
            )


          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Row(
                children: [
                  productCard(context, "assets/papy.png", "200 EGP"),
                  SizedBox(width: 10),
                  productCard(context, "assets/tarek1.JPG", "1200 EGP"),
                ],
              ),
              SizedBox(height: 10),
              Row(
                children: [
                  productCard(context, "assets/nfb85f0f7-4886-406f-beb3-972488fa4f44.png", "1400 EGP"),
                  SizedBox(width: 10),
                  productCard(context, "assets/papy.png", "200 EGP"),
                ],
              ),
              SizedBox(height: 10),
              Row(
                children: [
                  productCard(context, "assets/papy.png", "200 EGP"),
                  SizedBox(width: 10),
                  productCard(context, "assets/papy.png", "200 EGP"),
                ],
              ),
              SizedBox(height: 10),
              Row(
                children: [
                  productCard(context, "assets/papy.png", "200 EGP"),
                  SizedBox(width: 10),
                  productCard(context, "assets/papy.png", "200 EGP"),
                ],
              ),
              SizedBox(height: 10),
              Row(
                children: [
                  productCard(context, "assets/papy.png", "200 EGP"),
                  SizedBox(width: 10),
                  productCard(context, "assets/papy.png", "200 EGP"),
                ],
              ),
            ],
          ),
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
            builder: (context) => ImageDetailsPage(
              imagePath: imagePath,
              price: price,
            ),
          ),
        );
      },
      child: Column(
        children: [
          Container(
            width: 190,
            height: 200,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
              image: DecorationImage(
                image: AssetImage(imagePath),
                fit: BoxFit.cover,
              ),
            ),
          ),
          Container(
            width: 190,
            height: 50,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(20),
                bottomRight: Radius.circular(20),
              ),
              color: AppColors.texitColor,
            ),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      price,
                      style: TextStyle(fontSize: 18),
                    ),
                  ),
                  Icon(
                    Icons.shopping_cart,
                    color: AppColors.BacckgriundColor,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),

    );
  }
}
