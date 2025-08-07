import 'package:flutter/material.dart';
import 'package:eyconic/features/authentication/login/page/login_view.dart';
import 'package:flutter_svg/flutter_svg.dart';

class AccountView extends StatefulWidget {
  const AccountView({super.key, required this.isLoggedIn});
  final bool isLoggedIn;

  @override
  State<AccountView> createState() => _AccountViewState();
}

class _AccountViewState extends State<AccountView> {
  late bool isLoggedIn;

  @override
  void initState() {
    super.initState();
    isLoggedIn = widget.isLoggedIn;
  }

  @override
  Widget build(BuildContext context) {
    if (!isLoggedIn) {
      return Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset(
                'assets/icons/account.svg',
                width: 64,
                height: 64,
                color: const Color(0xFF346778),
              ),
              const SizedBox(height: 16),
              const Text(
                'Please Login to Get the User Profile',
                style: TextStyle(
                  fontSize: 18,
                  color: Color(0xFF346778),
                  fontWeight: FontWeight.w500,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (context) => const LoginView()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF346778),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 32,
                    vertical: 12,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text(
                  'Login',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      );
    } else {
      // After login UI matching the provided design
      return Scaffold(
        backgroundColor: const Color(0xFF346778),
        body: Column(
          children: [
            const SizedBox(height: 48),
            SvgPicture.asset(
              'assets/icons/account.svg',
              width: 120,
              height: 120,
              color: Colors.white,
            ),
            const SizedBox(height: 24),
            const Text(
              'Lucas Scott',
              style: TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              '@lucasscott3',
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w400,
              ),
            ),
            const SizedBox(height: 32),
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(32),
                    topRight: Radius.circular(32),
                  ),
                ),
                child: ListView(
                  padding: const EdgeInsets.symmetric(vertical: 32),
                  children: [
                    _AccountTile(title: 'Account Information', onTap: () {}),
                    _AccountTile(title: 'About the Project', onTap: () {}),
                    _AccountTile(title: 'Link Your WhatsApp', onTap: () {}),
                    _AccountTile(title: 'Link Your Gmail', onTap: () {}),
                    _AccountTile(title: 'Help & Support', onTap: () {}),
                    _AccountTile(
                      title: 'Logout',
                      onTap: () {
                        setState(() {
                          isLoggedIn = false;
                        });
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      );
    }
  }
}

class _AccountTile extends StatelessWidget {
  final String title;
  final VoidCallback onTap;
  const _AccountTile({required this.title, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListTile(
          title: Text(
            title,
            style: const TextStyle(
              color: Color(0xFF346778),
              fontSize: 18,
              fontWeight: FontWeight.w400,
            ),
          ),
          trailing: const Icon(Icons.chevron_right, color: Color(0xFF346778)),
          onTap: onTap,
        ),
        const Divider(color: Color(0xFF346778), thickness: 0.2, height: 0),
      ],
    );
  }
}
