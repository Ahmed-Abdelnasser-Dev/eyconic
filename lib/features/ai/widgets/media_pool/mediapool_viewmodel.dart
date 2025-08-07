import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class MediaPoolModel {
  XFile? selectedImage;

  bool isAudioConfirmed;
  bool isRecording;

  MediaPoolModel({
    this.selectedImage,

    this.isAudioConfirmed = false,
    this.isRecording = false,
  });
}

class MediaPoolViewModel extends ChangeNotifier {
  final MediaPoolModel _model = MediaPoolModel();

  XFile? get selectedImage => _model.selectedImage;
  bool get isAudioConfirmed => _model.isAudioConfirmed;
  bool get isRecording => _model.isRecording;

  void clearImage() {
    _model.selectedImage = null;
    notifyListeners();
  }

  void setAudioConfirmed(bool value) {
    _model.isAudioConfirmed = value;
    notifyListeners();
  }

  void startRecording() {
    _model.isRecording = true;
    _model.isAudioConfirmed = false;
    notifyListeners();
  }

  void cancelRecording() {
    _model.isRecording = false;
    _model.isAudioConfirmed = false;
    notifyListeners();
  }
}
