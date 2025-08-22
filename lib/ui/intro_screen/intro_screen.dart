import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:islami_app/ui/home/home_screen.dart';
import 'package:islami_app/utils/app_colors/app_colors.dart';

class IntroScreen extends StatelessWidget {
  const IntroScreen({super.key});

  static const routeName = "/intro";

  void _onIntroEnd(context) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => HomeScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return IntroductionScreen(
      pages: [
        PageViewModel(
          titleWidget: Column(
            children: [
              Image.asset("assets/images/islami_header.png"),
              SizedBox(height: 40),
            ],
          ),

          bodyWidget: Column(
            children: [
              Image.asset("assets/images/marhaba.png"),
              SizedBox(height: 20),
              Text(
                "Welcome To Islami App",
                style: TextStyle(color: AppColors.gold, fontSize: 20),
              ),
            ],
          ),
        ),

        PageViewModel(
          titleWidget: Column(
            children: [Image.asset("assets/images/islami_header.png")],
          ),

          bodyWidget: Column(
            children: [
              Image.asset("assets/images/mosque.png"),
              SizedBox(height: 20),
              Text(
                "welcome to Islami",
                style: TextStyle(fontSize: 20, color: AppColors.gold),
              ),
              SizedBox(height: 20),
              Text(
                "We Are Very Excited To Have You In Our Community",
                style: TextStyle(fontSize: 14, color: AppColors.gold),
              ),
            ],
          ),
        ),

        PageViewModel(
          titleWidget: Column(
            children: [Image.asset("assets/images/islami_header.png")],
          ),

          bodyWidget: Column(
            children: [
              Image.asset(
                "assets/images/quran_intro.png",
                height: screenHeight * 0.45,
              ),
              SizedBox(height: 40),
              Text(
                "Reading the quran",
                style: TextStyle(fontSize: 20, color: AppColors.gold),
              ),
              SizedBox(height: 20),
              Text(
                "Read, and your Lord is the Most Generous",
                style: TextStyle(fontSize: 16, color: AppColors.gold),
              ),
            ],
          ),
        ),

        PageViewModel(
          titleWidget: Column(
            children: [Image.asset("assets/images/islami_header.png")],
          ),

          bodyWidget: Column(
            children: [
              Image.asset("assets/images/doaa.png", height: screenHeight * 0.4),
              SizedBox(height: 40),
              Text(
                "Bearish",
                style: TextStyle(fontSize: 20, color: AppColors.gold),
              ),
              SizedBox(height: 40),
              Text(
                "Praise the name of your Lord, the Most High",
                style: TextStyle(fontSize: 16, color: AppColors.gold),
              ),
            ],
          ),
        ),

        PageViewModel(
          titleWidget: Column(
            children: [
              Image.asset("assets/images/islami_header.png"),
              SizedBox(height: 20),
            ],
          ),

          bodyWidget: Column(
            children: [
              Image.asset("assets/images/mic.png", height: screenHeight * 0.4),
              SizedBox(height: 30),
              Text(
                "Holy Quran Radio",
                style: TextStyle(fontSize: 20, color: AppColors.gold),
              ),
              SizedBox(height: 20),
              Text(
                "You can listen to the Holy Quran Radio through the application for free and easily",
                style: TextStyle(fontSize: 16, color: AppColors.gold),
              ),
            ],
          ),
        ),
      ],
      onDone: () => _onIntroEnd(context),
      onSkip: () => _onIntroEnd(context),
      back: const Text("Back", style: TextStyle(color: AppColors.gold)),
      showBackButton: true,
      next: const Text("Next", style: TextStyle(color: AppColors.gold)),
      done: const Text("Finish", style: TextStyle(color: AppColors.gold)),

      dotsDecorator: DotsDecorator(activeColor: AppColors.gold),
    );
  }
}
