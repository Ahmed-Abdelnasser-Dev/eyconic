import 'dart:io';
import 'package:flutter/material.dart';
import 'chat_bubble_model.dart';

class ChatBubbleViewModel extends ChangeNotifier {
  final ChatBubbleModel model;
  ChatBubbleViewModel(this.model);

  String? get text => model.text;
  File? get imageFile => model.imageFile;
  File? get audioFile => model.audioFile;
  bool get isUser => model.isUser;
  bool get hasText => model.hasText;
  bool get hasImage => model.hasImage;
  bool get hasAudio => model.hasAudio;
}
