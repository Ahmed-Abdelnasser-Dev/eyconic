import 'dart:io';
import 'package:cross_file/cross_file.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class MediaPoolView extends StatelessWidget {
  final bool isRecording;
  final XFile? selectedImage;
  final bool isAudioConfirmed;
  final VoidCallback? onClearImage;
  final VoidCallback? onStartRecording;
  final VoidCallback? onCancelRecording;
  final VoidCallback? onConfirmRecording;
  final VoidCallback? onRemoveAudio;

  const MediaPoolView({
    super.key,
    required this.isRecording,
    required this.selectedImage,
    required this.isAudioConfirmed,
    this.onClearImage,
    this.onStartRecording,
    this.onCancelRecording,
    this.onConfirmRecording,
    this.onRemoveAudio,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 99, 174, 199).withOpacity(0.1),
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
      ),
      child: Row(
        children: [
          if (isRecording)
            _buildRecordingUI()
          else if (selectedImage != null)
            _buildImagePreview()
          else if (isAudioConfirmed)
            _buildAudioPreview(),
        ],
      ),
    );
  }

  Widget _buildRecordingUI() {
    return Expanded(
      child: SizedBox(
        height: 60,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            const SizedBox(width: 16),
            Expanded(
              child: Container(
                height: 40,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: const Color(0xFF346778).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Row(
                  children: [
                    const SizedBox(width: 8),
                    const Icon(Icons.mic, color: Colors.red, size: 20),
                    const SizedBox(width: 6),
                    const Text(
                      'Recording...',
                      style: TextStyle(
                        color: Colors.red,
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 8),
            GestureDetector(
              onTap: onConfirmRecording,
              child: _circleButton(
                'assets/icons/confirm audio.svg',
                const Color(0xFF346778),
              ),
            ),
            const SizedBox(width: 8),
            GestureDetector(
              onTap: onCancelRecording,
              child: _circleButton(
                'assets/icons/delete.svg',
                const Color(0xFF346778),
              ),
            ),
            const SizedBox(width: 16),
          ],
        ),
      ),
    );
  }

  Widget _buildImagePreview() {
    return Stack(
      alignment: Alignment.topRight,
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: Colors.grey[900],
            ),
            child: Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.file(
                    File(selectedImage!.path),
                    width: 140,
                    height: 140,
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned(
                  top: 8,
                  right: 8,
                  child: GestureDetector(
                    onTap: onClearImage,
                    child: Container(
                      width: 24,
                      height: 24,
                      decoration: BoxDecoration(
                        color: const Color(0xFF346778).withOpacity(0.6),
                        shape: BoxShape.circle,
                      ),
                      alignment: Alignment.center,
                      child: const Icon(
                        Icons.close,
                        color: Colors.white,
                        size: 16,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAudioPreview() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: Color(0xFF346778).withOpacity(0.1),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(width: 8),
            SvgPicture.asset(
              'assets/icons/audio file.svg',
              width: 24,
              height: 24,
              color: const Color(0xFF346778),
            ),
            const SizedBox(width: 8),
            const Text(
              'Recorded Audio',
              style: TextStyle(color: Color(0xFF346778), fontSize: 13),
              overflow: TextOverflow.ellipsis,
            ),
            IconButton(
              icon: const Icon(Icons.close, color: Color(0xFF346778), size: 18),
              onPressed: onRemoveAudio,
            ),
          ],
        ),
      ),
    );
  }

  Widget _circleButton(String asset, Color color) {
    return Container(
      width: 36,
      height: 36,
      decoration: const BoxDecoration(
        color: Color(0x10346778),
        shape: BoxShape.circle,
      ),
      alignment: Alignment.center,
      child: SvgPicture.asset(asset, width: 20, height: 20, color: color),
    );
  }
}
