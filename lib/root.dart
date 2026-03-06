import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:week_tow/screens/auth_screens/profile_screens.dart';
import 'package:week_tow/screens/favorites_screen.dart';
import 'package:week_tow/screens/home_screens/home_screen.dart';
import 'package:week_tow/theme/app_colors.dart';

class Root extends StatefulWidget {
  const Root({super.key});

  @override
  State<Root> createState() => _RootState();
}

class _RootState extends State<Root> {
  late PageController controller;
  late List<Widget> screen;
  int currentScreen = 0;
  @override
  void initState() {
    super.initState();
    screen = [HomeScreen(), FavoritesScreen() , ProfileScreens()];
    controller = PageController(initialPage: currentScreen);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: PageView(
          controller: controller,
          physics: NeverScrollableScrollPhysics(),
          children: screen,
        ),
      ),
      bottomNavigationBar: Container(
        height: 100,
        decoration: BoxDecoration(
          color: AppColors.red,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
        ),
        child: BottomNavigationBar(
          currentIndex: currentScreen,
          onTap: (index) {
            setState(() {
              currentScreen = index;
            });
            controller.animateToPage(
              currentScreen,
              duration: Duration(milliseconds: 500),
              curve: Curves.easeInOut,
            );
          },
          selectedItemColor: AppColors.white,
          unselectedItemColor: Colors.grey,
          selectedFontSize: 15,
          elevation: 0,
          backgroundColor: Colors.transparent,
          type: BottomNavigationBarType.fixed,
          items: [
            BottomNavigationBarItem(
              icon: Icon(CupertinoIcons.home),
              label: "Home",
            ),
            BottomNavigationBarItem(
              icon: Icon(CupertinoIcons.square_favorites),
              label: "Favorit",
            ),
            BottomNavigationBarItem(
              icon: Icon(CupertinoIcons.profile_circled),
              label: "profile",
            ),
          ],
        ),
      ),
    );
  }
}
