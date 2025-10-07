import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/online_users_notifier.dart';
import '../viewmodels/providers.dart';
import 'widgets/user_tile.dart';

// Widget que consome o estado usando o pacote `provider`.
class ProviderView extends StatelessWidget {
  const ProviderView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Usamos o `Consumer` para "escutar" o Provider.
    // Apenas este widget e seus filhos serão reconstruídos em caso de mudança.
    return Consumer<OnlineUsersNotifier>(
      builder: (context, onlineUsers, child) {
        // Exibe uma lista de usuários.
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Lista de Usuários (Provider)',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: ListView.builder(
                itemCount: onlineUsers.users.length,
                itemBuilder: (context, index) {
                  final user = onlineUsers.users[index];
                  return UserTile(
                    user: user,
                    // Ao tocar no tile, chamamos o método do nosso Notifier.
                    onTap: () => onlineUsers.toggleStatus(user.id),
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }
}
