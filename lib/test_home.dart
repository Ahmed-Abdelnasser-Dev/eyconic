import 'dart:io';
import 'package:flutter/services.dart';
import 'package:flutter/material.dart';
import 'package:eyconic/shared/api/api_client.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:dio/dio.dart';
import 'package:http_parser/http_parser.dart';

class TestHome extends StatefulWidget {
  const TestHome({super.key});

  @override
  State<TestHome> createState() => _TestHomeState();
}

class _TestHomeState extends State<TestHome> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: 24),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF3B6B6B),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 32,
                      vertical: 16,
                    ),
                  ),
                  onPressed: () async {
                    final response = await ApiClient().loginUser(
                      'ahmed123',
                      '123456789aa#',
                    );
                    if (response.statusCode == 200 &&
                        response.data != null &&
                        response.data['refresh'] != null) {
                      final prefs = await SharedPreferences.getInstance();

                      await prefs.setString(
                        'refreshToken',
                        response.data['refresh'],
                      );
                      await prefs.setString(
                        'accessToken',
                        response.data['access'],
                      );
                    }
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Login: \\${response.statusCode}'),
                      ),
                    );
                  },
                  child: const Text('Login User'),
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF3B6B6B),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 32,
                      vertical: 16,
                    ),
                  ),
                  onPressed: () async {
                    // Example refresh token
                    final prefs = await SharedPreferences.getInstance();
                    final refreshToken = prefs.getString('refreshToken') ?? '';
                    final response = await ApiClient().refreshToken(
                      refreshToken,
                    );
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          'Refresh Token: \\${response.statusCode}',
                        ),
                      ),
                    );
                  },
                  child: const Text('Refresh Token'),
                ),

                const SizedBox(height: 24),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF3B6B6B),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 32,
                      vertical: 16,
                    ),
                  ),
                  onPressed: () async {
                    final prefs = await SharedPreferences.getInstance();
                    // Get a new access token using the refresh token
                    String accessToken = prefs.getString('accessToken') ?? '';

                    // Example chat request
                    final response = await ApiClient().chat(accessToken, {
                      'prompt': 'translate the word cat into Arabic!',
                    });
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Chat: \\${response.statusCode}')),
                    );
                  },
                  child: const Text('Chat'),
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF3B6B6B),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 32,
                      vertical: 16,
                    ),
                  ),
                  onPressed: () async {
                    final prefs = await SharedPreferences.getInstance();
                    String accessToken = prefs.getString('accessToken') ?? '';

                    // Example streaming chat request
                    final response = await ApiClient().chatStream(accessToken, {
                      'prompt': 'Stream!',
                    });
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Chat Stream: \\${response.statusCode}'),
                      ),
                    );
                  },
                  child: const Text('Chat Stream'),
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF3B6B6B),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 32,
                      vertical: 16,
                    ),
                  ),
                  onPressed: () async {
                    final prefs = await SharedPreferences.getInstance();
                    String accessToken = prefs.getString('accessToken') ?? '';

                    final response = await ApiClient().getChatHistory(
                      accessToken,
                    );
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Chat History: \\${response.statusCode}'),
                      ),
                    );
                  },
                  child: const Text('Chat History'),
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF3B6B6B),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 32,
                      vertical: 16,
                    ),
                  ),
                  onPressed: () async {
                    final prefs = await SharedPreferences.getInstance();
                    String accessToken = prefs.getString('accessToken') ?? '';

                    final response = await ApiClient().deleteChat(
                      accessToken,
                      '0',
                    );
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Delete Chat: \\${response.statusCode}'),
                      ),
                    );
                  },
                  child: const Text('Delete Chat'),
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF3B6B6B),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 32,
                      vertical: 16,
                    ),
                  ),
                  onPressed: () async {
                    final prefs = await SharedPreferences.getInstance();
                    String accessToken = prefs.getString('accessToken') ?? '';

                    // Load asset as bytes and write to temp file
                    final byteData = await rootBundle.load('assets/audio.wav');
                    final tempDir = Directory.systemTemp;
                    final tempFile = File('${tempDir.path}/audio.wav');
                    await tempFile.writeAsBytes(byteData.buffer.asUint8List());

                    final formData = FormData.fromMap({
                      'audio': await MultipartFile.fromFile(
                        tempFile.path,
                        filename: 'audio.wav',
                        contentType: MediaType('audio', 'wav'),
                      ),
                    });

                    final response = await ApiClient().transcribeAudio(
                      accessToken,
                      formData,
                    );
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          'Transcribe Audio: \\${response.statusCode}',
                        ),
                      ),
                    );
                  },
                  child: const Text('Transcribe Audio'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
