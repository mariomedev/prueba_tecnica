import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import 'package:prueba_tecnica/domain/domain.dart';
import 'package:prueba_tecnica/presentation/presentation.dart';

class UserDetailsScreen extends ConsumerWidget {
  final String userId;
  const UserDetailsScreen({super.key, required this.userId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('Usuario')),
      body: FutureBuilder<UserEntity?>(
        future: ref.read(userListProvider.notifier).getUserById(userId),
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          final user = snapshot.data;
          if (user == null) {
            return const Center(child: Text('Usuario no encontrado'));
          }

          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                UserInfoWidget(user: user),
                const SizedBox(height: 16),
                Expanded(child: AddressListWidget(addresses: user.direcciones)),
                UserActionsWidget(
                  user: user,
                  onAddAddress: () => _addAddress(context, ref, user),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Future<void> _addAddress(
    BuildContext context,
    WidgetRef ref,
    UserEntity user,
  ) async {
    final uuid = const Uuid();
    final calleCtl = TextEditingController();
    final paisCtl = TextEditingController();
    final departamentoCtl = TextEditingController();
    final municipioCtl = TextEditingController();
    final codigoCtl = TextEditingController();

    final saved = await showDialog<bool>(
      context: context,
      builder: (context) => AddAddressFormDialog(
        calleCtl: calleCtl,
        paisCtl: paisCtl,
        departamentoCtl: departamentoCtl,
        municipioCtl: municipioCtl,
        codigoCtl: codigoCtl,
      ),
    );

    if (saved == true) {
      final newAddress = AddressEntity(
        id: uuid.v4(),
        calle: calleCtl.text.trim(),
        ciudad: departamentoCtl.text.trim(),
        departamento: departamentoCtl.text.trim(),
        municipio: municipioCtl.text.trim(),
        pais: paisCtl.text.trim(),
        codigoPostal: codigoCtl.text.trim(),
      );

      final updated = UserEntity(
        id: user.id,
        nombre: user.nombre,
        apellido: user.apellido,
        fechaNacimiento: user.fechaNacimiento,
        direcciones: [...user.direcciones, newAddress],
      );

      await ref.read(userListProvider.notifier).updateUser(updated);

      if (context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Dirección agregada')));
      }
    }
  }
}

// Moved to user_actions_widget.dart
