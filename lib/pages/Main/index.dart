import 'package:flutter/material.dart';
import 'package:foodapp/pages/Cart/index.dart';
import 'package:foodapp/pages/Home/index.dart';
import 'package:foodapp/pages/Message/index.dart';
import 'package:foodapp/pages/Mine/index.dart';

class MainPage extends StatefulWidget {
  MainPage({Key? key}) : super(key: key);

  @override
  _MainPageState createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  //定义数据 根据数据渲染4个导航
  final List<Map<String, String>> _tabsList = [
    {
      "icon": "lib/assets/home.png",
      "active_icon": "lib/assets/home-filled.png",
      "text": "首页",
    },
    {
      "icon": "lib/assets/chat-bubble-smile.png",
      "active_icon": "lib/assets/chat-bubble-smile-filled.png",
      "text": "消息",
    },
    {
      "icon": "lib/assets/cart.png",
      "active_icon": "lib/assets/cart-filled.png",
      "text": "购物车",
    },
    {
      "icon": "lib/assets/no-expression.png",
      "active_icon": "lib/assets/no-expression-filled.png",
      "text": "我的",
    },
  ];

  int _currentIndex = 0;

  List<BottomNavigationBarItem> _getTabBarWidget() {
    return List.generate(_tabsList.length, (index) {
      return BottomNavigationBarItem(
        icon: Image.asset(_tabsList[index]["icon"]!, width: 30, height: 30),
        activeIcon: Image.asset(
          _tabsList[index]["active_icon"]!,
          width: 30,
          height: 30,
        ),
        label: _tabsList[index]["text"]!,
      );
    }).toList();
  }

  List<Widget> _getChildren() {
    return [HomeView(), MessageView(), CartView(), MineView()];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: IndexedStack(index: _currentIndex, children: _getChildren()),
      ),
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Colors.black,
        showUnselectedLabels: true,
        unselectedItemColor: Colors.black,
        onTap: (int index) {
          setState(() {
            _currentIndex = index;
          });
        },
        currentIndex: _currentIndex,
        items: _getTabBarWidget(),
      ),
    );
  }
}
