class AddressEntity {
  String id;
  String calle;
  String ciudad;
  String departamento;
  String municipio;
  String pais;
  String codigoPostal;

  AddressEntity({
    required this.id,
    required this.calle,
    required this.ciudad,
    required this.departamento,
    required this.municipio,
    required this.pais,
    required this.codigoPostal,
  });

  AddressEntity.empty()
    : id = '',
      calle = '',
      ciudad = '',
      departamento = '',
      municipio = '',
      pais = '',
      codigoPostal = '';
}
