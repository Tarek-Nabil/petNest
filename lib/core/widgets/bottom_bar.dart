import 'package:flutter/material.dart';
import 'package:pet_nest/core/theme/app_color.dart';
import 'package:pet_nest/feature/home/ui/home.dart';
import 'package:pet_nest/feature/profile/ui/profile.dart';
import 'package:pet_nest/feature/settings/ui/settings.dart';
import 'package:pet_nest/feature/shop/ui/shop.dart';

class BottomBar extends StatefulWidget {
  const BottomBar({super.key});

  @override
  State<BottomBar> createState() => _BottomBarState();
}

class _BottomBarState extends State<BottomBar> {
  int _Page = 0;
  late PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: _Page);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _Page,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          _pageController.animateToPage(
            index,
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
          );
        },
        selectedItemColor: AppColors.appprimary,
        unselectedItemColor: Colors.grey,
        items: <BottomNavigationBarItem>[
          new BottomNavigationBarItem(
            icon: Icon(Icons.home_filled),
            label: "home",
          ),
          new BottomNavigationBarItem(
            icon: Icon(Icons.shopping_bag_outlined),
            label: "Shop",
          ),

          new BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "profile",
          ),
          new BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: "settings",
          ),
        ],
      ),
      body: PageView(
        controller: _pageController,
        onPageChanged: (newpage) {
          setState(() {
            this._Page = newpage;
          });
        },
        children: [HomeScreen(), shop(), profilescreen(), Settingsscreen()],
      ),
    );
  }
}
