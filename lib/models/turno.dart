import 'mascota.dart';
import '../../models/servicio.dart';

enum EstadoTurno {
  programado,
  confirmado,
  enCurso,
  completado,
  cancelado,
  noAsistio,
}

class Turno {
  final String id;
  final String mascotaId;
  final Mascota? mascota;
  final String servicioId;
  final Servicio? servicio;
  final DateTime fechaHora;
  final EstadoTurno estado;
  final String? veterinario;
  final String? observaciones;
  final String? motivoConsulta;
  final DateTime fechaCreacion;
  final DateTime? fechaConfirmacion;
  final DateTime? fechaFinalizacion;
  final String? diagnostico;
  final String? tratamiento;
  final double? costoAdicional;

  Turno({
    required this.id,
    required this.mascotaId,
    this.mascota,
    required this.servicioId,
    this.servicio,
    required this.fechaHora,
    required this.estado,
    this.veterinario,
    this.observaciones,
    this.motivoConsulta,
    required this.fechaCreacion,
    this.fechaConfirmacion,
    this.fechaFinalizacion,
    this.diagnostico,
    this.tratamiento,
    this.costoAdicional,
  });

  factory Turno.fromJson(Map<String, dynamic> json) {
    return Turno(
      id: json['id'],
      mascotaId: json['mascotaId'],
      mascota: json['mascota'] != null
          ? Mascota.fromJson(json['mascota'])
          : null,
      servicioId: json['servicioId'],
      servicio: json['servicio'] != null
          ? Servicio.fromJson(json['servicio'])
          : null,
      fechaHora: DateTime.parse(json['fechaHora']),
      estado: EstadoTurno.values.firstWhere(
        (e) => e.name == json['estado'],
        orElse: () => EstadoTurno.programado,
      ),
      veterinario: json['veterinario'],
      observaciones: json['observaciones'],
      motivoConsulta: json['motivoConsulta'],
      fechaCreacion: DateTime.parse(json['fechaCreacion']),
      fechaConfirmacion: json['fechaConfirmacion'] != null
          ? DateTime.parse(json['fechaConfirmacion'])
          : null,
      fechaFinalizacion: json['fechaFinalizacion'] != null
          ? DateTime.parse(json['fechaFinalizacion'])
          : null,
      diagnostico: json['diagnostico'],
      tratamiento: json['tratamiento'],
      costoAdicional: json['costoAdicional']?.toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'mascotaId': mascotaId,
      'mascota': mascota?.toJson(),
      'servicioId': servicioId,
      'servicio': servicio?.toJson(),
      'fechaHora': fechaHora.toIso8601String(),
      'estado': estado.name,
      'veterinario': veterinario,
      'observaciones': observaciones,
      'motivoConsulta': motivoConsulta,
      'fechaCreacion': fechaCreacion.toIso8601String(),
      'fechaConfirmacion': fechaConfirmacion?.toIso8601String(),
      'fechaFinalizacion': fechaFinalizacion?.toIso8601String(),
      'diagnostico': diagnostico,
      'tratamiento': tratamiento,
      'costoAdicional': costoAdicional,
    };
  }

  Turno copyWith({
    String? id,
    String? mascotaId,
    Mascota? mascota,
    String? servicioId,
    Servicio? servicio,
    DateTime? fechaHora,
    EstadoTurno? estado,
    String? veterinario,
    String? observaciones,
    String? motivoConsulta,
    DateTime? fechaCreacion,
    DateTime? fechaConfirmacion,
    DateTime? fechaFinalizacion,
    String? diagnostico,
    String? tratamiento,
    double? costoAdicional,
  }) {
    return Turno(
      id: id ?? this.id,
      mascotaId: mascotaId ?? this.mascotaId,
      mascota: mascota ?? this.mascota,
      servicioId: servicioId ?? this.servicioId,
      servicio: servicio ?? this.servicio,
      fechaHora: fechaHora ?? this.fechaHora,
      estado: estado ?? this.estado,
      veterinario: veterinario ?? this.veterinario,
      observaciones: observaciones ?? this.observaciones,
      motivoConsulta: motivoConsulta ?? this.motivoConsulta,
      fechaCreacion: fechaCreacion ?? this.fechaCreacion,
      fechaConfirmacion: fechaConfirmacion ?? this.fechaConfirmacion,
      fechaFinalizacion: fechaFinalizacion ?? this.fechaFinalizacion,
      diagnostico: diagnostico ?? this.diagnostico,
      tratamiento: tratamiento ?? this.tratamiento,
      costoAdicional: costoAdicional ?? this.costoAdicional,
    );
  }

  bool get esPasado => fechaHora.isBefore(DateTime.now());
  bool get esHoy {
    final now = DateTime.now();
    return fechaHora.year == now.year &&
        fechaHora.month == now.month &&
        fechaHora.day == now.day;
  }

  bool get puedeSerCancelado =>
      estado == EstadoTurno.programado || estado == EstadoTurno.confirmado;

  Duration? get duracionReal {
    if (fechaFinalizacion != null && fechaConfirmacion != null) {
      return fechaFinalizacion!.difference(fechaConfirmacion!);
    }
    return null;
  }

  double get costoTotal {
    final precioServicio = servicio?.precio ?? 0.0;
    final adicional = costoAdicional ?? 0.0;
    return precioServicio + adicional;
  }

  @override
  String toString() {
    return 'Turno{id: $id, mascota: ${mascota?.nombre}, fechaHora: $fechaHora, estado: $estado}';
  }
}
