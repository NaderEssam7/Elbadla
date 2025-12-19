import 'package:animate_do/animate_do.dart';
import 'package:elbadla/core/app_color.dart';
import 'package:flutter/material.dart';
import '../layout/layout.dart';

class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  @override
  void initState() {
    Future.delayed(Duration(seconds: 5),() {
      Navigator.push(context, MaterialPageRoute(builder: (context) {
        return Layout();
      },));
    },);
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.BacckgriundColor,
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(child: Center(child: ElasticInDown(child: Image.asset("assets/logo_elbadla.png",width: 200,)))),
            ElasticIn(child: Text("Elbadla",style: TextStyle(color: AppColors.texitColor,fontSize: 24),)),

          ],
        ),
      ),
    );
  }
}
