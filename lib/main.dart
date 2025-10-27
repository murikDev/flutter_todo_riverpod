import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_study/screens/todo_screen.dart';
import 'package:riverpod_study/state_notifier_provider/todo_pro_screen.dart';

void main() {
  runApp(
     const ProviderScope(child: MyApp())
  );
}

final isDarkMode = StateProvider<bool>(
        (ref) => false
);

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = ref.watch(isDarkMode);
    return MaterialApp(
      title: 'Flutter Demo',
      theme: isDark ? ThemeData.dark() : ThemeData.light(),
      home: const TodoScreen(),
    );
  }
}
