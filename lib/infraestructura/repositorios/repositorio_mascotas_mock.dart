import '../../dominio/entidades/mascota.dart';
import '../../dominio/repositorios/repositorio_mascotas.dart';

class RepositorioMascotasMock implements RepositorioMascotas {
  final List<Mascota> _mascotas = [
    Mascota(
      id: '1',
      nombre: 'Bobby',
      especie: Especie.perro,
      raza: 'Golden Retriever',
      fechaNacimiento: DateTime(2020, 5, 15),
      sexo: Sexo.macho,
      peso: 25.5,
      color: 'Dorado',
      propietarioNombre: 'Juan Pérez',
      propietarioTelefono: '123-456-7890',
      propietarioEmail: 'juan@email.com',
      castrado: true,
      fechaRegistro: DateTime.now().subtract(const Duration(days: 365)),
    ),
    Mascota(
      id: '2',
      nombre: 'Mimi',
      especie: Especie.gato,
      raza: 'Persa',
      fechaNacimiento: DateTime(2021, 8, 20),
      sexo: Sexo.hembra,
      peso: 4.2,
      color: 'Blanco',
      propietarioNombre: 'María García',
      propietarioTelefono: '987-654-3210',
      propietarioEmail: 'maria@email.com',
      castrado: false,
      fechaRegistro: DateTime.now().subtract(const Duration(days: 200)),
    ),
    Mascota(
      id: '3',
      nombre: 'Rex',
      especie: Especie.perro,
      raza: 'Pastor Alemán',
      fechaNacimiento: DateTime(2019, 3, 10),
      sexo: Sexo.macho,
      peso: 35.0,
      color: 'Negro y marrón',
      propietarioNombre: 'Carlos López',
      propietarioTelefono: '555-123-4567',
      propietarioEmail: 'carlos@email.com',
      castrado: true,
      fechaRegistro: DateTime.now().subtract(const Duration(days: 500)),
    ),
  ];

  @override
  Future<List<Mascota>> obtenerTodas() async {
    await Future.delayed(const Duration(milliseconds: 500)); // Simular latencia
    return _mascotas.where((m) => m.activo).toList();
  }

  @override
  Future<Mascota?> obtenerPorId(String id) async {
    await Future.delayed(const Duration(milliseconds: 200));
    try {
      return _mascotas.firstWhere((m) => m.id == id && m.activo);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<List<Mascota>> buscarPorPropietario(String nombrePropietario) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _mascotas
        .where(
          (m) =>
              m.activo &&
              m.propietarioNombre != null &&
              m.propietarioNombre!.toLowerCase().contains(
                nombrePropietario.toLowerCase(),
              ),
        )
        .toList();
  }

  @override
  Future<List<Mascota>> buscarPorNombre(String nombre) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _mascotas
        .where(
          (m) =>
              m.activo && m.nombre.toLowerCase().contains(nombre.toLowerCase()),
        )
        .toList();
  }

  @override
  Future<List<Mascota>> buscarPorEspecie(Especie especie) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _mascotas.where((m) => m.activo && m.especie == especie).toList();
  }

  @override
  Future<Mascota?> obtenerPorChip(String numeroChip) async {
    await Future.delayed(const Duration(milliseconds: 200));
    try {
      return _mascotas.firstWhere(
        (m) => m.activo && m.numeroChip == numeroChip,
      );
    } catch (e) {
      return null;
    }
  }

  @override
  Future<void> guardar(Mascota mascota) async {
    await Future.delayed(const Duration(milliseconds: 500));
    _mascotas.add(mascota);
  }

  @override
  Future<void> actualizar(Mascota mascota) async {
    await Future.delayed(const Duration(milliseconds: 500));
    final index = _mascotas.indexWhere((m) => m.id == mascota.id);
    if (index != -1) {
      _mascotas[index] = mascota;
    }
  }

  @override
  Future<void> eliminar(String id) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final index = _mascotas.indexWhere((m) => m.id == id);
    if (index != -1) {
      _mascotas[index] = _mascotas[index].copyWith(activo: false);
    }
  }

  @override
  Future<void> eliminarPermanente(String id) async {
    await Future.delayed(const Duration(milliseconds: 300));
    _mascotas.removeWhere((m) => m.id == id);
  }

  @override
  Future<List<Mascota>> obtenerMascotasParaVacunacion() async {
    await Future.delayed(const Duration(milliseconds: 400));
    // Simular mascotas que necesitan vacunas
    return _mascotas.where((m) => m.activo && m.vacunas.isEmpty).toList();
  }

  @override
  Future<List<Mascota>> buscarPorEdad(int edadMinima, int edadMaxima) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _mascotas
        .where(
          (m) =>
              m.activo &&
              m.edadEnAnios >= edadMinima &&
              m.edadEnAnios <= edadMaxima,
        )
        .toList();
  }

  @override
  Future<Map<Especie, int>> obtenerEstadisticasPorEspecie() async {
    await Future.delayed(const Duration(milliseconds: 400));
    final estadisticas = <Especie, int>{};

    for (final mascota in _mascotas.where((m) => m.activo)) {
      estadisticas[mascota.especie] = (estadisticas[mascota.especie] ?? 0) + 1;
    }

    return estadisticas;
  }
}
