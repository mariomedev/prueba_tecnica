import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import 'package:prueba_tecnica/domain/entities/address_entity.dart';

class AddressFormDialog extends StatelessWidget {
  final Function(AddressEntity) onSave;

  const AddressFormDialog({super.key, required this.onSave});

  @override
  Widget build(BuildContext context) {
    final calleCtl = TextEditingController();
    final paisCtl = TextEditingController();
    final departamentoCtl = TextEditingController();
    final municipioCtl = TextEditingController();
    final codigoCtl = TextEditingController();
    final uuid = const Uuid();

    return AlertDialog(
      title: const Text('Agregar dirección'),
      content: SingleChildScrollView(
        child: Column(
          children: [
            TextField(
              controller: calleCtl,
              decoration: const InputDecoration(labelText: 'Calle'),
            ),
            TextField(
              controller: paisCtl,
              decoration: const InputDecoration(labelText: 'País'),
            ),
            TextField(
              controller: departamentoCtl,
              decoration: const InputDecoration(labelText: 'Departamento'),
            ),
            TextField(
              controller: municipioCtl,
              decoration: const InputDecoration(labelText: 'Municipio'),
            ),
            TextField(
              controller: codigoCtl,
              decoration: const InputDecoration(labelText: 'Código postal'),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancelar'),
        ),
        ElevatedButton(
          onPressed: () {
            if (calleCtl.text.trim().isEmpty) return;
            final address = AddressEntity(
              id: uuid.v4(),
              calle: calleCtl.text.trim(),
              ciudad: departamentoCtl.text.trim(),
              departamento: departamentoCtl.text.trim(),
              municipio: municipioCtl.text.trim(),
              pais: paisCtl.text.trim(),
              codigoPostal: codigoCtl.text.trim(),
            );
            onSave(address);
            Navigator.pop(context);
          },
          child: const Text('Guardar'),
        ),
      ],
    );
  }
}
