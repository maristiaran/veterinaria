import 'package:flutter_bloc/flutter_bloc.dart';
import '../../dominio/entidades/mascota.dart';
import '../../dominio/repositorios/repositorio_mascotas.dart';
import 'mascotas_estado.dart';

class MascotasCubit extends Cubit<MascotasEstado> {
  final RepositorioMascotas _repositorioMascotas;
  List<Mascota> _mascotasOriginales = [];

  MascotasCubit({required RepositorioMascotas repositorioMascotas})
    : _repositorioMascotas = repositorioMascotas,
      super(MascotasInicial());

  /// Cargar todas las mascotas
  Future<void> cargarMascotas() async {
    try {
      emit(MascotasCargando());
      final mascotas = await _repositorioMascotas.obtenerTodas();
      _mascotasOriginales = mascotas;
      emit(MascotasCargadas(mascotas: mascotas, mascotasFiltradas: mascotas));
    } catch (e) {
      emit(MascotasError(mensaje: 'Error al cargar mascotas: ${e.toString()}'));
    }
  }

  /// Buscar mascotas por nombre
  Future<void> buscarPorNombre(String nombre) async {
    if (nombre.isEmpty) {
      if (state is MascotasCargadas) {
        final estadoActual = state as MascotasCargadas;
        emit(estadoActual.copyWith(mascotasFiltradas: _mascotasOriginales));
      }
      return;
    }

    try {
      final mascotasFiltradas = _mascotasOriginales
          .where(
            (mascota) =>
                mascota.nombre.toLowerCase().contains(nombre.toLowerCase()) ||
                (mascota.propietarioNombre?.toLowerCase().contains(
                      nombre.toLowerCase(),
                    ) ??
                    false),
          )
          .toList();

      if (state is MascotasCargadas) {
        final estadoActual = state as MascotasCargadas;
        emit(estadoActual.copyWith(mascotasFiltradas: mascotasFiltradas));
      }
    } catch (e) {
      emit(MascotasError(mensaje: 'Error al buscar mascotas: ${e.toString()}'));
    }
  }

  /// Filtrar por especie
  void filtrarPorEspecie(Especie? especie) {
    if (especie == null) {
      if (state is MascotasCargadas) {
        final estadoActual = state as MascotasCargadas;
        emit(estadoActual.copyWith(mascotasFiltradas: _mascotasOriginales));
      }
      return;
    }

    final mascotasFiltradas = _mascotasOriginales
        .where((mascota) => mascota.especie == especie)
        .toList();

    if (state is MascotasCargadas) {
      final estadoActual = state as MascotasCargadas;
      emit(estadoActual.copyWith(mascotasFiltradas: mascotasFiltradas));
    }
  }

  /// Seleccionar una mascota
  void seleccionarMascota(Mascota mascota) {
    print("Seleccionando mascota: ${mascota.nombre}");
    emit(MascotaSeleccionada(mascota: mascota));
  }

  /// Guardar nueva mascota
  Future<void> guardarMascota(Mascota mascota) async {
    print("Guardando mascota: ${mascota.nombre}");
    try {
      emit(MascotasCargando());
      await _repositorioMascotas.guardar(mascota);
      emit(
        MascotaGuardada(
          mascota: mascota,
          mensaje: 'Mascota ${mascota.nombre} guardada correctamente',
        ),
      );
      // Recargar la lista
      await cargarMascotas();
    } catch (e) {
      emit(MascotasError(mensaje: 'Error al guardar mascota: ${e.toString()}'));
    }
  }

  /// Actualizar mascota existente
  Future<void> actualizarMascota(Mascota mascota) async {
    try {
      emit(MascotasCargando());
      await _repositorioMascotas.actualizar(mascota);
      emit(
        MascotaActualizada(
          mascota: mascota,
          mensaje: 'Mascota ${mascota.nombre} actualizada correctamente',
        ),
      );
      // Recargar la lista
      await cargarMascotas();
    } catch (e) {
      emit(
        MascotasError(mensaje: 'Error al actualizar mascota: ${e.toString()}'),
      );
    }
  }

  /// Eliminar mascota
  Future<void> eliminarMascota(String id, String nombre) async {
    try {
      emit(MascotasCargando());
      await _repositorioMascotas.eliminar(id);
      emit(
        MascotaEliminada(mensaje: 'Mascota $nombre eliminada correctamente'),
      );
      // Recargar la lista
      await cargarMascotas();
    } catch (e) {
      emit(
        MascotasError(mensaje: 'Error al eliminar mascota: ${e.toString()}'),
      );
    }
  }

  /// Obtener mascota por ID
  Future<void> obtenerMascotaPorId(String id) async {
    try {
      emit(MascotasCargando());
      final mascota = await _repositorioMascotas.obtenerPorId(id);
      if (mascota != null) {
        emit(MascotaSeleccionada(mascota: mascota));
      } else {
        emit(MascotasError(mensaje: 'Mascota no encontrada'));
      }
    } catch (e) {
      emit(MascotasError(mensaje: 'Error al obtener mascota: ${e.toString()}'));
    }
  }

  /// Limpiar estado
  void limpiarEstado() {
    emit(MascotasInicial());
  }

  /// Volver al listado
  void volverAlListado() {
    if (_mascotasOriginales.isNotEmpty) {
      emit(
        MascotasCargadas(
          mascotas: _mascotasOriginales,
          mascotasFiltradas: _mascotasOriginales,
        ),
      );
    } else {
      cargarMascotas();
    }
  }
}
