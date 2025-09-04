import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'custom_svg_icon.dart';

class MainNavigation extends StatefulWidget {
  final Widget child;

  const MainNavigation({super.key, required this.child});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int get _currentIndex {
    final String location = GoRouterState.of(context).uri.path;
    switch (location) {
      case '/spray':
        return 0;
      case '/history':
        return 1;
      default:
        return 0; // Default to spray
    }
  }

  void _onTabTapped(int index) {
    // Navigate to different routes based on index
    switch (index) {
      case 0:
        context.go('/spray');
        break;
      case 1:
        context.go('/history');
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: widget.child,
      extendBody: true,
      bottomNavigationBar: Container(
        decoration: BoxDecoration(color: Colors.black.withValues(alpha: 0.3)),
        child: Theme(
          data: Theme.of(context).copyWith(
            splashColor: Colors.transparent,
            highlightColor: Colors.transparent,
          ),
          child: BottomNavigationBar(
            backgroundColor: const Color(0x003c304a), //#3C304A,
            elevation: 0,
            currentIndex: _currentIndex,
            onTap: _onTabTapped,
            selectedItemColor: const Color(0xFFFFC245), // #FFC245
            unselectedItemColor: Colors.white,
            type: BottomNavigationBarType.fixed,
            selectedLabelStyle: const TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 11,
            ),
            unselectedLabelStyle: const TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 11,
            ),
            items: [
              BottomNavigationBarItem(
                icon: CustomSvgIcon(
                  assetPath: 'assets/icons/svgs/spray.svg',
                  width: 28,
                  height: 28,
                  color: _currentIndex == 0
                      ? const Color(0xFFFFC245)
                      : Colors.white,
                ),
                label: 'Spray',
              ),
              BottomNavigationBarItem(
                icon: CustomSvgIcon(
                  assetPath: 'assets/icons/svgs/history-icon.svg',
                  width: 28,
                  height: 28,
                  color: _currentIndex == 1
                      ? const Color(0xFFFFC245)
                      : Colors.white,
                ),
                label: 'History',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
