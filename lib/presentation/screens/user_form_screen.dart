import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:prueba_tecnica/presentation/presentation.dart';
import 'package:uuid/uuid.dart';
import 'package:prueba_tecnica/domain/domain.dart';

class UserFormScreen extends ConsumerStatefulWidget {
  final UserEntity? initialUser;
  const UserFormScreen({super.key, this.initialUser});

  @override
  ConsumerState<UserFormScreen> createState() => _UserFormScreenState();
}

class _UserFormScreenState extends ConsumerState<UserFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nombreCtl = TextEditingController();
  final _apellidoCtl = TextEditingController();
  DateTime? _fechaNacimiento;
  final List<AddressEntity> _direcciones = [];
  final _uuid = const Uuid();

  @override
  void initState() {
    super.initState();
    final u = widget.initialUser;
    if (u != null) {
      _nombreCtl.text = u.nombre;
      _apellidoCtl.text = u.apellido;
      _fechaNacimiento = u.fechaNacimiento;
      _direcciones.addAll(u.direcciones);
    }
  }

  @override
  void dispose() {
    _nombreCtl.dispose();
    _apellidoCtl.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _fechaNacimiento ?? DateTime(1990),
      firstDate: DateTime(1900),
      lastDate: DateTime(now.year, now.month, now.day),
    );
    if (picked != null) setState(() => _fechaNacimiento = picked);
  }

  Future<void> _addAddressDialog() async {
    await showDialog(
      context: context,
      builder: (context) => AddressFormDialog(
        onSave: (address) {
          setState(() => _direcciones.add(address));
        },
      ),
    );
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    if (_fechaNacimiento == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Selecciona fecha de nacimiento')),
      );
      return;
    }

    final id = widget.initialUser?.id ?? _uuid.v4();
    final user = UserEntity(
      id: id,
      nombre: _nombreCtl.text.trim(),
      apellido: _apellidoCtl.text.trim(),
      fechaNacimiento: _fechaNacimiento!,
      direcciones: List.from(_direcciones),
    );

    final notifier = ref.read(userListProvider.notifier);
    if (widget.initialUser == null) {
      await notifier.createUser(user);
    } else {
      await notifier.updateUser(user);
    }

    if (context.mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.initialUser == null ? 'Crear usuario' : 'Editar usuario',
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                BasicInfoFormWidget(
                  nombreCtl: _nombreCtl,
                  apellidoCtl: _apellidoCtl,
                  fechaNacimiento: _fechaNacimiento,
                  onPickDate: _pickDate,
                ),
                const SizedBox(height: 16),
                AddressListFormWidget(
                  direcciones: _direcciones,
                  onRemoveAddress: (address) {
                    setState(() => _direcciones.remove(address));
                  },
                  onAddAddress: _addAddressDialog,
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: _submit,
                  child: const Text('Guardar usuario'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
