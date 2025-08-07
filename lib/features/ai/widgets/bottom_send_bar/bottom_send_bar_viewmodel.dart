import 'package:eyconic/features/ai/widgets/chat_bubble/chat_bubble_model.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'bottom_send_bar_model.dart';
import 'dart:io';
import 'package:another_audio_recorder/another_audio_recorder.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';

class BottomSendBarViewModel extends ChangeNotifier {
  final BottomSendBarModel _model = BottomSendBarModel();

  /// TextEditingController for the input field
  TextEditingController get controller => _model.controller;

  /// The currently selected image file
  XFile? get selectedImage => _model.selectedImage;
  final ImagePicker _imagePicker = ImagePicker();

  bool get isRecording => _model.isRecording;

  AnotherAudioRecorder? _recorder;
  String? _audioPath;
  bool _hasRecording = false;
  bool get hasRecording => _hasRecording;
  String? get audioPath => _audioPath;

  // For audio visualization
  List<double> _amplitudes = [];
  List<double> get amplitudes => _amplitudes;

  /// Checks if any input (text/image/audio) is available
  bool get isInputAvailable {
    return controller.text.trim().isNotEmpty ||
        selectedImage != null ||
        hasRecording;
  }

  //*---------------------------------------------------*//

  /// Creates and returns a ChatBubbleModel if input is valid, else returns null.
  ChatBubbleModel? send() {
    if (isRecording) return null;

    final text = _model.controller.text.trim();
    final image = _model.selectedImage;
    final audioFile =
        _hasRecording && _audioPath != null ? File(_audioPath!) : null;

    if (text.isEmpty && image == null && audioFile == null) return null;

    final message = ChatBubbleModel(
      text: text.isNotEmpty ? text : null,
      imageFile: image != null ? File(image.path) : null,
      audioFile: audioFile,
      isUser: true,
    );

    // Clear all input after sending
    _model.selectedImage = null;
    _model.controller.clear();
    _audioPath = null;
    _hasRecording = false;
    notifyListeners();
    return message;
  }

  /// Picks an image if no audio is selected or recording.
  void attachImage() async {
    if (_hasRecording || isRecording) {
      print("Image attach blocked: Audio already exists.");
      return;
    }

    try {
      final image = await _imagePicker.pickImage(source: ImageSource.gallery);
      if (image != null) {
        _audioPath = null;
        _hasRecording = false;
        _model.isRecording = false;
        _amplitudes = [];
        _model.selectedImage = image;
        notifyListeners();
      }
    } catch (e) {
      print("Image selection failed: $e");
    }
  }

  /// Removes the currently selected image.
  void removeImage() {
    _model.selectedImage = null;
    notifyListeners();
  }

  /// Removes the current audio recording.
  void removeAudio() {
    _audioPath = null;
    _hasRecording = false;
    _model.isRecording = false;
    _recorder = null;
    _amplitudes = [];
    notifyListeners();
  }

  /// Starts audio recording if no image is selected or previous recording exists.
  Future<bool> startRecording() async {
    if (_hasRecording || selectedImage != null) {
      print("Recording blocked: Image already exists.");
      return false;
    }

    try {
      final status = await Permission.microphone.request();
      if (!status.isGranted) {
        _model.isRecording = false;
        notifyListeners();
        print("Microphone permission denied.");
        return false;
      }

      final dir = await getTemporaryDirectory();
      final filePath =
          "${dir.path}/recording_${DateTime.now().millisecondsSinceEpoch}.aac";
      _recorder = AnotherAudioRecorder(filePath, audioFormat: AudioFormat.AAC);
      await _recorder!.initialized;
      await _recorder!.start();
      _model.isRecording = true;
      _audioPath = null;
      _hasRecording = false;
      _amplitudes = [];
      _startAmplitudeStream();
      notifyListeners();
      return true;
    } catch (e) {
      print("Recording failed: $e");
      _model.isRecording = false;
      notifyListeners();
      return false;
    }
  }

  /// Confirms audio recording and saves it.
  void confirmRecording() async {
    if (_recorder != null && _model.isRecording) {
      try {
        final result = await _recorder!.stop();
        _audioPath = result?.path;
        _hasRecording = _audioPath != null;
        _model.isRecording = false;
        _recorder = null;
        _model.selectedImage = null; // Clear image if recording confirmed
        notifyListeners();
      } catch (e) {
        print("Confirm recording failed: $e");
      }
    }
    _amplitudes = [];
  }

  /// Cancels recording and resets state.
  Future<void> cancelRecording() async {
    try {
      if (_recorder != null && _model.isRecording) {
        await _recorder!.stop();
      }
    } catch (e) {
      print("Cancel recording error: $e");
    }
    _recorder = null;
    _audioPath = null;
    _hasRecording = false;
    _model.isRecording = false;
    _amplitudes = [];
    notifyListeners();
  }

  /// Starts polling for amplitude updates every 100ms.
  void _startAmplitudeStream() {
    Future.doWhile(() async {
      if (_model.isRecording && _recorder != null) {
        try {
          final recording = await _recorder!.current();
          final amp = recording?.metering?.averagePower ?? 0.0;
          _amplitudes.add(amp);
          if (_amplitudes.length > 50) {
            _amplitudes.removeAt(0);
          }
          notifyListeners();
        } catch (e) {
          print("Amplitude polling error: $e");
        }
        await Future.delayed(const Duration(milliseconds: 100));
        return _model.isRecording;
      }
      return false;
    });
  }

  @override
  void dispose() {
    _model.controller.dispose();
    super.dispose();
  }
}
