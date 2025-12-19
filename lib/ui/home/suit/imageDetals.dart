import 'package:elbadla/core/app_color.dart';
import 'package:flutter/material.dart';

class ImageDetailsPage extends StatelessWidget {
  final String imagePath;
  final String price; // أضفنا السعر

  const ImageDetailsPage({required this.imagePath, required this.price});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        backgroundColor: AppColors.BacckgriundColor,
        iconTheme: IconThemeData(color: AppColors.texitColor),
        title: Text(
          "Elbadla",
          style: TextStyle(color: AppColors.texitColor),
        ),
        centerTitle: true,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Container(
            height: 400,
            width: 400,
            child: Image.asset(
              imagePath,
              fit: BoxFit.contain,
              
            ),
          ),
          SizedBox(height: 20), // مسافة بين الصورة والسعر
          Text(
            price,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),


        ],
      ),
    );
  }
}
