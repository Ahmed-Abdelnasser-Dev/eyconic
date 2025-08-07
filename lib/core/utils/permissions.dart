import 'package:permission_handler/permission_handler.dart';

Future<void> requestAllPermissions() async {
  await [
    Permission
        .locationWhenInUse, // For network_info_plus on some Android versions
    Permission.location, // For completeness
    Permission.storage, // If you ever need to write outside temp
    Permission.microphone, // If you record audio
    // Add more if needed
  ].request();
}
