import 'package:veterinaria/dominio/entidades/producto.dart';

import 'mascota.dart';
import '../dominio/entidades/turno.dart';
import '../../models/servicio.dart';

enum EstadoFactura { borrador, pendiente, pagada, vencida, cancelada }

enum MetodoPago {
  efectivo,
  tarjetaCredito,
  tarjetaDebito,
  transferencia,
  cheque,
  otro,
}

class ItemFactura {
  final String id;
  final String? productoId;
  final Producto? producto;
  final String? servicioId;
  final Servicio? servicio;
  final String descripcion;
  final int cantidad;
  final double precioUnitario;
  final double descuento;

  ItemFactura({
    required this.id,
    this.productoId,
    this.producto,
    this.servicioId,
    this.servicio,
    required this.descripcion,
    required this.cantidad,
    required this.precioUnitario,
    this.descuento = 0.0,
  });

  factory ItemFactura.fromJson(Map<String, dynamic> json) {
    return ItemFactura(
      id: json['id'],
      productoId: json['productoId'],
      producto: json['producto'] != null
          ? Producto.fromJson(json['producto'])
          : null,
      servicioId: json['servicioId'],
      servicio: json['servicio'] != null
          ? Servicio.fromJson(json['servicio'])
          : null,
      descripcion: json['descripcion'],
      cantidad: json['cantidad'],
      precioUnitario: json['precioUnitario'].toDouble(),
      descuento: json['descuento']?.toDouble() ?? 0.0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'productoId': productoId,
      'producto': producto?.toJson(),
      'servicioId': servicioId,
      'servicio': servicio?.toJson(),
      'descripcion': descripcion,
      'cantidad': cantidad,
      'precioUnitario': precioUnitario,
      'descuento': descuento,
    };
  }

  double get subtotal => cantidad * precioUnitario;
  double get montoDescuento => subtotal * (descuento / 100);
  double get total => subtotal - montoDescuento;
}

class Factura {
  final String id;
  final String numero;
  final DateTime fecha;
  final String? mascotaId;
  final Mascota? mascota;
  final String? turnoId;
  final Turno? turno;
  final String clienteNombre;
  final String? clienteTelefono;
  final String? clienteEmail;
  final String? clienteDireccion;
  final List<ItemFactura> items;
  final double descuentoGeneral;
  final double impuestos;
  final EstadoFactura estado;
  final MetodoPago? metodoPago;
  final DateTime? fechaPago;
  final String? observaciones;
  final DateTime fechaCreacion;
  final DateTime? fechaVencimiento;

  Factura({
    required this.id,
    required this.numero,
    required this.fecha,
    this.mascotaId,
    this.mascota,
    this.turnoId,
    this.turno,
    required this.clienteNombre,
    this.clienteTelefono,
    this.clienteEmail,
    this.clienteDireccion,
    required this.items,
    this.descuentoGeneral = 0.0,
    this.impuestos = 0.0,
    required this.estado,
    this.metodoPago,
    this.fechaPago,
    this.observaciones,
    required this.fechaCreacion,
    this.fechaVencimiento,
  });

