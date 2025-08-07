import 'package:flutter/material.dart';
import 'package:eyconic/shared/widgets/circle_icon_button/circle_icon_button.dart';

class SingleChatHistoryView extends StatelessWidget {
  const SingleChatHistoryView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F3F3),
      body: SafeArea(
        child: Column(
          children: [
            // App Bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CircleIconButton(
                    asset: 'assets/icons/back.svg',
                    onTap: () => Navigator.of(context).pop(),
                    iconColor: const Color(0xFF346778),
                    circleColor: Color(0xFF346778).withOpacity(0.1),
                  ),
                  const Text(
                    'Cat Image Detected',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                      color: Color(0xFF346778),
                    ),
                  ),
                  CircleIconButton(
                    asset: 'assets/icons/delete.svg',
                    onTap: () {},
                    iconColor: const Color(0xFFD32F2F),
                    circleColor: Color(0xFFD32F2F).withOpacity(0.1),
                  ),
                ],
              ),
            ),
            // Date/Time
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFF346778).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Text(
                  '20 March 2025 - 00:34',
                  style: TextStyle(
                    color: Color(0xFF346778),
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            // Chat Bubbles
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: [
                  // User message
                  Align(
                    alignment: Alignment.centerRight,
                    child: Container(
                      margin: const EdgeInsets.symmetric(vertical: 4),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF346778),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Text(
                        'Hi again',
                        style: TextStyle(color: Colors.white, fontSize: 14),
                      ),
                    ),
                  ),
                  // AI message
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Container(
                      margin: const EdgeInsets.symmetric(vertical: 4),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.03),
                            blurRadius: 2,
                          ),
                        ],
                      ),
                      child: const Text(
                        'Hi again, How Can I help you Today?',
                        style: TextStyle(
                          color: Color(0xFF346778),
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ),
                  // Image message
                  Align(
                    alignment: Alignment.centerRight,
                    child: Container(
                      margin: const EdgeInsets.symmetric(vertical: 8),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: Image.asset(
                          'assets/images/image.jpg',
                          width: 180,
                          height: 180,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                  // User message
                  Align(
                    alignment: Alignment.centerRight,
                    child: Container(
                      margin: const EdgeInsets.symmetric(vertical: 4),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF346778),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Text(
                        'What is in this Image?',
                        style: TextStyle(color: Colors.white, fontSize: 14),
                      ),
                    ),
                  ),
                  // AI message (long description)
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Container(
                      margin: const EdgeInsets.symmetric(vertical: 4),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 14,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.03),
                            blurRadius: 2,
                          ),
                        ],
                      ),
                      child: const Text(
                        'This image shows a cat sitting on a red and black gaming chair labeled "MAF." The chair is scratched and worn, likely due to the cat\'s claws. The cat has a white body with tabby markings on its head, back, and tail. In the background, there\'s a curtain with a leaf-like design and a tiled floor. The cat appears relaxed and is looking directly at the camera.',
                        style: TextStyle(
                          color: Color(0xFF346778),
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ),
                  // Chat Ended
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    child: Center(
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFF346778).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Text(
                          'Chat Ended',
                          style: TextStyle(
                            color: Color(0xFF346778),
                            fontWeight: FontWeight.w600,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
