import 'package:elbadla/core/app_color.dart';
import 'package:elbadla/ui/home/suit/Accessories.dart';
import 'package:elbadla/ui/home/suit/Children.dart';
import 'package:elbadla/ui/home/suit/shirt.dart';
import 'package:elbadla/ui/login/account_screen.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.BacckgriundColor,
      appBar: AppBar(
        backgroundColor: AppColors.BacckgriundColor,
        automaticallyImplyLeading: false,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
              child: Text(
                "Elbadla",
                style: TextStyle(color: AppColors.texitColor),
              ),
            ),
            IconButton(
              icon: Icon(
                Icons.person_pin,
                color: AppColors.texitColor,
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const AccountScreen(),
                  ),
                );
              },
            ),
            const SizedBox(width: 20),
            Icon(
              Icons.shopping_cart,
              color: AppColors.texitColor,
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 380,
                  height: 200,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color:AppColors.texitColor
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 200,
                        height: 200,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          image: DecorationImage(

                            image: AssetImage('assets/28a358ca-a3b8-4755-8d68-9152a0588aee-1024x1024.webp'),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      SizedBox(width: 5,),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          children: [
                           Text("Suit store",style: TextStyle(fontSize: 20),),
                            SizedBox(height: 20,),
                            Expanded(child: Text("50%",style: TextStyle(fontSize: 50),)),
                            ElevatedButton(onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => Shirt(),
                                ),
                              );

                            }, child:
                            Text("shopping",style: TextStyle(fontSize: 18),))
                          ],
                        ),
                      )


                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 380,
                  height: 200,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color:AppColors.texitColor
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 200,
                        height: 200,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          image: DecorationImage(

                            image: AssetImage('assets/images.jpeg'),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      SizedBox(width: 5,),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          children: [
                            Text("Shirt shop",style: TextStyle(fontSize: 20),),
                            SizedBox(height: 20,),
                            Expanded(child: Text("60%",style: TextStyle(fontSize: 50),)),
                            ElevatedButton(onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => Shirt(),
                                ),
                              );

                            }, child:
                            Text("shopping",style: TextStyle(fontSize: 18),))
                          ],
                        ),
                      )


                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 380,
                  height: 200,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color:AppColors.texitColor
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 200,
                        height: 200,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          image: DecorationImage(

                            image: AssetImage('assets/papy.png'),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      SizedBox(width: 5,),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          children: [
                            Text("Children's store",style: TextStyle(fontSize: 20),),
                            SizedBox(height: 20,),
                            Expanded(child: Text("50%",style: TextStyle(fontSize: 50),)),
                            ElevatedButton(onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => Children(),
                                ),
                              );


                            }, child:
                            Text("shopping",style: TextStyle(fontSize: 18),))
                          ],
                        ),
                      )


                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 380,
                  height: 200,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color:AppColors.texitColor
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 200,
                        height: 200,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          image: DecorationImage(

                            image: AssetImage('assets/exssoar.png'),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      SizedBox(width: 5,),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          children: [
                            Text("Accessories",style: TextStyle(fontSize: 20),),
                            SizedBox(height: 20,),
                            Expanded(child: Text("50%",style: TextStyle(fontSize: 50),)),
                            ElevatedButton(onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => Accessories(),
                                ),
                              );

                            }, child:
                            Text("shopping",style: TextStyle(fontSize: 18),))
                          ],
                        ),
                      )


                    ],
                  ),
                ),
              ],
            ),


          ],


        ),
      ),


    );
  }
}
