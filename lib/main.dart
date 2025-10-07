import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:provider/provider.dart';
import 'viewmodels/online_users_notifier.dart';
import 'views/home_screen.dart';

// Widget principal que contém toda a nossa aplicação.
void main() {
  runApp(
    // Envolve a aplicação com ProviderScope para usar Riverpod.
    // É uma boa prática usar ProviderScope mesmo que você use Providers.
    const ProviderScope(
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        // Provider para o Provider package
        ChangeNotifierProvider(create: (_) => OnlineUsersNotifier()),
      ],
      child: MaterialApp(
        title: 'Status Online',
        theme: ThemeData(primarySwatch: Colors.indigo),
        home: const HomeScreen(),
      ),
    );
  }
}
