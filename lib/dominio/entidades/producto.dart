import 'producto_o_servicio.dart';

class Producto extends ProductoOServicio {
  final String codigo;
  final String categoria;
  final int stock;
  final int stockMinimo;
  final String? marca;
  final String? proveedor;
  final DateTime? fechaVencimiento;

  Producto({
    required super.id,
    required super.nombre,
    required super.descripcion,
    required super.precio,
    required super.fechaCreacion,
    super.activo = true,
    required this.codigo,
    required this.categoria,
    required this.stock,
    required this.stockMinimo,
    this.marca,
    this.proveedor,
    this.fechaVencimiento,
  });

  factory Producto.fromJson(Map<String, dynamic> json) {
    return Producto(
      id: json['id'],
      nombre: json['nombre'],
      descripcion: json['descripcion'],
      precio: json['precio'].toDouble(),
      fechaCreacion: DateTime.parse(json['fechaCreacion']),
      activo: json['activo'] ?? true,
      codigo: json['codigo'],
      categoria: json['categoria'],
      stock: json['stock'],
      stockMinimo: json['stockMinimo'],
      marca: json['marca'],
      proveedor: json['proveedor'],
      fechaVencimiento: json['fechaVencimiento'] != null
          ? DateTime.parse(json['fechaVencimiento'])
          : null,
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
      'codigo': codigo,
      'categoria': categoria,
      'stock': stock,
      'stockMinimo': stockMinimo,
      'marca': marca,
      'proveedor': proveedor,
      'fechaVencimiento': fechaVencimiento?.toIso8601String(),
    };
  }

  Producto copyWith({
    String? id,
    String? nombre,
    String? descripcion,
    double? precio,
    DateTime? fechaCreacion,
    bool? activo,
    String? codigo,
    String? categoria,
    int? stock,
    int? stockMinimo,
    String? marca,
    String? proveedor,
    DateTime? fechaVencimiento,
  }) {
    return Producto(
      id: id ?? this.id,
      nombre: nombre ?? this.nombre,
      descripcion: descripcion ?? this.descripcion,
      precio: precio ?? this.precio,
      fechaCreacion: fechaCreacion ?? this.fechaCreacion,
      activo: activo ?? this.activo,
      codigo: codigo ?? this.codigo,
      categoria: categoria ?? this.categoria,
      stock: stock ?? this.stock,
      stockMinimo: stockMinimo ?? this.stockMinimo,
      marca: marca ?? this.marca,
      proveedor: proveedor ?? this.proveedor,
      fechaVencimiento: fechaVencimiento ?? this.fechaVencimiento,
    );
  }

  bool get necesitaRestock => stock <= stockMinimo;
  bool get estaVencido =>
      fechaVencimiento != null && fechaVencimiento!.isBefore(DateTime.now());
}
