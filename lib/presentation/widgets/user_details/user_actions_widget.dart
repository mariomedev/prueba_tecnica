import 'package:flutter/material.dart';
import 'package:prueba_tecnica/domain/entities/user_entity.dart';
import '../../screens/user_form_screen.dart';

class UserActionsWidget extends StatelessWidget {
  final UserEntity user;
  final VoidCallback onAddAddress;

  const UserActionsWidget({
    super.key,
    required this.user,
    required this.onAddAddress,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        ElevatedButton.icon(
          onPressed: onAddAddress,
          icon: const Icon(Icons.add_location),
          label: const Text('Agregar dirección'),
        ),
        const SizedBox(width: 12),
        ElevatedButton.icon(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => UserFormForEditWrapper(user: user),
              ),
            );
          },
          icon: const Icon(Icons.edit),
          label: const Text('Editar usuario'),
        ),
      ],
    );
  }
}

class UserFormForEditWrapper extends StatelessWidget {
  final UserEntity user;
  const UserFormForEditWrapper({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return UserFormScreen(initialUser: user);
  }
}
