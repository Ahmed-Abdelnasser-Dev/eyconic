import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:eyconic/shared/widgets/navbar/bottomnavbar.dart';
import 'package:eyconic/shared/widgets/navbar/bottom_nav_viewmodel.dart';
import 'package:eyconic/features/ai/chatbot/pages/chatbot_view.dart';
import 'package:eyconic/features/account/pages/account_view.dart';
import 'package:eyconic/features/home/home_view.dart';

class MainScaffold extends StatefulWidget {
  const MainScaffold({super.key});

  @override
  State<MainScaffold> createState() => _MainScaffoldState();
}

class _MainScaffoldState extends State<MainScaffold> {
  @override
  void initState() {
    super.initState();
    _initServer();
  }

  Future<void> _initServer() async {
    try {} catch (e) {
      print("Failed to start server: $e");
      // Show error to user if needed
    }
  }

  @override
  void dispose() {
    super.dispose();
  }

  static final List<Widget> _pages = [
    HomeView(),

    const ChatbotView(),
    const AccountView(isLoggedIn: false),
  ];

  @override
  Widget build(BuildContext context) {
    final currentIndex = context.watch<BottomNavViewModel>().currentIndex;
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 0,
        backgroundColor: Color(0xFF346778),
        foregroundColor: Colors.white,
      ),
      body: _pages[currentIndex],
      bottomNavigationBar: const BottomNavBar(),
    );
  }
}
