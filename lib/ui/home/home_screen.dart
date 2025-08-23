import 'package:flutter/material.dart';
import 'package:islami_app/ui/home/hadeth_tab/hadeth_tab.dart';
import 'package:islami_app/ui/home/quran_tab/quran_tab.dart';
import 'package:islami_app/ui/home/radio_tab/radio_tab.dart';
import 'package:islami_app/ui/home/sebha_tab/sebha_tab.dart';
import 'package:islami_app/ui/home/time_tab/time_tab.dart';
import 'package:islami_app/utils/app_colors/app_colors.dart';
import 'package:islami_app/utils/image_paths/image_paths.dart';

class HomeScreen extends StatefulWidget {
  static const routeName = "/home";

  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;
  List<String> background = [
    ImagePaths.quranBg,
    ImagePaths.hadethBg,
    ImagePaths.sebhaBg,
    ImagePaths.radioBg,
    ImagePaths.timeBg,
  ];

  List<Widget> tabs = [
    QuranTab(),
    HadethTab(),
    SebhaTab(),
    RadioTab(),
    TimeTab(),
  ];

  @override
  Widget build(BuildContext context) {
    return Stack(
        children: [
          Image.asset(background[selectedIndex],
            height: double.infinity,
            width: double.infinity,
            fit: BoxFit.fill,),

          Scaffold(
            body: SafeArea(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Image.asset(ImagePaths.islamiHeader),
                  Expanded(child: tabs[selectedIndex])
                ],
              ),
            ),

            bottomNavigationBar:
            Theme(
              data: Theme.of(context).copyWith(
                canvasColor: AppColors.gold,
              ),
              child: BottomNavigationBar(

                  currentIndex: selectedIndex,

                  onTap: (int index) {
                    selectedIndex = index;
                    setState(() {

                    });
                  },
                  selectedItemColor: AppColors.white,
                  unselectedItemColor: AppColors.black,
                  items: [
                    BottomNavigationBarItem(icon: builtItemContainer(
                        index: 0, imagePath: ImagePaths.quranIcon),
                      label: "Quran",),
                    BottomNavigationBarItem(
                      icon: builtItemContainer(
                          index: 1, imagePath: ImagePaths.hadethIcon),
                      label: "Hadeth",),
                    BottomNavigationBarItem(
                      icon: builtItemContainer(
                          index: 2, imagePath: ImagePaths.sebhaIcon),
                      label: "Sebha",),
                    BottomNavigationBarItem(
                      icon: builtItemContainer(
                          index: 3, imagePath: ImagePaths.radioIcon),
                      label: "Radio",),
                    BottomNavigationBarItem(
                      icon: builtItemContainer(
                          index: 4, imagePath: ImagePaths.timeIcon),
                      label: "Time",),

                  ]
              ),
            ),
          ),
        ]
    );
  }

  Widget builtItemContainer({required int index, required String imagePath}) {
    return index == selectedIndex ?
    Container(
        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(66),
          color: AppColors.black60,
        ),
        child: ImageIcon(AssetImage(imagePath)))
        :
    ImageIcon(AssetImage(imagePath));
  }
}
