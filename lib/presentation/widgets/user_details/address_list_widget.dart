import 'package:flutter/material.dart';
import 'package:prueba_tecnica/domain/entities/address_entity.dart';

class AddressListWidget extends StatelessWidget {
  final List<AddressEntity> addresses;

  const AddressListWidget({super.key, required this.addresses});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Direcciones', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        Expanded(
          child: ListView.builder(
            itemCount: addresses.length,
            itemBuilder: (context, index) {
              final address = addresses[index];
              return Card(
                child: ListTile(
                  title: Text(address.calle),
                  subtitle: Text(
                    '${address.pais} • ${address.departamento} • ${address.municipio}',
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
