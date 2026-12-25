import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get_state_manager/get_state_manager.dart';

import 'package:vlr/views/screens/dashboard/order/account/account_screen.dart';
import 'package:vlr/views/screens/dashboard/order/order_screen.dart';
import 'package:vlr/views/screens/dashboard/screen/categories/categories_screen.dart';
import 'package:vlr/views/screens/dashboard/screen/home/home_screen.dart';
import 'package:vlr/views/screens/dashboard/screen/wish_list/wish_list_screen.dart';

import '../../../controllers/dashboard_controller.dart';
import '../../../generated/assets.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  static const List<Widget> _screens = [
    HomeScreen(),
    CategoriesScreen(),
    WishListScreen(),
    OrderScreen(),
    AccountScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: GetBuilder<DashBoardController>(
        builder: (controller) {
          final index =
              controller.dashPage >= 0 && controller.dashPage < _screens.length
                  ? controller.dashPage
                  : 0;

          return IndexedStack(
            index: index,
            children: _screens,
          );
        },
      ),
      bottomNavigationBar: GetBuilder<DashBoardController>(
        builder: (controller) {
          final selectedIndex =
              controller.dashPage >= 0 && controller.dashPage < _screens.length
                  ? controller.dashPage
                  : 0;

          void changePage(int index) {
            if (controller.dashPage == index) return;

            controller.dashPage = index;
            controller.update();
          }

          final theme = Theme.of(context);
          final isDark = theme.brightness == Brightness.dark;

          return SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
              child: Container(
                height: 72,
                padding: const EdgeInsets.symmetric(
                  horizontal: 5,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: theme.colorScheme.surface,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(
                    color:
                        theme.colorScheme.outlineVariant.withValues(alpha: 0.5),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(
                        alpha: isDark ? 0.30 : 0.10,
                      ),
                      blurRadius: 20,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    FloatingNavigationItem(
                      title: 'Home',
                      icon: Assets.svgsHome,
                      activeIcon: Assets.svgsHome, // Replace with filled SVG
                      isActive: selectedIndex == 0,
                      onTap: () => changePage(0),
                    ),
                    FloatingNavigationItem(
                      title: 'Categories',
                      icon: Assets.svgsCategory,
                      activeIcon:
                          Assets.svgsCategory, // Replace with filled SVG
                      isActive: selectedIndex == 1,
                      onTap: () => changePage(1),
                    ),
                    FloatingNavigationItem(
                      title: 'Wishlist',
                      icon: Assets.svgsHeart,
                      activeIcon: Assets.svgsHeart, // Replace with filled SVG
                      isActive: selectedIndex == 2,
                      onTap: () => changePage(2),
                    ),
                    FloatingNavigationItem(
                      title: 'Orders',
                      icon: Assets.svgsShopping,
                      activeIcon:
                          Assets.svgsShopping, // Replace with filled SVG
                      isActive: selectedIndex == 3,
                      onTap: () => changePage(3),
                    ),
                    FloatingNavigationItem(
                      title: 'Account',
                      icon: Assets.svgsUser,
                      activeIcon: Assets.svgsUser, // Replace with filled SVG
                      isActive: selectedIndex == 4,
                      onTap: () => changePage(4),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class FloatingNavigationItem extends StatelessWidget {
  const FloatingNavigationItem({
    super.key,
    required this.title,
    required this.icon,
    required this.activeIcon,
    required this.isActive,
    this.onTap,
  });

  final String title;
  final String icon;
  final String activeIcon;
  final bool isActive;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final selectedColor = theme.colorScheme.primary;
    final unselectedColor = theme.colorScheme.onSurfaceVariant;

    return Expanded(
      child: Semantics(
        button: true,
        selected: isActive,
        label: title,
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(18),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              curve: Curves.easeOutCubic,
              margin: const EdgeInsets.symmetric(horizontal: 2),
              padding: const EdgeInsets.symmetric(
                vertical: 5,
                horizontal: 2,
              ),
              decoration: BoxDecoration(
                color: isActive
                    ? selectedColor.withValues(alpha: 0.12)
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 220),
                    transitionBuilder: (child, animation) {
                      return ScaleTransition(
                        scale: animation,
                        child: child,
                      );
                    },
                    child: SvgPicture.asset(
                      isActive ? activeIcon : icon,
                      key: ValueKey(isActive),
                      width: 24,
                      height: 24,
                      fit: BoxFit.contain,
                      colorFilter: ColorFilter.mode(
                        isActive ? selectedColor : unselectedColor,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                  const SizedBox(height: 4),
                  AnimatedDefaultTextStyle(
                    duration: const Duration(milliseconds: 220),
                    style: theme.textTheme.labelSmall!.copyWith(
                      fontSize: 10,
                      fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
                      color: isActive ? selectedColor : unselectedColor,
                    ),
                    child: Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
