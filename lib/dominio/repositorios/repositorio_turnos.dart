import '../entidades/turno.dart';

abstract class RepositorioTurnos {
  /// Obtiene todos los turnos
  Future<List<Turno>> obtenerTodos();

  /// Obtiene un turno por su ID
  Future<Turno?> obtenerPorId(String id);

  /// Obtiene turnos por estado
  Future<List<Turno>> obtenerPorEstado(EstadoTurno estado);

  /// Obtiene turnos de una mascota específica
  Future<List<Turno>> obtenerPorMascota(String mascotaId);

  /// Obtiene turnos de un veterinario específico
  Future<List<Turno>> obtenerPorVeterinario(String veterinario);

  /// Obtiene turnos para una fecha específica
  Future<List<Turno>> obtenerPorFecha(DateTime fecha);

  /// Obtiene turnos en un rango de fechas
  Future<List<Turno>> obtenerPorRangoFechas(
    DateTime fechaInicio,
    DateTime fechaFin,
  );

  /// Obtiene turnos de hoy
  Future<List<Turno>> obtenerTurnosDeHoy();

  /// Obtiene próximos turnos (ordenados por fecha)
  Future<List<Turno>> obtenerProximosTurnos(int limite);

  /// Obtiene turnos pendientes de confirmación
  Future<List<Turno>> obtenerTurnosPendientesConfirmacion();

  /// Obtiene turnos cancelados
  Future<List<Turno>> obtenerTurnosCancelados();

  /// Obtiene turnos completados
  Future<List<Turno>> obtenerTurnosCompletados();

  /// Verifica disponibilidad de horario para un veterinario
  Future<bool> verificarDisponibilidad(
    String veterinario,
    DateTime fechaHora,
    int duracionMinutos,
  );

  /// Obtiene horarios disponibles para un día específico
  Future<List<DateTime>> obtenerHorariosDisponibles(
    DateTime fecha,
    String veterinario,
    int duracionMinutos,
  );

  /// Guarda un nuevo turno
  Future<void> guardar(Turno turno);

  /// Actualiza un turno existente
  Future<void> actualizar(Turno turno);

  /// Confirma un turno
  Future<void> confirmar(String turnoId, DateTime fechaConfirmacion);

  /// Cancela un turno
  Future<void> cancelar(String turnoId, String motivo);

  /// Inicia un turno (cambia estado a en curso)
  Future<void> iniciar(String turnoId);

  /// Completa un turno
  Future<void> completar(
    String turnoId,
    String? diagnostico,
    String? tratamiento,
    double? costoAdicional,
  );

  /// Marca un turno como "no asistió"
  Future<void> marcarNoAsistio(String turnoId);

  /// Reprogramar un turno
  Future<void> reprogramar(String turnoId, DateTime nuevaFechaHora);

  /// Elimina un turno
  Future<void> eliminar(String id);

  /// Obtiene estadísticas de turnos por estado
  Future<Map<EstadoTurno, int>> obtenerEstadisticasPorEstado();

  /// Obtiene estadísticas de turnos por veterinario
  Future<Map<String, int>> obtenerEstadisticasPorVeterinario();

  /// Obtiene estadísticas de turnos por servicio
  Future<Map<String, int>> obtenerEstadisticasPorServicio();

  /// Obtiene el historial médico de una mascota (turnos completados)
  Future<List<Turno>> obtenerHistorialMedico(String mascotaId);

  /// Busca turnos por criterio múltiple
  Future<List<Turno>> buscar({
    String? mascotaId,
    String? veterinario,
    EstadoTurno? estado,
    DateTime? fechaInicio,
    DateTime? fechaFin,
    String? servicioId,
  });
}