  factory Factura.fromJson(Map<String, dynamic> json) {
    return Factura(
      id: json['id'],
      numero: json['numero'],
      fecha: DateTime.parse(json['fecha']),
      mascotaId: json['mascotaId'],
      mascota: json['mascota'] != null
          ? Mascota.fromJson(json['mascota'])
          : null,
      turnoId: json['turnoId'],
      turno: json['turno'] != null ? Turno.fromJson(json['turno']) : null,
      clienteNombre: json['clienteNombre'],
      clienteTelefono: json['clienteTelefono'],
      clienteEmail: json['clienteEmail'],
      clienteDireccion: json['clienteDireccion'],
      items: (json['items'] as List<dynamic>)
          .map((item) => ItemFactura.fromJson(item))
          .toList(),
      descuentoGeneral: json['descuentoGeneral']?.toDouble() ?? 0.0,
      impuestos: json['impuestos']?.toDouble() ?? 0.0,
      estado: EstadoFactura.values.firstWhere(
        (e) => e.name == json['estado'],
        orElse: () => EstadoFactura.borrador,
      ),
      metodoPago: json['metodoPago'] != null
          ? MetodoPago.values.firstWhere(
              (e) => e.name == json['metodoPago'],
              orElse: () => MetodoPago.efectivo,
            )
          : null,
      fechaPago: json['fechaPago'] != null
          ? DateTime.parse(json['fechaPago'])
          : null,
      observaciones: json['observaciones'],
      fechaCreacion: DateTime.parse(json['fechaCreacion']),
      fechaVencimiento: json['fechaVencimiento'] != null
          ? DateTime.parse(json['fechaVencimiento'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'numero': numero,
      'fecha': fecha.toIso8601String(),
      'mascotaId': mascotaId,
      'mascota': mascota?.toJson(),
      'turnoId': turnoId,
      'turno': turno?.toJson(),
      'clienteNombre': clienteNombre,
      'clienteTelefono': clienteTelefono,
      'clienteEmail': clienteEmail,
      'clienteDireccion': clienteDireccion,
      'items': items.map((item) => item.toJson()).toList(),
      'descuentoGeneral': descuentoGeneral,
      'impuestos': impuestos,
      'estado': estado.name,
      'metodoPago': metodoPago?.name,
      'fechaPago': fechaPago?.toIso8601String(),
      'observaciones': observaciones,
      'fechaCreacion': fechaCreacion.toIso8601String(),
      'fechaVencimiento': fechaVencimiento?.toIso8601String(),
    };
  }

  Factura copyWith({
    String? id,
    String? numero,
    DateTime? fecha,
    String? mascotaId,
    Mascota? mascota,
    String? turnoId,
    Turno? turno,
    String? clienteNombre,
    String? clienteTelefono,
    String? clienteEmail,
    String? clienteDireccion,
    List<ItemFactura>? items,
    double? descuentoGeneral,
    double? impuestos,
    EstadoFactura? estado,
    MetodoPago? metodoPago,
    DateTime? fechaPago,
    String? observaciones,
    DateTime? fechaCreacion,
    DateTime? fechaVencimiento,
  }) {
    return Factura(
      id: id ?? this.id,
      numero: numero ?? this.numero,
      fecha: fecha ?? this.fecha,
      mascotaId: mascotaId ?? this.mascotaId,
      mascota: mascota ?? this.mascota,
      turnoId: turnoId ?? this.turnoId,
      turno: turno ?? this.turno,
      clienteNombre: clienteNombre ?? this.clienteNombre,
      clienteTelefono: clienteTelefono ?? this.clienteTelefono,
      clienteEmail: clienteEmail ?? this.clienteEmail,
      clienteDireccion: clienteDireccion ?? this.clienteDireccion,
      items: items ?? this.items,
      descuentoGeneral: descuentoGeneral ?? this.descuentoGeneral,
      impuestos: impuestos ?? this.impuestos,
      estado: estado ?? this.estado,
      metodoPago: metodoPago ?? this.metodoPago,
      fechaPago: fechaPago ?? this.fechaPago,
      observaciones: observaciones ?? this.observaciones,
      fechaCreacion: fechaCreacion ?? this.fechaCreacion,
      fechaVencimiento: fechaVencimiento ?? this.fechaVencimiento,
    );
  }

  double get subtotal => items.fold(0.0, (sum, item) => sum + item.subtotal);
  double get totalDescuentos =>
      items.fold(0.0, (sum, item) => sum + item.montoDescuento) +
      (subtotal * (descuentoGeneral / 100));
  double get subtotalConDescuentos => subtotal - totalDescuentos;
  double get total => subtotalConDescuentos + impuestos;

  bool get estaVencida =>
      fechaVencimiento != null &&
      fechaVencimiento!.isBefore(DateTime.now()) &&
      estado != EstadoFactura.pagada;

  bool get estaPagada => estado == EstadoFactura.pagada;

  int get diasVencimiento {
    if (fechaVencimiento == null) return 0;
    if (estado == EstadoFactura.pagada) return 0;
    return DateTime.now().difference(fechaVencimiento!).inDays;
  }

  @override
  String toString() {
    return 'Factura{numero: $numero, cliente: $clienteNombre, total: \$${total.toStringAsFixed(2)}, estado: $estado}';
  }
}
