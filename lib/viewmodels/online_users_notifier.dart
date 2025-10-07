import 'package:flutter/material.dart';
import '../models/user.dart';

// Esta classe é a nossa ViewModel (ou State Manager) para o Provider.
// Ela estende ChangeNotifier, um "emissor" de notificação de mudanças.
class OnlineUsersNotifier extends ChangeNotifier {
  // Lista privada de usuários. O underscore `_` indica que é privada.
  final List<User> _users = [
    User(id: '1', name: 'Alice', isOnline: true),
    User(id: '2', name: 'Bob'),
    User(id: '3', name: 'Charlie', isOnline: true),
    User(id: '4', name: 'Diana'),
  ];

  // Getter para expor a lista de forma segura (sem permitir modificações diretas).
  List<User> get users => _users;

  // Método para alternar o status online de um usuário.
  void toggleStatus(String userId) {
    // Procura o usuário na lista pelo ID.
    final user = _users.firstWhere((user) => user.id == userId);

    // Inverte o status de online.
    user.isOnline = !user.isOnline;

    // Notifica todos os "ouvintes" (widgets) que o estado mudou.
    notifyListeners();
  }
}
