import 'package:equatable/equatable.dart';
import '../../dominio/entidades/mascota.dart';

abstract class MascotasEstado extends Equatable {
  const MascotasEstado();

  @override
  List<Object?> get props => [];
}

class MascotasInicial extends MascotasEstado {}

class MascotasCargando extends MascotasEstado {}

class MascotasCargadas extends MascotasEstado {
  final List<Mascota> mascotas;
  final List<Mascota> mascotasFiltradas;

  const MascotasCargadas({
    required this.mascotas,
    required this.mascotasFiltradas,
  });

  @override
  List<Object?> get props => [mascotas, mascotasFiltradas];

  MascotasCargadas copyWith({
    List<Mascota>? mascotas,
    List<Mascota>? mascotasFiltradas,
  }) {
    return MascotasCargadas(
      mascotas: mascotas ?? this.mascotas,
      mascotasFiltradas: mascotasFiltradas ?? this.mascotasFiltradas,
    );
  }
}

class MascotaSeleccionada extends MascotasEstado {
  final Mascota mascota;

  const MascotaSeleccionada({required this.mascota});

  @override
  List<Object?> get props => [mascota];
}

class MascotaGuardada extends MascotasEstado {
  final Mascota mascota;
  final String mensaje;

  const MascotaGuardada({required this.mascota, required this.mensaje});

  @override
  List<Object?> get props => [mascota, mensaje];
}

class MascotaActualizada extends MascotasEstado {
  final Mascota mascota;
  final String mensaje;

  const MascotaActualizada({required this.mascota, required this.mensaje});

  @override
  List<Object?> get props => [mascota, mensaje];
}

class MascotaEliminada extends MascotasEstado {
  final String mensaje;

  const MascotaEliminada({required this.mensaje});

  @override
  List<Object?> get props => [mensaje];
}

class MascotasError extends MascotasEstado {
  final String mensaje;

  const MascotasError({required this.mensaje});

  @override
  List<Object?> get props => [mensaje];
}
