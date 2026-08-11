import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'article_screen.dart';
import 'settings_screen.dart';

import '../widgets/custom_text.dart';

class HomeScreen extends StatefulWidget {
  final String username;

  const HomeScreen({
    super.key,
    this.username = '',
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 1;

  final PageController _pageController = PageController(initialPage: 1);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 2,
        title: CustomText(
          text: _selectedIndex == 0
              ? 'Articles'
              : _selectedIndex == 1
                  ? 'Home'
                  : 'Settings',
          fontSize: 20.sp,
          fontWeight: FontWeight.w600,
        ),
      ),

      body: PageView(
        controller: _pageController,
        children: const [
          ArticleScreen(),
          _HomeContent(),
          SettingsScreen(),
        ],
        onPageChanged: (page) {
          setState(() {
            _selectedIndex = page;
          });

          _updateBrowserRoute(page);
        },
      ),

      bottomNavigationBar: BottomNavigationBar(
        showSelectedLabels: false,
        showUnselectedLabels: false,
        onTap: _onTappedBar,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.article),
            label: 'Articles',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
        currentIndex: _selectedIndex,
      ),
    );
  }

  void _onTappedBar(int value) {
    setState(() {
      _selectedIndex = value;
    });

    _pageController.jumpToPage(value);

    _updateBrowserRoute(value);
  }

  void _updateBrowserRoute(int value) {
    final route = value == 0
        ? '/articles'
        : value == 1
            ? '/home'
            : '/settings';

    SystemNavigator.routeInformationUpdated(
      uri: Uri.parse(route),
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }
}

class _HomeContent extends StatelessWidget {
  const _HomeContent();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: 20.w,
          vertical: 20.h,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 20.h),

            CustomText(
              text: 'Welcome to MJ Lifting Club',
              fontSize: 26.sp,
              fontWeight: FontWeight.w700,
            ),

            SizedBox(height: 10.h),

            CustomText(
              text: 'Explore articles and discover interesting content.',
              fontSize: 15.sp,
            ),

            SizedBox(height: 30.h),

            Card(
              child: InkWell(
                borderRadius: BorderRadius.circular(12.r),
                onTap: () {
                  final homeState =
                      context.findAncestorStateOfType<_HomeScreenState>();

                  homeState?._onTappedBar(0);
                },
                child: Padding(
                  padding: EdgeInsets.all(20.w),
                  child: Row(
                    children: [
                      Icon(
                        Icons.article,
                        size: 40.sp,
                      ),

                      SizedBox(width: 15.w),

                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomText(
                              text: 'Articles',
                              fontSize: 18.sp,
                              fontWeight: FontWeight.w700,
                            ),

                            SizedBox(height: 5.h),

                            CustomText(
                              text: 'Browse available articles.',
                              fontSize: 13.sp,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}