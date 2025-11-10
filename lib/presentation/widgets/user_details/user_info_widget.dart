import 'package:flutter/material.dart';
import 'package:prueba_tecnica/domain/entities/user_entity.dart';

class UserInfoWidget extends StatelessWidget {
  final UserEntity user;

  const UserInfoWidget({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '${user.nombre} ${user.apellido}',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: 8),
        Text(
          'Fecha Nac: ${user.fechaNacimiento.day}/${user.fechaNacimiento.month}/${user.fechaNacimiento.year}',
        ),
      ],
    );
  }
}
