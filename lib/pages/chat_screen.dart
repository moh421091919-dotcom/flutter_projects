import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../core/app_theme.dart';
import '../core/routes.dart';
import '../widgets/rtl_scaffold.dart';
import '../services/chat_service.dart';
import '../models/message.dart';
import '../widgets/attachment_sheet.dart';
import '../widgets/emoji_sheet.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  static String id = 'ChatScreen';

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _messageC = TextEditingController();
  final ScrollController _scrollC = ScrollController();
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final ChatService _chatService = ChatService();

  @override
  void dispose() {
    _messageC.dispose();
    _scrollC.dispose();
    super.dispose();
  }

  void _sendMessage(String receiverId) {
    if (_messageC.text.trim().isEmpty) return;
    _chatService.sendMessage(receiverId: receiverId, message: _messageC.text.trim());
    _messageC.clear();
    _scrollC.animateTo(0, duration: const Duration(milliseconds: 300), curve: Curves.easeOut);
  }

  void _showAttachments() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => const AttachmentSheet(),
    );
  }

  void _showEmojis() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => EmojiSheet(
        onEmojiSelected: (emoji) {
          setState(() {
            _messageC.text += emoji;
          });
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
    final receiverId = args['uid'];
    final receiverName = args['name'] ?? args['email'].split('@')[0];
    final currentUserId = _auth.currentUser!.uid;

    return RTLScaffold(
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: AppTheme.white,
              border: Border(bottom: BorderSide(color: AppTheme.g(0.20))),
            ),
            child: SafeArea(
              child: Row(
                children: [
                  IconButton(
                    onPressed: () => Navigator.of(context).maybePop(),
                    icon: const Icon(Icons.arrow_back_ios_new_rounded),
                    color: AppTheme.green,
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      receiverName,
                      style: const TextStyle(fontWeight: FontWeight.w900, color: AppTheme.green, fontSize: 16),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.call_rounded, color: AppTheme.green, size: 28),
                    onPressed: () => Navigator.pushNamed(context, Routes.audioCall, arguments: args),
                  ),
                  IconButton(
                    icon: const Icon(Icons.videocam_rounded, color: AppTheme.green, size: 28),
                    onPressed: () => Navigator.pushNamed(context, Routes.videoCall, arguments: args),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: StreamBuilder<QuerySnapshot>(
              stream: _chatService.getMessages(currentUserId, receiverId),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator(color: AppTheme.green));
                }
                
                final docs = snapshot.data?.docs ?? [];
                return ListView.builder(
                  reverse: true,
                  controller: _scrollC,
                  padding: const EdgeInsets.all(16),
                  itemCount: docs.length,
                  itemBuilder: (context, index) {
                    final message = Message.fromJson(docs[index].data() as Map<String, dynamic>);
                    final isMe = message.senderId == currentUserId;
                    return _bubble(message.message, me: isMe);
                  },
                );
              },
            ),
          ),
          Container(
            padding: const EdgeInsets.fromLTRB(14, 10, 14, 12),
            decoration: BoxDecoration(
              color: AppTheme.white,
              border: Border(top: BorderSide(color: AppTheme.g(0.20))),
            ),
            child: SafeArea(
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 24,
                    backgroundColor: AppTheme.green,
                    child: IconButton(
                      onPressed: () => _sendMessage(receiverId),
                      icon: const Icon(Icons.send_rounded, color: AppTheme.white),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      decoration: BoxDecoration(
                        color: AppTheme.white,
                        borderRadius: BorderRadius.circular(28),
                        border: Border.all(color: AppTheme.g(0.25)),
                      ),
                      child: Row(
                        children: [
                          IconButton(
                            icon: const Icon(Icons.attach_file_rounded, color: AppTheme.green, size: 26),
                            onPressed: _showAttachments,
                          ),
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 8),
                              child: TextField(
                                controller: _messageC,
                                decoration: InputDecoration(
                                  hintText: "اكتب رسالة...",
                                  hintStyle: TextStyle(color: AppTheme.g(0.55), fontWeight: FontWeight.w700),
                                  border: InputBorder.none,
                                  isDense: true,
                                ),
                                style: const TextStyle(fontWeight: FontWeight.w700, color: Colors.black87, fontSize: 16),
                              ),
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.emoji_emotions_outlined, color: AppTheme.green, size: 26),
                            onPressed: _showEmojis,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _bubble(String text, {required bool me}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Align(
        alignment: me ? Alignment.centerRight : Alignment.centerLeft,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: me ? AppTheme.green : AppTheme.g(0.12),
            borderRadius: BorderRadius.only(
              topLeft: const Radius.circular(20),
              topRight: const Radius.circular(20),
              bottomLeft: me ? const Radius.circular(20) : Radius.zero,
              bottomRight: me ? Radius.zero : const Radius.circular(20),
            ),
          ),
          child: Text(
            text,
            style: TextStyle(
              color: me ? AppTheme.white : Colors.black87,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ),
    );
  }
}
