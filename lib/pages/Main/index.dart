import 'package:flutter/material.dart';
import 'package:hm_shop/pages/cart/index.dart';
import 'package:hm_shop/pages/catagory/index.dart';
import 'package:hm_shop/pages/home/index.dart';
import 'package:hm_shop/pages/mine/index.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _currentIndex = 0;
  List<Map<String, String>> _tablist = [
    {
      "icon": "lib/assets/v1.jpg",
      "activeIcon": "lib/assets/v2.jpg",
      "title": "首页",
    },
    {
      "icon": "lib/assets/v3.jpg",
      "activeIcon": "lib/assets/v4.jpg",
      "title": "分类",
    },
    {
      "icon": "lib/assets/v5.jpg",
      "activeIcon": "lib/assets/v6.jpg",
      "title": "购物车",
    },
    {
      "icon": "lib/assets/v7.jpg",
      "activeIcon": "lib/assets/v8.jpg",
      "title": "我的",
    },
  ];
  List<BottomNavigationBarItem> getTabBarWidgets() {
    return List.generate(_tablist.length, (index) {
      return BottomNavigationBarItem(
        icon: Image.asset(_tablist[index]["icon"]!, width: 24, height: 24),
        activeIcon: Image.asset(
          _tablist[index]["activeIcon"]!,
          width: 24,
          height: 24,
        ),
        label: _tablist[index]["title"],
      );
    });
  }

  List<Widget> getChildren() {
    return [homeView(), catagoryView(), cartView(), mineView()];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _currentIndex, children: getChildren()),
      bottomNavigationBar: BottomNavigationBar(
        showUnselectedLabels: true,
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.black,
        onTap: (int index) {
          _currentIndex = index;
          setState(() {});
        },
        currentIndex: _currentIndex,
        items: getTabBarWidgets(),
      ),
    );
  }
}
