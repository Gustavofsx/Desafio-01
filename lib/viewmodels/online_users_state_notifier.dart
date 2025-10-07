import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/user.dart';

// Para o Riverpod, usamos StateNotifier e StateNotifierProvider.
// StateNotifier é uma versão mais robusta e testável do ChangeNotifier.
class OnlineUsersStateNotifier extends StateNotifier<List<User>> {
  // O construtor inicializa o estado com a lista de usuários.
  OnlineUsersStateNotifier() : super([
    User(id: '1', name: 'Alice', isOnline: true),
    User(id: '2', name: 'Bob'),
    User(id: '3', name: 'Charlie', isOnline: true),
    User(id: '4', name: 'Diana'),
  ]);

  // Método para alternar o status.
  void toggleStatus(String userId) {
    // O estado no StateNotifier é imutável.
    // Primeiro, criamos uma nova lista a partir do estado atual.
    final newUsers = [...state];
    
    // Encontramos o índice do usuário a ser modificado.
    final userIndex = newUsers.indexWhere((user) => user.id == userId);
    
    // Invertemos o status do usuário na nova lista.
    newUsers[userIndex].isOnline = !newUsers[userIndex].isOnline;
    
    // Atribuímos a nova lista ao estado. Isso dispara a atualização do estado.
    state = newUsers;
  }

  // Método para filtrar usuários por nome
  List<User> filterUsers(String searchTerm) {
    if (searchTerm.isEmpty) {
      return state;
    }
    return state.where((user) => 
      user.name.toLowerCase().contains(searchTerm.toLowerCase())
    ).toList();
  }
}
