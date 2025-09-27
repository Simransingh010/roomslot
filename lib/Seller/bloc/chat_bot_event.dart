part of 'chat_bot_bloc.dart';

sealed class ChatBotEvent {}

class ChatGenerateNewTextMessageEvent extends ChatBotEvent {
  final String inputMessage;

  ChatGenerateNewTextMessageEvent({required this.inputMessage});
}
