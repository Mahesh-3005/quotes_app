import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quotes/screens/favorites_screen.dart';
import 'package:quotes/screens/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int currentIndex = 0;

  final screens = [HomeScreen(), FavoritesScreen()];

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,

      // home: Scaffold(
      //   body: screens[currentIndex],
      //   bottomNavigationBar: BottomNavigationBar(
      //     currentIndex: currentIndex,
      //     onTap: (index) {
      //       setState(() => currentIndex = index);
      //     },
      //     items: const [
      //       BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
      //       BottomNavigationBarItem(icon: Icon(Icons.favorite), label: "Favorites"),
      //     ],
      //   ),
      // ),
      home: Scaffold(
        extendBody: true,
        body: screens[currentIndex],

        bottomNavigationBar: Container(
          margin: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.black.withOpacity(0.8),
            borderRadius: BorderRadius.circular(30),
            boxShadow: [
              BoxShadow(color: Colors.black.withOpacity(0.3), blurRadius: 20),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(30),
            child: BottomNavigationBar(
              backgroundColor: Colors.transparent,
              elevation: 0,
              currentIndex: currentIndex,
              onTap: (index) {
                setState(() => currentIndex = index);
              },

              // Hide labels for modern look
              showSelectedLabels: false,
              showUnselectedLabels: false,

              selectedItemColor: Colors.white,
              unselectedItemColor: Colors.white54,
              
              items: [
                BottomNavigationBarItem(
                  icon: Icon(
                    currentIndex == 0 ? Icons.home : Icons.home_outlined,
                  ),
                  label: "Home",
                ),
                BottomNavigationBarItem(
                  icon: Icon(
                    currentIndex == 1 ? Icons.favorite : Icons.favorite_border,
                  ),
                  label: "Favorites",
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
