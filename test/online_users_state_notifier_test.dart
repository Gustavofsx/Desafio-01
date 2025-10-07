import 'package:flutter_test/flutter_test.dart';
import 'package:simulador_status_online/models/user.dart';
import 'package:simulador_status_online/viewmodels/online_users_state_notifier.dart';

void main() {
  group('OnlineUsersStateNotifier', () {
    late OnlineUsersStateNotifier notifier;

    setUp(() {
      notifier = OnlineUsersStateNotifier();
    });

    test('deve inicializar com usuários padrão', () {
      expect(notifier.state.length, 4);
      expect(notifier.state[0].name, 'Alice');
      expect(notifier.state[0].isOnline, true);
      expect(notifier.state[1].name, 'Bob');
      expect(notifier.state[1].isOnline, false);
    });

    test('deve alternar status de usuário corretamente', () {
      // Alice está online inicialmente
      expect(notifier.state[0].isOnline, true);
      
      // Alterna o status da Alice
      notifier.toggleStatus('1');
      
      // Alice deve estar offline agora
      expect(notifier.state[0].isOnline, false);
      
      // Alterna novamente
      notifier.toggleStatus('1');
      
      // Alice deve estar online novamente
      expect(notifier.state[0].isOnline, true);
    });

    test('deve filtrar usuários por nome corretamente', () {
      // Busca por "Alice"
      final aliceResults = notifier.filterUsers('Alice');
      expect(aliceResults.length, 1);
      expect(aliceResults[0].name, 'Alice');

      // Busca por "a" (case insensitive)
      final aResults = notifier.filterUsers('a');
      expect(aResults.length, 2); // Alice e Diana
      expect(aResults.any((user) => user.name == 'Alice'), true);
      expect(aResults.any((user) => user.name == 'Diana'), true);

      // Busca por "charlie" (case insensitive)
      final charlieResults = notifier.filterUsers('charlie');
      expect(charlieResults.length, 1);
      expect(charlieResults[0].name, 'Charlie');

      // Busca vazia deve retornar todos os usuários
      final allResults = notifier.filterUsers('');
      expect(allResults.length, 4);

      // Busca por termo inexistente
      final noResults = notifier.filterUsers('xyz');
      expect(noResults.length, 0);
    });

    test('deve manter estado imutável ao filtrar', () {
      final originalState = notifier.state;
      final filteredUsers = notifier.filterUsers('Alice');
      
      // O estado original não deve ser modificado
      expect(notifier.state, originalState);
      expect(notifier.state.length, 4);
      
      // Apenas a lista filtrada deve ter 1 usuário
      expect(filteredUsers.length, 1);
    });
  });
}
