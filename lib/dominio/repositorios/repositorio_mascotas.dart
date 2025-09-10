import '../entidades/mascota.dart';

abstract class RepositorioMascotas {
  /// Obtiene todas las mascotas activas
  Future<List<Mascota>> obtenerTodas();

  /// Obtiene una mascota por su ID
  Future<Mascota?> obtenerPorId(String id);

  /// Busca mascotas por nombre del propietario
  Future<List<Mascota>> buscarPorPropietario(String nombrePropietario);

  /// Busca mascotas por nombre de la mascota
  Future<List<Mascota>> buscarPorNombre(String nombre);

  /// Busca mascotas por especie
  Future<List<Mascota>> buscarPorEspecie(Especie especie);

  /// Obtiene mascotas por número de chip
  Future<Mascota?> obtenerPorChip(String numeroChip);

  /// Guarda una nueva mascota
  Future<void> guardar(Mascota mascota);

  /// Actualiza una mascota existente
  Future<void> actualizar(Mascota mascota);

  /// Elimina una mascota (soft delete - marca como inactiva)
  Future<void> eliminar(String id);

  /// Elimina permanentemente una mascota
  Future<void> eliminarPermanente(String id);

  /// Obtiene mascotas que necesitan vacunas próximas
  Future<List<Mascota>> obtenerMascotasParaVacunacion();

  /// Obtiene mascotas por rango de edad
  Future<List<Mascota>> buscarPorEdad(int edadMinima, int edadMaxima);

  /// Obtiene estadísticas de mascotas por especie
  Future<Map<Especie, int>> obtenerEstadisticasPorEspecie();
}
