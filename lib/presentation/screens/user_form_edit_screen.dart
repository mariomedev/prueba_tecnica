import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:prueba_tecnica/domain/domain.dart';
import 'package:prueba_tecnica/presentation/presentation.dart';

class UserFormEditScreen extends ConsumerWidget {
  final String userId;
  const UserFormEditScreen({super.key, required this.userId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return FutureBuilder<UserEntity?>(
      future: ref.read(userListProvider.notifier).getUserById(userId),
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        final user = snapshot.data;
        if (user == null) {
          return Scaffold(
            appBar: AppBar(title: const Text('Editar usuario')),
            body: const Center(child: Text('Usuario no encontrado')),
          );
        }
        return UserFormScreen(initialUser: user);
      },
    );
  }
}
