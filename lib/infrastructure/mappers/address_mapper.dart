import 'package:prueba_tecnica/domain/domain.dart';

class AddressMapper {
  static AddressEntity fromJson(Map<String, dynamic> json) {
    return AddressEntity(
      id: json['id'] as String,
      calle: json['calle'] as String,
      ciudad: json['ciudad'] as String,
      departamento: json['departamento'] as String? ?? '',
      municipio: json['municipio'] as String? ?? '',
      pais: json['pais'] as String,
      codigoPostal: json['codigoPostal'] as String,
    );
  }

  static Map<String, dynamic> toJson(AddressEntity address) => {
    'id': address.id,
    'calle': address.calle,
    'ciudad': address.ciudad,
    'departamento': address.departamento,
    'municipio': address.municipio,
    'pais': address.pais,
    'codigoPostal': address.codigoPostal,
  };

  static Map<String, dynamic> toDatabase(
    AddressEntity address,
    String userId,
  ) => {
    'id': address.id,
    'userId': userId,
    'calle': address.calle,
    'ciudad': address.ciudad,
    'departamento': address.departamento,
    'municipio': address.municipio,
    'pais': address.pais,
    'codigoPostal': address.codigoPostal,
  };
}
