import 'package:flutter/material.dart';
import '../../core/models.dart';
import 'chat_repository.dart';

class ChatController extends ChangeNotifier {
  final ChatRepository _repository = ChatRepository();

  List<ChatMessage> _messages = [];
  bool _isLoading = false;
  String? _error;

  List<ChatMessage> get messages => _messages;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> initializeChat() async {
    _isLoading = true; 
    notifyListeners();
    
    try {
      final bool isApiOk = await _repository.health();

      if (isApiOk) {
        _messages.add(ChatMessage(
          content: "¡Hola! Soy el chatbot del restaurante Festivales. Puedes preguntarme sobre el menú, por ejemplo: ¿Cuáles son las opciones vegetarianas?",
          role: 'assistant',
        ));
      } else {
        _error = "No se pudo conectar con el servidor. Intenta de nuevo.";
      }
    } catch (e) {
      _error = "Error al inicializar el chat. ${e.toString()}";
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
  
  Future<void> sendMessage(String text) async {
    if (text.isEmpty) return;

    _messages.add(ChatMessage(content: text, role: 'user'));
    _isLoading = true; 
    _error = null;
    notifyListeners();

    try {
      final answer = await _repository.askQuestion(text, _messages);
      _messages.add(ChatMessage(content: answer, role: 'assistant'));
    } catch (e) {
      print(e); 
      _error = "Se perdió la conexión con el servidor. Intenta de nuevo."; 
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}