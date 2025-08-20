import 'package:flutter/material.dart';
import 'package:instagram/utils/global_variables.dart';

import '../utils/colors.dart';

class webScreenLayout extends StatefulWidget {
  const webScreenLayout({super.key});

  @override
  State<webScreenLayout> createState() => _webScreenLayoutState();
}

class _webScreenLayoutState extends State<webScreenLayout> {
  int _page = 0;
  late PageController pageController;

  @override
  void initState() {
    super.initState();
    pageController = PageController();
  }

  @override
  void dispose() {
    super.dispose();
    pageController.dispose();
  }

  void navigationTapped(int page) {
    pageController.jumpToPage(page);
  }

  void onPageChanged(int page) {
    setState(() {
      _page = page;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: mobileBackgroundColor,
        centerTitle: false,
        title: Image.asset(
          "assets/instagram.png",
          color: primaryColor,
          height: 52,
        ),
        actions: [
          IconButton(
            onPressed: () => navigationTapped(0),
            color: _page == 0 ? primaryColor : secondaryColor,
            icon: Icon(Icons.home),
          ),
          IconButton(
            onPressed: () => navigationTapped(1),
            color: _page == 1 ? primaryColor : secondaryColor,
            icon: Icon(Icons.search),
          ),
          IconButton(
            onPressed: () => navigationTapped(2),
            color: _page == 2 ? primaryColor : secondaryColor,
            icon: Icon(Icons.add_a_photo),
          ),
          IconButton(
            onPressed: () => navigationTapped(3),
            color: _page == 3 ? primaryColor : secondaryColor,
            icon: Icon(Icons.favorite),
          ),
          IconButton(
            onPressed: () => navigationTapped(4),
            color: _page == 4 ? primaryColor : secondaryColor,
            icon: Icon(Icons.person),
          ),
        ],
      ),
      body: PageView(
        physics: NeverScrollableScrollPhysics(),
        children: homeScreenItems,
        controller: pageController,
        onPageChanged: onPageChanged,
      ),
    );
  }
}
