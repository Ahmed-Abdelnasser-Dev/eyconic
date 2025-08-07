import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class BottomSendBarModel {
  final TextEditingController controller = TextEditingController();
  XFile? selectedImage;
  String? audioFilePath;
  bool isAudioConfirmed = false;
  bool isRecording = false;
}
