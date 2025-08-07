import 'dart:io';
import 'package:flutter/material.dart';
import 'chat_bubble_viewmodel.dart';

class ChatBubbleView extends StatelessWidget {
  final ChatBubbleViewModel viewModel;
  const ChatBubbleView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final isUser = viewModel.isUser;
    final bubbleColor = isUser ? const Color(0xFF4B768D) : Colors.white;
    final textColor = isUser ? Colors.white : const Color(0xFF4B768D);
    final align = isUser ? Alignment.centerRight : Alignment.centerLeft;
    final borderRadius = BorderRadius.all(Radius.circular(12));

    return Align(
      alignment: align,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          // Image section (outside the bubble, above the text)
          if (viewModel.hasImage)
            Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: SizedBox(
                  width: 200,
                  height: 200,
                  child:
                      viewModel.imageFile != null &&
                              viewModel.imageFile!.path.startsWith('assets/')
                          ? Image.asset(
                            viewModel.imageFile!.path,
                            fit: BoxFit.cover,
                          )
                          : Image.file(viewModel.imageFile!, fit: BoxFit.cover),
                ),
              ),
            ),
          // Bubble section (contains text and audio)
          if (viewModel.hasText || viewModel.hasAudio)
            Container(
              margin: const EdgeInsets.only(bottom: 16),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: bubbleColor,
                borderRadius: borderRadius,
                boxShadow: [
                  if (!isUser)
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.08),
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (viewModel.hasText && viewModel.text != null && viewModel.text!.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 4),
                      child: Text(
                        viewModel.text!,
                        style: TextStyle(color: textColor, fontSize: 16),
                      ),
                    ),
                  if (viewModel.hasAudio && viewModel.audioFile != null)
                    _AudioPlayerWidget(audioFile: viewModel.audioFile!),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _AudioPlayerWidget extends StatelessWidget {
  final File audioFile;
  const _AudioPlayerWidget({required this.audioFile});

  @override
  Widget build(BuildContext context) {
    // Placeholder for audio player UI
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.mic, color: Colors.white),
        const SizedBox(width: 16),
        Text('Audio message', style: TextStyle(color: Colors.white)),
      ],
    );
  }
}
