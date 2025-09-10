import '../entidades/factura.dart';

abstract class RepositorioFacturas {
  /// Obtiene todas las facturas
  Future<List<Factura>> obtenerTodas();

  /// Obtiene una factura por su ID
  Future<Factura?> obtenerPorId(String id);

  /// Obtiene una factura por su número
  Future<Factura?> obtenerPorNumero(String numero);

  /// Obtiene facturas por estado
  Future<List<Factura>> obtenerPorEstado(EstadoFactura estado);

  /// Obtiene facturas de una mascota específica
  Future<List<Factura>> obtenerPorMascota(String mascotaId);

  /// Obtiene facturas de un cliente específico
  Future<List<Factura>> obtenerPorCliente(String clienteNombre);

  /// Obtiene facturas asociadas a un turno
  Future<List<Factura>> obtenerPorTurno(String turnoId);

  /// Obtiene facturas por fecha
  Future<List<Factura>> obtenerPorFecha(DateTime fecha);

  /// Obtiene facturas en un rango de fechas
  Future<List<Factura>> obtenerPorRangoFechas(
    DateTime fechaInicio,
    DateTime fechaFin,
  );

  /// Obtiene facturas pendientes de pago
  Future<List<Factura>> obtenerPendientesDePago();

  /// Obtiene facturas pagadas
  Future<List<Factura>> obtenerPagadas();

  /// Obtiene facturas vencidas
  Future<List<Factura>> obtenerVencidas();

  /// Obtiene facturas que vencen en los próximos días
  Future<List<Factura>> obtenerProximasAVencer(int dias);

  /// Obtiene facturas por método de pago
  Future<List<Factura>> obtenerPorMetodoPago(MetodoPago metodoPago);

  /// Obtiene facturas del día actual
  Future<List<Factura>> obtenerDelDia();

  /// Obtiene facturas del mes actual
  Future<List<Factura>> obtenerDelMes();

  /// Obtiene facturas por rango de montos
  Future<List<Factura>> obtenerPorRangoMontos(
    double montoMinimo,
    double montoMaximo,
  );

  /// Guarda una nueva factura
  Future<void> guardar(Factura factura);

  /// Actualiza una factura existente
  Future<void> actualizar(Factura factura);

  /// Marca una factura como pagada
  Future<void> marcarComoPagada(
    String facturaId,
    MetodoPago metodoPago,
    DateTime fechaPago,
  );

  /// Cancela una factura
  Future<void> cancelar(String facturaId, String motivo);

  /// Aplica un descuento general a una factura
  Future<void> aplicarDescuentoGeneral(
    String facturaId,
    double porcentajeDescuento,
  );

  /// Elimina una factura
  Future<void> eliminar(String id);

  /// Genera el próximo número de factura
  Future<String> generarProximoNumero();

  /// Obtiene el total de ventas por período
  Future<double> obtenerTotalVentas(DateTime fechaInicio, DateTime fechaFin);

  /// Obtiene el total de ventas del día
  Future<double> obtenerTotalVentasDelDia();

  /// Obtiene el total de ventas del mes
  Future<double> obtenerTotalVentasDelMes();

  /// Obtiene estadísticas de facturas por estado
  Future<Map<EstadoFactura, int>> obtenerEstadisticasPorEstado();

  /// Obtiene estadísticas de facturas por método de pago
  Future<Map<MetodoPago, int>> obtenerEstadisticasPorMetodoPago();

  /// Obtiene estadísticas de ventas por mes
  Future<Map<String, double>> obtenerVentasPorMes(int anio);

  /// Obtiene los clientes con más facturas
  Future<Map<String, int>> obtenerClientesConMasFacturas(int limite);

  /// Obtiene el promedio de facturación
  Future<double> obtenerPromedioFacturacion(
    DateTime fechaInicio,
    DateTime fechaFin,
  );

  /// Obtiene facturas con descuentos aplicados
  Future<List<Factura>> obtenerFacturasConDescuentos();

  /// Busca facturas por criterio múltiple
  Future<List<Factura>> buscar({
    String? numero,
    String? clienteNombre,
    String? mascotaId,
    EstadoFactura? estado,
    MetodoPago? metodoPago,
    DateTime? fechaInicio,
    DateTime? fechaFin,
    double? montoMinimo,
    double? montoMaximo,
  });
}
