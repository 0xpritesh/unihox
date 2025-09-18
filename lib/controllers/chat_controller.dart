import 'package:get/get.dart';
import '../models/message.dart';
import '../services/chatbot_service.dart';

class ChatController extends GetxController {
  var messages = <Message>[].obs;

  void sendMessage(String text) {
    final userMessage = Message(text: text, sender: "user");
    messages.add(userMessage);

    final botResponse = ChatbotService.getBotResponse(text);
    messages.add(botResponse);
  }
}
