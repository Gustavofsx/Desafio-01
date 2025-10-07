import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../viewmodels/providers.dart';
import 'widgets/user_tile.dart';

// Widget que consome o estado usando o pacote `flutter_riverpod`.
class RiverpodView extends ConsumerStatefulWidget {
  const RiverpodView({Key? key}) : super(key: key);

  @override
  ConsumerState<RiverpodView> createState() => _RiverpodViewState();
}

class _RiverpodViewState extends ConsumerState<RiverpodView> {
  final TextEditingController _searchController = TextEditingController();
  String _searchTerm = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Usamos `ref.watch` para "escutar" o provider.
    // Isso fará com que o widget seja reconstruído quando o estado mudar.
    final users = ref.watch(onlineUsersNotifierProvider);
    
    // Filtra os usuários baseado no termo de busca
    final filteredUsers = _searchTerm.isEmpty 
        ? users 
        : users.where((user) => 
            user.name.toLowerCase().contains(_searchTerm.toLowerCase())
          ).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Lista de Usuários (Riverpod)',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        // Campo de busca
        TextField(
          controller: _searchController,
          decoration: const InputDecoration(
            hintText: 'Buscar usuário...',
            prefixIcon: Icon(Icons.search),
            border: OutlineInputBorder(),
          ),
          onChanged: (value) {
            setState(() {
              _searchTerm = value;
            });
          },
        ),
        const SizedBox(height: 10),
        Expanded(
          child: ListView.builder(
            itemCount: filteredUsers.length,
            itemBuilder: (context, index) {
              final user = filteredUsers[index];
              return UserTile(
                user: user,
                // Chamamos o método do notifier através de `ref.read`.
                // Usamos `read` aqui pois não precisamos que o widget seja reconstruído
                // apenas por causa do método.
                onTap: () => ref
                    .read(onlineUsersNotifierProvider.notifier)
                    .toggleStatus(user.id),
              );
            },
          ),
        ),
      ],
    );
  }
}
