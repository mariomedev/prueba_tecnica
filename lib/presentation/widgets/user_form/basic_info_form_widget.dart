import 'package:flutter/material.dart';

class BasicInfoFormWidget extends StatelessWidget {
  final TextEditingController nombreCtl;
  final TextEditingController apellidoCtl;
  final DateTime? fechaNacimiento;
  final VoidCallback onPickDate;

  const BasicInfoFormWidget({
    super.key,
    required this.nombreCtl,
    required this.apellidoCtl,
    required this.fechaNacimiento,
    required this.onPickDate,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextFormField(
          controller: nombreCtl,
          decoration: const InputDecoration(labelText: 'Nombre'),
          validator: (v) => (v ?? '').trim().isEmpty ? 'Requerido' : null,
        ),
        const SizedBox(height: 12),
        TextFormField(
          controller: apellidoCtl,
          decoration: const InputDecoration(labelText: 'Apellido'),
          validator: (v) => (v ?? '').trim().isEmpty ? 'Requerido' : null,
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: Text(
                fechaNacimiento == null
                    ? 'Sin fecha seleccionada'
                    : 'Nacimiento: ${fechaNacimiento!.day}/${fechaNacimiento!.month}/${fechaNacimiento!.year}',
              ),
            ),
            TextButton(onPressed: onPickDate, child: const Text('Seleccionar')),
          ],
        ),
      ],
    );
  }
}
