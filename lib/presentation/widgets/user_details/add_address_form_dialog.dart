import 'package:flutter/material.dart';

class AddAddressFormDialog extends StatelessWidget {
  final TextEditingController calleCtl;
  final TextEditingController paisCtl;
  final TextEditingController departamentoCtl;
  final TextEditingController municipioCtl;
  final TextEditingController codigoCtl;

  const AddAddressFormDialog({
    super.key,
    required this.calleCtl,
    required this.paisCtl,
    required this.departamentoCtl,
    required this.municipioCtl,
    required this.codigoCtl,
  });

  @override
  Widget build(BuildContext context) {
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
          onPressed: () => Navigator.pop(context, false),
          child: const Text('Cancelar'),
        ),
        ElevatedButton(
          onPressed: () => Navigator.pop(context, true),
          child: const Text('Guardar'),
        ),
      ],
    );
  }
}
