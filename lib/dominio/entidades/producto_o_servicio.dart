abstract class ProductoOServicio {
  final String id;
  final String nombre;
  final String descripcion;
  final double precio;
  final DateTime fechaCreacion;
  final bool activo;

  ProductoOServicio({
    required this.id,
    required this.nombre,
    required this.descripcion,
    required this.precio,
    required this.fechaCreacion,
    this.activo = true,
  });

  Map<String, dynamic> toJson();

  @override
  String toString() {
    return '$runtimeType{id: $id, nombre: $nombre, descripcion: $descripcion, precio: $precio, fechaCreacion: $fechaCreacion, activo: $activo}';
  }
}
