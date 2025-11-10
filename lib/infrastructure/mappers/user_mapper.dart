import 'package:prueba_tecnica/domain/domain.dart';
import 'package:prueba_tecnica/infrastructure/infrastructure.dart';

class UserMapper {
  static UserEntity fromJson(Map<String, dynamic> json) {
    final List<dynamic> direccionesList = json['direcciones'] as List<dynamic>;
    final List<AddressEntity> direcciones = direccionesList
        .map((e) => AddressMapper.fromJson(e as Map<String, dynamic>))
        .toList();

    return UserEntity(
      id: json['id'] as String,
      nombre: json['nombre'] as String,
      apellido: json['apellido'] as String,
      fechaNacimiento: DateTime.parse(json['fechaNacimiento'] as String),
      direcciones: direcciones,
    );
  }

  static Map<String, dynamic> toJson(UserEntity user) => {
    'id': user.id,
    'nombre': user.nombre,
    'apellido': user.apellido,
    'fechaNacimiento': user.fechaNacimiento.toIso8601String(),
    'direcciones': user.direcciones.map(AddressMapper.toJson).toList(),
  };

  static Map<String, dynamic> toDatabase(UserEntity user) => {
    'id': user.id,
    'nombre': user.nombre,
    'apellido': user.apellido,
    'fechaNacimiento': user.fechaNacimiento.toIso8601String(),
  };
}
