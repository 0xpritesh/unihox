import '../models/message.dart';

class ChatbotService {
  static Message getBotResponse(String userMessage) {
    // Dummy bot response
    return Message(
      text: "You said: $userMessage",
      sender: "bot",
    );
  }
}
