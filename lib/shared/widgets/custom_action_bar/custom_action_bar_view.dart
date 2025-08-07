import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:eyconic/shared/widgets/circle_icon_button/circle_icon_button.dart';
import 'package:eyconic/shared/api/api_client.dart';

class CustomActionBar extends StatefulWidget implements PreferredSizeWidget {
  final bool isInHomePage;
  final VoidCallback? onHistory;

  const CustomActionBar({
    super.key,
    required this.isInHomePage,
    this.onHistory,
  });

  @override
  Size get preferredSize => const Size.fromHeight(60);

  @override
  State<CustomActionBar> createState() => _CustomActionBarState();
}

class _CustomActionBarState extends State<CustomActionBar> {
  final Color iconColor = const Color(0xFF346778);
  final Color circleColor = const Color(0x10346778);
  final Color offlineColor = const Color(0xFFC80909);

  bool isOnline = false;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startStatusChecker();
  }

  void _startStatusChecker() {
    _checkStatus(); // initial call
    _timer = Timer.periodic(const Duration(seconds: 30), (_) => _checkStatus());
  }

  Future<void> _checkStatus() async {
    try {
      await ApiClient().isServerOnline();
      if (!mounted) return;
      setState(() => isOnline = true);
    } catch (e) {
      if (!mounted) return;
      setState(() => isOnline = false);
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(top: 8, left: 8, right: 8),
      child: SizedBox(
        height: 60,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CircleIconButton(
              asset: 'assets/icons/history.svg',
              onTap: widget.onHistory ?? () {},
              iconColor: iconColor,
              circleColor: circleColor,
            ),
            const SizedBox(width: 8),
            Container(
              decoration: BoxDecoration(
                color:
                    widget.isInHomePage
                        ? (isOnline
                            ? Colors.green.withOpacity(0.2)
                            : offlineColor.withOpacity(0.2))
                        : iconColor.withOpacity(0.2),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 10,
                ),
                child: Row(
                  children: [
                    if (widget.isInHomePage) ...[
                      SvgPicture.asset(
                        'assets/icons/online circle.svg',
                        color: isOnline ? Colors.green : offlineColor,
                        width: 10,
                        height: 10,
                      ),
                      const SizedBox(width: 10),
                      Text(
                        isOnline ? "Online" : "Offline",
                        style: TextStyle(
                          color: isOnline ? Colors.green : offlineColor,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ] else ...[
                      SvgPicture.asset(
                        'assets/icons/new chat.svg',
                        color: iconColor,
                        width: 20,
                        height: 20,
                      ),
                      const SizedBox(width: 10),
                      const Text(
                        "New Chat",
                        style: TextStyle(
                          color: Color(0xFF346778),
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            const SizedBox(width: 8),
            CircleIconButton(
              asset: 'assets/icons/settings.svg',
              onTap: () {},
              iconColor: iconColor,
              circleColor: circleColor,
            ),
          ],
        ),
      ),
    );
  }
}
