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
