import 'package:chat_app/constans.dart';
import 'package:chat_app/model/message.dart';
import 'package:chat_app/widget/chat_bubel.dart'; 
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_fonts/google_fonts.dart';

class ChatPage extends StatefulWidget {
  static String id = 'ChatPage';
  const ChatPage({super.key});

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final CollectionReference message =
      FirebaseFirestore.instance.collection(kMessagesCollection);

  final TextEditingController _textController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  final Color _palestineGreen = const Color(0xFF007A3D);
  final Color _palestineRed = const Color(0xFFCE1126);

  int gradientIndex = 0;

  final List<List<Color>> gradients = [
    [const Color(0xFF1B1B2F), const Color(0xFF37353E)],
    [const Color(0xFF44444E), const Color(0xFF6C63FF)],
    [const Color(0xFF0D47A1), const Color(0xFF1976D2)],
  ];

  @override
  void initState() {
    super.initState();
    _cycleGradient();
  }

  void _cycleGradient() {
    Future.delayed(const Duration(seconds: 6), () {
      if (mounted) {
        setState(() {
          gradientIndex = (gradientIndex + 1) % gradients.length;
        });
        _cycleGradient();
      }
    });
  }

  @override
  void dispose() {
    _textController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _sendMessage(String? currentEmail) async {
    final txt = _textController.text.trim();
    if (txt.isEmpty) return;
    await message.add({
      'message': txt,
      'date': DateTime.now(),
      'id': currentEmail ?? 'unknown',
    });
    _textController.clear();

    Future.delayed(const Duration(milliseconds: 200), () {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          0,
          duration: const Duration(milliseconds: 400),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final currentEmail =
        ModalRoute.of(context)?.settings.arguments as String?;

    return StreamBuilder<QuerySnapshot>(
      stream: message.orderBy('date', descending: true).snapshots(),
      builder: (context, snapShot) {
        if (!snapShot.hasData) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        final docs = snapShot.data!.docs;
        List<Message> messagesList =
            docs.map((doc) => Message.fromJson(doc)).toList();

        return Scaffold(
          appBar: AppBar(
            automaticallyImplyLeading: false,
            backgroundColor: const Color(0xFF37353E),
            title: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(kLogo, height: 70),
                const SizedBox(width: 8),
                Text(
                  'JI Chat',
                  style: const TextStyle(
                    fontFamily: 'Bungee',
                    fontSize: 22,
                    color: Color(0xFFD3DAD9),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            centerTitle: true,
          ),

          body: AnimatedContainer(
            duration: const Duration(seconds: 6),
            curve: Curves.easeInOut,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: gradients[gradientIndex],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
            child: Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    controller: _scrollController,
                    reverse: true,
                    itemCount: messagesList.length,
                    itemBuilder: (context, index) {
                      final msg = messagesList[index];
                      final bool isMe = msg.id == currentEmail;

                      final Color bubbleColor =
                          isMe ? _palestineGreen : _palestineRed;

                      if (isMe) {
                        return ChatBubbleForFriend(
                          message: msg,
                          bubbleColor: bubbleColor,
                        );
                      } else {
                        return ChatBubble(
                          message: msg,
                          bubbleColor: bubbleColor,
                        );
                      }
                    },
                  ),
                ),

                SafeArea(
                  child: Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    child: Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _textController,
                            style: GoogleFonts.poppins(),
                            textInputAction: TextInputAction.send,
                            onSubmitted: (_) => _sendMessage(currentEmail),
                            decoration: InputDecoration(
                              hintText: 'Type your message here',
                              hintStyle: GoogleFonts.poppins(
                                  color: Colors.grey.shade600),
                              filled: true,
                              fillColor: Colors.white.withOpacity(0.9),
                              contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 12),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(20),
                                borderSide:
                                    BorderSide(color: _palestineGreen, width: 1),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(20),
                                borderSide: BorderSide(
                                    color: _palestineGreen.withOpacity(0.5),
                                    width: 1),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(20),
                                borderSide:
                                    BorderSide(color:Color(0xffD3DAD9), width: 2),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        CircleAvatar(
                          radius: 24,
                          backgroundColor: Color(0xFF37353E),
                          child: IconButton(
                            icon: const Icon(Icons.send, color: Colors.white),
                            onPressed: () => _sendMessage(currentEmail),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
