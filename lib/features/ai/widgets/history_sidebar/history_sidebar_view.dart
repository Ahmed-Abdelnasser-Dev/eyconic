import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class HistorySidebarView extends StatelessWidget {
  final void Function(String id)? onSelectChat;
  final VoidCallback? onClose;

  final List<Map<String, String>> historyItems = List.generate(
    1,
    (index) => {
      'id': '$index',
      'title': 'Cat Image Detected',
      'description':
          'This image shows a cat sitting on a red and black gaming chair labeled "MAF." The chair is scratched and worn...',
    },
  );

  HistorySidebarView({super.key, this.onSelectChat, this.onClose});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        color: const Color(0xFFf3f3f3),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          child: Column(
            children: [
              // * Search Bar
              TextField(
                decoration: InputDecoration(
                  hintText: 'Search Your Conversation Here',
                  hintStyle: const TextStyle(
                    color: Color(0xFF346778),
                    fontSize: 12,
                  ),
                  filled: true,
                  fillColor: const Color(0xFF346778).withOpacity(0.1),
                  contentPadding: const EdgeInsets.symmetric(
                    vertical: 10,
                    horizontal: 16,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(100),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              // * History Items List
              Expanded(
                child: ListView.separated(
                  itemCount: historyItems.length,
                  separatorBuilder:
                      (context, index) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final item = historyItems[index];
                    return GestureDetector(
                      onTap: () {
                        if (onSelectChat != null) {
                          onSelectChat!(item['id']!);
                        }
                        if (onClose != null) onClose!();
                      },
                      child: Card(
                        color: const Color(0xFF346778).withOpacity(0.1),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 0,
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          item['title']!,
                                          style: const TextStyle(
                                            fontWeight: FontWeight.w600,
                                            fontSize: 12,
                                            color: Color(0xFF346778),
                                          ),
                                        ),
                                        const SizedBox(width: 8),
                                        SvgPicture.asset(
                                          'assets/icons/delete.svg',
                                          width: 20,
                                          height: 20,
                                          color: const Color(0xFFD32F2F),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      item['description']!,
                                      style: const TextStyle(
                                        fontSize: 12,
                                        color: Color(0xFF346778),
                                        fontWeight: FontWeight.w400,
                                      ),
                                      maxLines: 3,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
