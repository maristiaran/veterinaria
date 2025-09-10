import '../entidades/producto_o_servicio.dart';
import '../entidades/producto.dart';
import '../entidades/servicio.dart';

abstract class RepositorioProductosYServicios {
  /// Obtiene todos los productos activos
  Future<List<Producto>> obtenerTodosLosProductos();

  /// Obtiene todos los servicios activos
  Future<List<Servicio>> obtenerTodosLosServicios();

  /// Obtiene todos los productos y servicios activos
  Future<List<ProductoOServicio>> obtenerTodos();

  /// Obtiene un producto por su ID
  Future<Producto?> obtenerProductoPorId(String id);

  /// Obtiene un servicio por su ID
  Future<Servicio?> obtenerServicioPorId(String id);

  /// Obtiene un producto o servicio por su ID
  Future<ProductoOServicio?> obtenerPorId(String id);

  /// Busca productos por código
  Future<Producto?> obtenerProductoPorCodigo(String codigo);

  /// Busca productos por nombre
  Future<List<Producto>> buscarProductosPorNombre(String nombre);

  /// Busca servicios por nombre
  Future<List<Servicio>> buscarServiciosPorNombre(String nombre);

  /// Busca productos por categoría
  Future<List<Producto>> obtenerProductosPorCategoria(String categoria);

  /// Busca servicios por tipo
  Future<List<Servicio>> obtenerServiciosPorTipo(TipoServicio tipo);

  /// Obtiene productos con stock bajo
  Future<List<Producto>> obtenerProductosConStockBajo();

  /// Obtiene productos vencidos o próximos a vencer
  Future<List<Producto>> obtenerProductosProximosAVencer(int diasAnticipacion);

  /// Obtiene productos vencidos
  Future<List<Producto>> obtenerProductosVencidos();

  /// Guarda un nuevo producto
  Future<void> guardarProducto(Producto producto);

  /// Guarda un nuevo servicio
  Future<void> guardarServicio(Servicio servicio);

  /// Actualiza un producto existente
  Future<void> actualizarProducto(Producto producto);

  /// Actualiza un servicio existente
  Future<void> actualizarServicio(Servicio servicio);

  /// Actualiza el stock de un producto
  Future<void> actualizarStock(String productoId, int nuevoStock);

  /// Reduce el stock de un producto
  Future<void> reducirStock(String productoId, int cantidad);

  /// Elimina un producto (soft delete)
  Future<void> eliminarProducto(String id);

  /// Elimina un servicio (soft delete)
  Future<void> eliminarServicio(String id);

  /// Obtiene estadísticas de productos por categoría
  Future<Map<String, int>> obtenerEstadisticasProductosPorCategoria();

  /// Obtiene estadísticas de servicios por tipo
  Future<Map<TipoServicio, int>> obtenerEstadisticasServiciosPorTipo();

  /// Obtiene los productos más vendidos
  Future<List<Producto>> obtenerProductosMasVendidos(int limite);

  /// Obtiene los servicios más solicitados
  Future<List<Servicio>> obtenerServiciosMasSolicitados(int limite);
}
