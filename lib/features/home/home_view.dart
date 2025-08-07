import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:eyconic/shared/widgets/custom_action_bar/custom_action_bar_view.dart';
import 'package:eyconic/core/services/wireless_server_service.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  bool _isServerRunning = false;

  @override
  void initState() {
    super.initState();
    if (_isServerRunning) {
      WirelessServerService().start();
    }
  }

  Future<void> _toggleServer() async {
    setState(() {
      _isServerRunning = !_isServerRunning;
    });

    if (_isServerRunning) {
      await WirelessServerService().start();
      print('Server started at ${WirelessServerService().localIpAddress}');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Server started at ${WirelessServerService().localIpAddress}',
          ),
          behavior: SnackBarBehavior.floating,
          backgroundColor: Colors.green,
        ),
      );
    } else {
      await WirelessServerService().stop();
      print('Server stopped');
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Server stopped'),
          behavior: SnackBarBehavior.floating,
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.only(bottom: 24),
          children: [
            CustomActionBar(isInHomePage: true),
            const SizedBox(height: 16),

            // Device Info
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 4),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'Device Name',
                    style: TextStyle(
                      color: Color(0xFF346778),
                      fontSize: 18,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  SizedBox(height: 2),
                  Text(
                    'Eyconic Glasses',
                    style: TextStyle(
                      color: Color(0xFF346778),
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),

            // Monitoring Cards
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: SizedBox(
                height: 110,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Signal Strength
                    _buildMonitorCard(
                      iconPath: 'assets/icons/wifi.svg',
                      title: '0%',
                      subtitle: 'Signal Strength',
                    ),

                    // Local Mode
                    _buildMonitorCard(
                      iconPath: 'assets/icons/mode.svg',
                      title: 'Ofline Mode',
                      subtitle: 'Disconnected',
                    ),

                    // Battery
                    Expanded(
                      flex: 1,
                      child: Container(
                        decoration: BoxDecoration(
                          color: const Color(0xFFD6E6EC),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Align(
                          alignment: Alignment.bottomCenter,
                          child: Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: const [
                                Text(
                                  '0%',
                                  style: TextStyle(
                                    color: Color(0xFF346778),
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14,
                                  ),
                                ),
                                SizedBox(height: 2),
                                Text(
                                  'Remaining',
                                  style: TextStyle(
                                    color: Color(0xFF346778),
                                    fontSize: 10,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Server toggle & help
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Row(
                children: [
                  ElevatedButton(
                    onPressed: _toggleServer,
                    style: ButtonStyle(
                      elevation: WidgetStateProperty.all(0),
                      backgroundColor: WidgetStateProperty.all(
                        _isServerRunning
                            ? const Color(0xFFC80909).withOpacity(0.2)
                            : const Color(0xFF16A34A).withOpacity(0.2),
                      ),
                      foregroundColor: WidgetStateProperty.all(
                        _isServerRunning
                            ? const Color(0xFFC80909)
                            : const Color(0xFF16A34A),
                      ),
                      shape: WidgetStateProperty.all(
                        RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      overlayColor: WidgetStateProperty.all(Colors.transparent),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          _isServerRunning ? Icons.wifi_off : Icons.wifi,
                          size: 16,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          _isServerRunning ? 'Disconnect' : 'Connect',
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      launchUrl(Uri.parse('https://www.github.com'));
                    },
                    child: Row(
                      children: [
                        const SizedBox(width: 16),
                        SvgPicture.asset(
                          'assets/icons/help.svg',
                          color: const Color(0xFF346778),
                          width: 16,
                          height: 16,
                        ),
                        const SizedBox(width: 6),
                        const Text(
                          'Need Help?',
                          style: TextStyle(
                            color: Color(0xFF346778),
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Divider(
                color: const Color(0xFF346778).withOpacity(0.2),
                thickness: 1,
              ),
            ),

            // Glasses Activity
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Glasses Activity',
                    style: TextStyle(
                      color: Color(0xFF346778),
                      fontSize: 24,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 12),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMonitorCard({
    required String iconPath,
    required String title,
    required String subtitle,
  }) {
    return Expanded(
      flex: 2,
      child: Container(
        margin: const EdgeInsets.only(right: 12),
        decoration: BoxDecoration(
          color: const Color(0xFFD6E6EC),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: const Color(0xFF346778).withOpacity(0.15),
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: SvgPicture.asset(
                    iconPath,
                    color: const Color(0xFF346778),
                    width: 20,
                    height: 20,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                title,
                style: const TextStyle(
                  color: Color(0xFF346778),
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                style: const TextStyle(color: Color(0xFF346778), fontSize: 12),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
