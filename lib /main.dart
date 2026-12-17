import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'user.dart';

import 'home_page.dart';

// Providers
// Provider
// StateProvider
// StateNotifier & StateNotifierProvider
// ChangeNotifierProvider
// FutureProvider
// StreamProvider

// tuple
// freezed
// riverpod_generator

// final userProvider = StateNotifierProvider<UserNotifier, User>((ref) => UserNotifier());
// final userChangeNotifierProvider = ChangeNotifierProvider((ref) => UserNotifierChange());

final fetchUserProvider =
    FutureProvider.autoDispose.family((ref, String userId) {
  ref.keepAlive();
  ref.onAddListener(() {});
  final userRepository = ref.watch(userRepositoryProvider);
  return userRepository.fetchUserData(userId);
});

final streamProvider = StreamProvider((ref) {
  return Stream.periodic(
      const Duration(seconds: 1), ((computationCount) => computationCount));
}); // StreamProvider

void main() {
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Flutter Riverpod',
      home: MyHomePage(),
    );
  }
}
