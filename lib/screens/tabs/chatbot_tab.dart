import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:medilink/constants/theme.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'dart:async';

class ChatMessage {
  final String text;
  final bool isUser;
  final DateTime timestamp;
  final File? imageFile;

  ChatMessage({
    required this.text,
    required this.isUser,
    required this.timestamp,
    this.imageFile,
  });
}

class ChatbotTab extends ConsumerStatefulWidget {
  const ChatbotTab({super.key});

  @override
  ConsumerState<ChatbotTab> createState() => _ChatbotTabState();
}

class _ChatbotTabState extends ConsumerState<ChatbotTab> {
  final TextEditingController _messageController = TextEditingController();
  final List<ChatMessage> _messages = [];
  final ImagePicker _picker = ImagePicker();
  final ScrollController _scrollController = ScrollController();
  bool _isLoading = false;
  String _connectionStatus = 'Connecting...';

  @override
  void initState() {
    super.initState();
    _testConnection();
    _messages.add(
      ChatMessage(
        text:
            "Hello! I'm Medi, your personal health assistant. How can I assist you today?",
        isUser: false,
        timestamp: DateTime.now(),
      ),
    );
  }

  Future<void> _testConnection() async {
    try {
      final url = Uri.parse('http://192.168.1.7:6000/test');
      final response = await http
          .get(url)
          .timeout(
            const Duration(seconds: 5),
            onTimeout: () {
              throw TimeoutException('Connection timed out');
            },
          );
      setState(() {
        if (response.statusCode == 200) {
          _connectionStatus = 'Connected to server';
        } else {
          _connectionStatus = 'Connection failed: ${response.statusCode}';
        }
      });
    } catch (e) {
      setState(() {
        _connectionStatus = 'Connection error: $e';
      });
    }
  }

  Future<String> sendMessageToChatbot(String message) async {
    try {
      final url = Uri.parse('http://192.168.1.7:6000/chat');
      final response = await http
          .post(
            url,
            headers: {"Content-Type": "application/json"},
            body: jsonEncode({"message": message}),
          )
          .timeout(
            const Duration(seconds: 30),
            onTimeout: () {
              throw TimeoutException('Request timed out');
            },
          );
      if (response.statusCode == 200) {
        final responseJson = jsonDecode(response.body);
        if (responseJson['response'] != null) {
          return responseJson['response'];
        } else {
          return 'Error: No response from server';
        }
      } else {
        final errorJson = jsonDecode(response.body);
        return 'Error: ${errorJson['error'] ?? 'Unknown error'}';
      }
    } catch (e) {
      return 'Error connecting to server: $e';
    }
  }

  void _sendMessage() async {
    if (_messageController.text.trim().isEmpty) return;
    final userMessage = _messageController.text.trim();
    setState(() {
      _messages.add(
        ChatMessage(text: userMessage, isUser: true, timestamp: DateTime.now()),
      );
      _isLoading = true;
      _messageController.clear();
    });
    _scrollToBottom();
    final response = await sendMessageToChatbot(userMessage);
    setState(() {
      _messages.add(
        ChatMessage(text: response, isUser: false, timestamp: DateTime.now()),
      );
      _isLoading = false;
    });
    _scrollToBottom();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.lightBackground,
      appBar: AppBar(
        backgroundColor: AppTheme.lightBackground,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: AppTheme.darkBlue),
          onPressed: () => Navigator.pop(context),
        ),
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            ClipOval(
              child: Image.asset(
                'assets/images/medi.jpeg',
                width: 48,
                height: 48,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 16),
            const Text(
              'Medi',
              style: TextStyle(
                color: AppTheme.darkBlue,
                fontSize: 30,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Connection status indicator
          Container(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
            color:
                _connectionStatus.contains('Connected')
                    ? Colors.green.withOpacity(0.1)
                    : Colors.red.withOpacity(0.1),
            child: Row(
              children: [
                Icon(
                  _connectionStatus.contains('Connected')
                      ? Icons.check_circle
                      : Icons.error,
                  color:
                      _connectionStatus.contains('Connected')
                          ? Colors.green
                          : Colors.red,
                  size: 20,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    _connectionStatus,
                    style: TextStyle(
                      color:
                          _connectionStatus.contains('Connected')
                              ? Colors.green
                              : Colors.red,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                if (!_connectionStatus.contains('Connected'))
                  TextButton(
                    onPressed: _testConnection,
                    child: const Text(
                      'Retry',
                      style: TextStyle(color: Colors.red),
                    ),
                  ),
              ],
            ),
          ),
          const Divider(height: 1),
          Expanded(
            child: Container(
              color: AppTheme.lightBackground,
              child: ListView.builder(
                controller: _scrollController,
                padding: const EdgeInsets.all(16),
                itemCount: _messages.length,
                itemBuilder: (context, index) {
                  final message = _messages[index];
                  return Align(
                    alignment:
                        message.isUser
                            ? Alignment.centerRight
                            : Alignment.centerLeft,
                    child: Container(
                      margin: const EdgeInsets.symmetric(vertical: 4),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color:
                            message.isUser
                                ? AppTheme.primaryBlue
                                : Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          if (!message.isUser)
                            BoxShadow(
                              color: AppTheme.primaryBlue.withOpacity(0.04),
                              blurRadius: 4,
                              offset: const Offset(0, 2),
                            ),
                        ],
                      ),
                      child: Text(
                        message.text,
                        style: TextStyle(
                          color:
                              message.isUser
                                  ? Colors.white
                                  : AppTheme.textColor,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          if (_isLoading)
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: Row(
                children: [
                  CircularProgressIndicator(),
                  SizedBox(width: 8),
                  Text('Bot is typing...'),
                ],
              ),
            ),
          // Message Input
          Padding(
            padding: const EdgeInsets.only(
              left: 8,
              right: 8,
              bottom: 24,
              top: 8,
            ),
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: AppTheme.accentFabGradient,
                borderRadius: BorderRadius.circular(32),
                boxShadow: [
                  BoxShadow(
                    color: AppTheme.accentCyan.withOpacity(0.18),
                    blurRadius: 18,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(24),
                          boxShadow: [
                            BoxShadow(
                              color: AppTheme.primaryBlue.withOpacity(0.04),
                              blurRadius: 4,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: TextField(
                          controller: _messageController,
                          decoration: const InputDecoration(
                            hintText: 'Type your message...',
                            hintStyle: TextStyle(color: AppTheme.subtitleColor),
                            border: InputBorder.none,
                            contentPadding: EdgeInsets.symmetric(
                              horizontal: 20,
                            ),
                          ),
                          onSubmitted: (_) => _sendMessage(),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    InkWell(
                      onTap: _sendMessage,
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: AppTheme.accentFabGradient,
                        ),
                        child: const Icon(Icons.send, color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
