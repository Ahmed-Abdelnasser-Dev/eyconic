import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import 'bottom_nav_viewmodel.dart';

class BottomNavBar extends StatelessWidget {
  const BottomNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    final currentIndex = context.watch<BottomNavViewModel>().currentIndex;
    final setIndex = context.read<BottomNavViewModel>().setIndex;

    return Container(
      height: 90,
      padding: const EdgeInsets.only(left: 24, right: 24, bottom: 24, top: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        boxShadow: [
          BoxShadow(
            color: Color(0xFF346778).withOpacity(0.1),
            blurRadius: 12,
            offset: Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _NavItem(
            iconPath: 'assets/icons/home.svg',
            label: 'Home',
            isSelected: currentIndex == 0,
            onTap: () => setIndex(0),
          ),
          _NavItem(
            iconPath: 'assets/icons/chatbot.svg',
            label: 'Chatbot',
            isSelected: currentIndex == 1,
            onTap: () => setIndex(1),
          ),
          _NavItem(
            iconPath: 'assets/icons/account.svg',
            label: 'Account',
            isSelected: currentIndex == 2,
            onTap: () => setIndex(2),
          ),
        ],
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final String iconPath;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _NavItem({
    required this.iconPath,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final Color activeColor = const Color(0xFF346778);
    final Color inactiveColor = Colors.grey;

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeOutCubic,
            decoration: BoxDecoration(
              color:
                  isSelected
                      ? activeColor.withOpacity(0.1)
                      : Colors.transparent,
              shape: BoxShape.circle,
              boxShadow:
                  isSelected
                      ? [
                        BoxShadow(
                          color: activeColor.withOpacity(0.15),
                          blurRadius: 12,
                          offset: const Offset(0, 2),
                        ),
                      ]
                      : [],
            ),
            padding: const EdgeInsets.all(8),
            child: AnimatedScale(
              scale: isSelected ? 1.2 : 1.0,
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeOutBack,
              child: SvgPicture.asset(
                iconPath,
                height: 24,
                color: isSelected ? activeColor : inactiveColor,
              ),
            ),
          ),
          const SizedBox(height: 4),
          AnimatedDefaultTextStyle(
            duration: const Duration(milliseconds: 300),
            style: TextStyle(
              fontSize: 12,
              color: isSelected ? activeColor : inactiveColor,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
            ),
            child: AnimatedOpacity(
              opacity: isSelected ? 1.0 : 0.8,
              duration: const Duration(milliseconds: 300),
              child: Text(label),
            ),
          ),
        ],
      ),
    );
  }
}
