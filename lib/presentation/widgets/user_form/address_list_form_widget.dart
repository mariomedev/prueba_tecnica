import 'package:flutter/material.dart';
import 'package:prueba_tecnica/domain/entities/address_entity.dart';

class AddressListFormWidget extends StatelessWidget {
  final List<AddressEntity> direcciones;
  final Function(AddressEntity) onRemoveAddress;
  final VoidCallback onAddAddress;

  const AddressListFormWidget({
    super.key,
    required this.direcciones,
    required this.onRemoveAddress,
    required this.onAddAddress,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('Direcciones', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        ...direcciones.map(
          (d) => ListTile(
            title: Text(d.calle),
            subtitle: Text('${d.pais} • ${d.departamento} • ${d.municipio}'),
            trailing: IconButton(
              icon: const Icon(Icons.delete),
              onPressed: () => onRemoveAddress(d),
            ),
          ),
        ),
        const SizedBox(height: 8),
        ElevatedButton.icon(
          onPressed: onAddAddress,
          icon: const Icon(Icons.add_location),
          label: const Text('Agregar dirección'),
        ),
      ],
    );
  }
}
