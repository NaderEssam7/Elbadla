import 'package:elbadla/core/app_color.dart';
import 'package:elbadla/ui/login/login.dart';
import 'package:flutter/material.dart';
class Layout extends StatefulWidget {
  const Layout({super.key});

  @override
  _Layout createState() => _Layout();
}

class _Layout extends State<Layout> {
  final PageController controller = PageController();
  int currentPage = 0;

  final List<Map<String, String>> onboardingData = [
    {
      "image": "assets/574112ed-db90-4fa3-aad1-b4860f3f3a42.png",
      "title": "Elbadla",
      "desc": "Best price and high quality.",
      "button": "Explore Now"
    },
    {
      "image": "assets/3e19b53c-b432-4725-8ce9-212f959ae25a.png",
      "title": "Elbadla",
      "desc": "Commitment to appointments.",
      "button": "Next"
    },
    {
      "image": "assets/f935cf7c-748a-48cc-b925-f8a1ab112335.png",
      "title": "Elbadla",
      "desc": "Commitment to appointments.",
      "button": "Next"
    },
    {
      "image": "assets/IMG_3461.png",
      "title": "Elbadla",
      "desc": "Best price and high quality..",
      "button": "Next"
    },
    {
      "image": "assets/nfb85f0f7-4886-406f-beb3-972488fa4f44.png",
      "title": "Elbadla",
      "desc": "Commitment to appointments.",
      "button": "Next"
    },
    {
      "image": "assets/Screenshot (17).png",
      "title": "Elbadla",
       "desc": "Best price and high quality.",
      "button": "Finish"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView.builder(
        controller: controller,
        onPageChanged: (index) => setState(() => currentPage = index),
        itemCount: onboardingData.length,
        itemBuilder: (context, index) {
          return Stack(
            fit: StackFit.expand,
            children: [
              Image.asset(
                onboardingData[index]["image"]!,
                fit: BoxFit.cover,
              ),

              Padding(
                padding: const EdgeInsets.all(25.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      onboardingData[index]["title"]!,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 15),
                    Text(
                      onboardingData[index]["desc"]!,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 40),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        if (index != 0)
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.red,
                              side: const BorderSide(color: Colors.red),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            onPressed: () {
                              controller.previousPage(
                                duration: const Duration(milliseconds: 300),
                                curve: Curves.easeInOut,
                              );
                            },
                            child: const Text("Back",style: TextStyle(color:AppColors.texitColor),),
                          )
                        else
                          const SizedBox(width: 80),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          onPressed: () {
                            if (index == onboardingData.length - 1) {
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                    builder: (_) => const StartLogin()),
                              );
                            } else {
                              controller.nextPage(
                                duration: const Duration(milliseconds: 300),
                                curve: Curves.easeInOut,
                              );
                            }
                          },
                          child: Text(onboardingData[index]["button"]!,style: TextStyle(color: AppColors.texitColor),),
                        ),
                      ],
                    ),
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

