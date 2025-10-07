import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'online_users_notifier.dart';
import 'online_users_state_notifier.dart';

// O provider que irá fornecer a nossa ViewModel (OnlineUsersNotifier) para a árvore de widgets.
// Ele é colocado no topo da árvore.
final onlineUsersProvider = ChangeNotifierProvider((ref) => OnlineUsersNotifier());

// O provider do Riverpod. Ele irá fornecer a instância do nosso StateNotifier.
// O tipo `List<User>` é a forma de indicar o tipo do estado que será compartilhado.
final onlineUsersNotifierProvider = StateNotifierProvider<OnlineUsersStateNotifier, List<User>>(
  (ref) => OnlineUsersStateNotifier(),
);
