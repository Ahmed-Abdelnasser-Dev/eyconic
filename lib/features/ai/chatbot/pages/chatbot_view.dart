import 'package:eyconic/features/ai/widgets/chat_bubble/chat_bubble_model.dart';
import 'package:eyconic/features/ai/widgets/chat_bubble/chat_bubble_view.dart';
import 'package:eyconic/features/ai/widgets/chat_bubble/chat_bubble_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:eyconic/features/ai/widgets/bottom_send_bar/bottom_send_bar_view.dart';
import 'package:eyconic/shared/widgets/custom_action_bar/custom_action_bar_view.dart';
import 'package:eyconic/features/ai/widgets/history_sidebar/history_sidebar_view.dart';
import 'package:eyconic/shared/api/api_client.dart';

class ChatbotView extends StatefulWidget {
  const ChatbotView({super.key});
  @override
  State<ChatbotView> createState() => _ChatbotViewState();
}

class _ChatbotViewState extends State<ChatbotView> {
  bool _showSidebar = false;
  bool _isLoading = false;
  List<ChatBubbleModel> messages = [];
  final ApiClient _apiClient = ApiClient();
  String? _accessToken;
  String? _refreshToken;

  @override
  void initState() {
    super.initState();
    _loadTokensAndLoginIfNeeded();
  }

  Future<void> _loadTokensAndLoginIfNeeded() async {
    final tokens = await _apiClient.loadTokens();
    if (tokens['accessToken'] != null && tokens['refreshToken'] != null) {
      setState(() {
        _accessToken = tokens['accessToken'];
        _refreshToken = tokens['refreshToken'];
      });
    } else {
      await _loginAndSetToken();
    }
  }

  Future<void> _loginAndSetToken() async {
    final response = await _apiClient.loginUser('ahmed123', '123456789aa#');
    final access = response.data['access'];
    final refresh = response.data['refresh'];
    await _apiClient.saveTokens(access, refresh);
    setState(() {
      _accessToken = access;
      _refreshToken = refresh;
    });
  }

  Future<void> _refreshAndStoreToken() async {
    if (_refreshToken == null) return;
    final response = await _apiClient.refreshToken(_refreshToken!);
    final newAccess = response.data['access'];
    await _apiClient.saveTokens(newAccess, _refreshToken!);
    setState(() {
      _accessToken = newAccess;
    });
  }

  Future<void> _sendMessageToServer(ChatBubbleModel userMessage) async {
    setState(() {
      messages.add(userMessage);
      _isLoading = true;
    });

    if (_accessToken == null) {
      setState(() {
        messages.add(
          ChatBubbleModel(
            text: 'Error Sending Message: No access token.',
            isUser: false,
          ),
        );
        _isLoading = false;
      });
      return;
    }

    try {
      await _refreshAndStoreToken();
      final response = await _apiClient.sendMessage(_accessToken!, userMessage);

      final aiText =
          response.data['response'] ??
          response.data['transcription'] ??
          response.data.toString();

      setState(() {
        messages.add(ChatBubbleModel(text: aiText, isUser: false));
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        messages.add(
          ChatBubbleModel(text: 'Error: ${e.toString()}', isUser: false),
        );
        _isLoading = false;
      });
    }
  }

  void _toggleSidebar() {
    setState(() {
      _showSidebar = !_showSidebar;
    });
  }

  @override
  Widget build(BuildContext context) {
    final double sidebarWidth = 340;
    return Scaffold(
      body: Stack(
        children: [
          //* Main Chatbot Area
          AnimatedPositioned(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOutCubic,
            left: _showSidebar ? sidebarWidth : 0,
            right: _showSidebar ? -sidebarWidth : 0,
            top: 0,
            bottom: 0,
            child: Stack(
              children: [
                Column(
                  children: [
                    CustomActionBar(
                      onHistory: _toggleSidebar,
                      isInHomePage: false,
                    ),
                    Expanded(
                      child: ListView.builder(
                        reverse: false,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        itemCount: messages.length,
                        itemBuilder:
                            (context, index) => ChatBubbleView(
                              viewModel: ChatBubbleViewModel(messages[index]),
                            ),
                      ),
                    ),
                    if (_isLoading)
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 16),
                        child: Center(child: CircularProgressIndicator()),
                      ),
                    BottomSendBar(
                      onSend: (message) {
                        if (message is ChatBubbleModel) {
                          _sendMessageToServer(message);
                        }
                      },
                    ),
                  ],
                ),
                if (_showSidebar)
                  Positioned.fill(
                    child: GestureDetector(
                      onTap: _toggleSidebar,
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        color: const Color(0xFF346778).withOpacity(0.20),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          AnimatedPositioned(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOutCubic,
            left: _showSidebar ? 0 : -sidebarWidth,
            top: 0,
            bottom: 0,
            width: sidebarWidth,
            child: Material(
              elevation: 8,
              color: Colors.white,
              child: HistorySidebarView(
                onClose: _toggleSidebar,
                onSelectChat: (id) {
                  print('Chat ID selected: $id');
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
