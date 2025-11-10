import 'address_entity.dart';

class UserEntity {
  String id;
  String nombre;
  String apellido;
  DateTime fechaNacimiento;
  final List<AddressEntity> direcciones;

  UserEntity({
    required this.id,
    required this.nombre,
    required this.apellido,
    required this.fechaNacimiento,
    List<AddressEntity>? direcciones,
  }) : direcciones = direcciones ?? [];

  UserEntity.empty()
    : id = '',
      nombre = '',
      apellido = '',
      fechaNacimiento = DateTime(1970),
      direcciones = [];
}
