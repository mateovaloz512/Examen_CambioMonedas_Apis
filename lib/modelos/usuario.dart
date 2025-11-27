class Usuario {
  final int id;
  final String usuario;
  final String nombre;
  final String clave;
  final bool activo;
  final String? foto;
  final List<String>? roles;

  Usuario({
    required this.id,
    required this.usuario,
    required this.nombre,
    required this.clave,
    required this.activo,
    this.foto,
    this.roles,
  });

  factory Usuario.fromJson(Map<String, dynamic> json) {
    return Usuario(
      id: json["id"],
      usuario: json["usuario"],
      nombre: json["nombre"],
      clave: json["clave"],
      activo: json["activo"],
      foto: json["foto"],
      roles: json["roles"] != null
          ? List<String>.from(json["roles"])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "usuario": usuario,
      "nombre": nombre,
      "clave": clave,
      "activo": activo,
      "foto": foto,
      "roles": roles,
    };
  }
}