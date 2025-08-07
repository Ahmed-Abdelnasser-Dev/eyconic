import 'dart:io';

class ChatBubbleModel {
  final String? text;
  final File? imageFile;
  final File? audioFile;
  final bool isUser;

  ChatBubbleModel({
    this.text,
    this.imageFile,
    this.audioFile,
    this.isUser = true,
  });

  bool get hasText => text != null && text!.trim().isNotEmpty;
  bool get hasImage => imageFile != null;
  bool get hasAudio => audioFile != null;
}
