import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hill_quest/Seller/bloc/chat_bot_bloc.dart';
import 'package:hill_quest/Seller/bloc/chat_message_model.dart';
import 'package:lottie/lottie.dart';
import 'package:google_fonts/google_fonts.dart';

class ChatGemini extends StatefulWidget {
  const ChatGemini({super.key});

  @override
  State<ChatGemini> createState() => _ChatGeminiState();
}

class _ChatGeminiState extends State<ChatGemini> {
  final ChatBotBloc chatBotBloc = ChatBotBloc();
  TextEditingController textEditingController = TextEditingController();
  ScrollController _scrollController = ScrollController();

  final List<String> commonQuestions = [
    "What are the best locations for ad hoardings in Chandigarh?",
    "How much does it cost to rent an LED screen in Chandigarh?",
    "What size LED screen is best for outdoor advertising in Chandigarh?",
    "How long should I rent an ad hoarding for in Chandigarh?",
    "Are digital billboards more effective than traditional ones in Chandigarh?",
  ];

  @override
  void dispose() {
    _scrollController.dispose();
    textEditingController.dispose();
    chatBotBloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A1A2E),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Color(0xFF16213E),
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Color(0xFFE94560)),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Adocities AI',
          style: GoogleFonts.orbitron(
            color: Color(0xFFE94560),
            fontWeight: FontWeight.bold,
            fontSize: 24, // Increased font size
          ),
        ),
      ),
      body: BlocConsumer<ChatBotBloc, ChatBotState>(
        bloc: chatBotBloc,
        listener: (context, state) {},
        builder: (context, state) {
          switch (state.runtimeType) {
            case ChatSuccessState:
              List<ChatMessageModel> messages =
                  (state as ChatSuccessState).messages;
              WidgetsBinding.instance.addPostFrameCallback((_) {
                _scrollController.animateTo(
                  _scrollController.position.maxScrollExtent,
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                );
              });
              return Column(
                children: [
                  Expanded(
                    child: messages.isEmpty
                        ? _buildEmptyStateMessage()
                        : ListView.builder(
                            controller: _scrollController,
                            itemCount: messages.length,
                            itemBuilder: (context, index) {
                              bool isUser = messages[index].role == 'user';
                              return Padding(
                                padding: EdgeInsets.symmetric(
                                    vertical: 8.0, horizontal: 16.0),
                                child: Align(
                                  alignment: isUser
                                      ? Alignment.centerRight
                                      : Alignment.centerLeft,
                                  child: Container(
                                    constraints: BoxConstraints(
                                        maxWidth:
                                            MediaQuery.of(context).size.width *
                                                0.75),
                                    padding: EdgeInsets.all(12),
                                    decoration: BoxDecoration(
                                      color: isUser
                                          ? Color(0xFF0F3460)
                                          : Color(0xFF16213E),
                                      borderRadius: BorderRadius.circular(20),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Color(0xFFE94560)
                                              .withOpacity(0.3),
                                          blurRadius: 5,
                                          offset: Offset(0, 3),
                                        ),
                                      ],
                                    ),
                                    child: Text(
                                      messages[index].parts.first.text,
                                      style: GoogleFonts.rajdhani(
                                        color: Colors.white,
                                        fontSize: 16,
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                  ),
                  if (chatBotBloc.generating)
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SizedBox(
                            height: 40,
                            width: 40,
                            child: Lottie.asset(
                                'assets/gif/hillquest_loader.json'),
                          ),
                          SizedBox(width: 10),
                          Text(
                            'AI is thinking...',
                            style: GoogleFonts.rajdhani(
                              color: Color(0xFFE94560),
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                        ],
                      ),
                    ),
                  // Smaller container for common questions
                  Container(
                    height: 40, // Reduced height
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: commonQuestions.length,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 4.0), // Reduced padding
                          child: ElevatedButton(
                            onPressed: () {
                              chatBotBloc.add(ChatGenerateNewTextMessageEvent(
                                  inputMessage: commonQuestions[index]));
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Color(0xFF0F3460),
                              shape: RoundedRectangleBorder(
                                borderRadius:
                                    BorderRadius.circular(15), // Smaller radius
                              ),
                              padding: EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 4), // Smaller padding
                            ),
                            child: Text(
                              commonQuestions[index],
                              style: GoogleFonts.rajdhani(
                                color: Colors.white,
                                fontSize: 12, // Smaller font size
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.all(12.0), // Reduced padding
                    decoration: BoxDecoration(
                      color: Color(0xFF16213E),
                      borderRadius: BorderRadius.vertical(
                          top: Radius.circular(20)), // Smaller radius
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: textEditingController,
                            style: GoogleFonts.rajdhani(
                                color: Colors.white,
                                fontSize: 14), // Smaller font size
                            decoration: InputDecoration(
                              hintText: 'Ask something...',
                              hintStyle: GoogleFonts.rajdhani(
                                  color: Colors.white54,
                                  fontSize: 14), // Smaller font size
                              border: OutlineInputBorder(
                                borderRadius:
                                    BorderRadius.circular(20), // Smaller radius
                                borderSide: BorderSide.none,
                              ),
                              filled: true,
                              fillColor: Color(0xFF0F3460),
                              contentPadding: EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 8), // Smaller padding
                              prefixIcon: Icon(Icons.chat_bubble_outline,
                                  color: Color(0xFFE94560),
                                  size: 20), // Smaller icon
                            ),
                          ),
                        ),
                        SizedBox(width: 8),
                        GestureDetector(
                          onTap: () {
                            if (textEditingController.text.isNotEmpty) {
                              String text = textEditingController.text;
                              textEditingController.clear();
                              chatBotBloc.add(ChatGenerateNewTextMessageEvent(
                                  inputMessage: text));
                            }
                          },
                          child: Container(
                            padding: EdgeInsets.all(8), // Smaller padding
                            decoration: BoxDecoration(
                              color: Color(0xFFE94560),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(Icons.send,
                                color: Colors.white, size: 20), // Smaller icon
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            default:
              return Center(
                child: Lottie.asset('assets/gif/hillquest_loader.json',
                    width: 100, height: 100),
              );
          }
        },
      ),
    );
  }

  Widget _buildEmptyStateMessage() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.lightbulb_outline,
            size: 60,
            color: Color(0xFFE94560),
          ),
          SizedBox(height: 20),
          Text(
            "Unlock the Power of AI!",
            style: GoogleFonts.orbitron(
              color: Color(0xFFE94560),
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40),
            child: Text(
              "Ask me anything about outdoor advertising in Chandigarh. I'm here to help you make informed decisions!",
              textAlign: TextAlign.center,
              style: GoogleFonts.rajdhani(
                color: Colors.white70,
                fontSize: 16,
                fontWeight: FontWeight.bold, // Added bold style
              ),
            ),
          ),
          SizedBox(height: 30),
          ElevatedButton(
            onPressed: () {
              chatBotBloc.add(ChatGenerateNewTextMessageEvent(
                  inputMessage:
                      "Tell me about outdoor advertising in Chandigarh"));
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Color(0xFF0F3460),
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            child: Text(
              "Start a Conversation",
              style: GoogleFonts.rajdhani(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
