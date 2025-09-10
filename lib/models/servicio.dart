import 'package:veterinaria/dominio/entidades/producto_o_servicio.dart';

enum TipoServicio {
  consulta,
  cirugia,
  vacunacion,
  desparasitacion,
  castracion,
  limpiezaDental,
  banoYPeluqueria,
  analisisClinico,
  rayosX,
  ecografia,
  hospitalizacion,
  otro,
}

class Servicio extends ProductoOServicio {
  final TipoServicio tipo;
  final int duracionEstimadaMinutos;
  final String? veterinarioRequerido;
  final List<String> equiposNecesarios;
  final String? observaciones;

  Servicio({
    required super.id,
    required super.nombre,
    required super.descripcion,
    required super.precio,
    required super.fechaCreacion,
    super.activo = true,
    required this.tipo,
    required this.duracionEstimadaMinutos,
    this.veterinarioRequerido,
    this.equiposNecesarios = const [],
    this.observaciones,
  });

  factory Servicio.fromJson(Map<String, dynamic> json) {
    return Servicio(
      id: json['id'],
      nombre: json['nombre'],
      descripcion: json['descripcion'],
      precio: json['precio'].toDouble(),
      fechaCreacion: DateTime.parse(json['fechaCreacion']),
      activo: json['activo'] ?? true,
      tipo: TipoServicio.values.firstWhere(
        (e) => e.name == json['tipo'],
        orElse: () => TipoServicio.otro,
      ),
      duracionEstimadaMinutos: json['duracionEstimadaMinutos'],
      veterinarioRequerido: json['veterinarioRequerido'],
      equiposNecesarios: List<String>.from(json['equiposNecesarios'] ?? []),
      observaciones: json['observaciones'],
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nombre': nombre,
      'descripcion': descripcion,
      'precio': precio,
      'fechaCreacion': fechaCreacion.toIso8601String(),
      'activo': activo,
      'tipo': tipo.name,
      'duracionEstimadaMinutos': duracionEstimadaMinutos,
      'veterinarioRequerido': veterinarioRequerido,
      'equiposNecesarios': equiposNecesarios,
      'observaciones': observaciones,
    };
  }

  Servicio copyWith({
    String? id,
    String? nombre,
    String? descripcion,
    double? precio,
    DateTime? fechaCreacion,
    bool? activo,
    TipoServicio? tipo,
    int? duracionEstimadaMinutos,
    String? veterinarioRequerido,
    List<String>? equiposNecesarios,
    String? observaciones,
  }) {
    return Servicio(
      id: id ?? this.id,
      nombre: nombre ?? this.nombre,
      descripcion: descripcion ?? this.descripcion,
      precio: precio ?? this.precio,
      fechaCreacion: fechaCreacion ?? this.fechaCreacion,
      activo: activo ?? this.activo,
      tipo: tipo ?? this.tipo,
      duracionEstimadaMinutos:
          duracionEstimadaMinutos ?? this.duracionEstimadaMinutos,
      veterinarioRequerido: veterinarioRequerido ?? this.veterinarioRequerido,
      equiposNecesarios: equiposNecesarios ?? this.equiposNecesarios,
      observaciones: observaciones ?? this.observaciones,
    );
  }

  Duration get duracionEstimada => Duration(minutes: duracionEstimadaMinutos);
}
