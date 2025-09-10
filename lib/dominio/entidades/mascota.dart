enum Especie { perro, gato, conejo, ave, pez, reptil, roedor, otro }

enum Sexo { macho, hembra }

class Mascota {
  final String id;
  final String nombre;
  final Especie especie;
  final String? raza;
  final DateTime fechaNacimiento;
  final Sexo sexo;
  final double? peso;
  final String color;
  final String? propietarioId;
  final String? propietarioNombre;
  final String? propietarioTelefono;
  final String? propietarioEmail;
  final String? numeroChip;
  final bool castrado;
  final List<String> vacunas;
  final String? observacionesMedicas;
  final DateTime fechaRegistro;
  final bool activo;

  Mascota({
    required this.id,
    required this.nombre,
    required this.especie,
    this.raza,
    required this.fechaNacimiento,
    required this.sexo,
    this.peso,
    required this.color,
    this.propietarioId,
    this.propietarioNombre,
    this.propietarioTelefono,
    this.propietarioEmail,
    this.numeroChip,
    this.castrado = false,
    this.vacunas = const [],
    this.observacionesMedicas,
    required this.fechaRegistro,
    this.activo = true,
  });

  factory Mascota.fromJson(Map<String, dynamic> json) {
    return Mascota(
      id: json['id'],
      nombre: json['nombre'],
      especie: Especie.values.firstWhere(
        (e) => e.name == json['especie'],
        orElse: () => Especie.otro,
      ),
      raza: json['raza'],
      fechaNacimiento: DateTime.parse(json['fechaNacimiento']),
      sexo: Sexo.values.firstWhere(
        (e) => e.name == json['sexo'],
        orElse: () => Sexo.macho,
      ),
      peso: json['peso']?.toDouble(),
      color: json['color'],
      propietarioId: json['propietarioId'],
      propietarioNombre: json['propietarioNombre'],
      propietarioTelefono: json['propietarioTelefono'],
      propietarioEmail: json['propietarioEmail'],
      numeroChip: json['numeroChip'],
      castrado: json['castrado'] ?? false,
      vacunas: List<String>.from(json['vacunas'] ?? []),
      observacionesMedicas: json['observacionesMedicas'],
      fechaRegistro: DateTime.parse(json['fechaRegistro']),
      activo: json['activo'] ?? true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nombre': nombre,
      'especie': especie.name,
      'raza': raza,
      'fechaNacimiento': fechaNacimiento.toIso8601String(),
      'sexo': sexo.name,
      'peso': peso,
      'color': color,
      'propietarioId': propietarioId,
      'propietarioNombre': propietarioNombre,
      'propietarioTelefono': propietarioTelefono,
      'propietarioEmail': propietarioEmail,
      'numeroChip': numeroChip,
      'castrado': castrado,
      'vacunas': vacunas,
      'observacionesMedicas': observacionesMedicas,
      'fechaRegistro': fechaRegistro.toIso8601String(),
      'activo': activo,
    };
  }

  Mascota copyWith({
    String? id,
    String? nombre,
    Especie? especie,
    String? raza,
    DateTime? fechaNacimiento,
    Sexo? sexo,
    double? peso,
    String? color,
    String? propietarioId,
    String? propietarioNombre,
    String? propietarioTelefono,
    String? propietarioEmail,
    String? numeroChip,
    bool? castrado,
    List<String>? vacunas,
    String? observacionesMedicas,
    DateTime? fechaRegistro,
    bool? activo,
  }) {
    return Mascota(
      id: id ?? this.id,
      nombre: nombre ?? this.nombre,
      especie: especie ?? this.especie,
      raza: raza ?? this.raza,
      fechaNacimiento: fechaNacimiento ?? this.fechaNacimiento,
      sexo: sexo ?? this.sexo,
      peso: peso ?? this.peso,
      color: color ?? this.color,
      propietarioId: propietarioId ?? this.propietarioId,
      propietarioNombre: propietarioNombre ?? this.propietarioNombre,
      propietarioTelefono: propietarioTelefono ?? this.propietarioTelefono,
      propietarioEmail: propietarioEmail ?? this.propietarioEmail,
      numeroChip: numeroChip ?? this.numeroChip,
      castrado: castrado ?? this.castrado,
      vacunas: vacunas ?? this.vacunas,
      observacionesMedicas: observacionesMedicas ?? this.observacionesMedicas,
      fechaRegistro: fechaRegistro ?? this.fechaRegistro,
      activo: activo ?? this.activo,
    );
  }

  int get edadEnAnios {
    final now = DateTime.now();
    int edad = now.year - fechaNacimiento.year;
    if (now.month < fechaNacimiento.month ||
        (now.month == fechaNacimiento.month && now.day < fechaNacimiento.day)) {
      edad--;
    }
    return edad;
  }

  int get edadEnMeses {
    final now = DateTime.now();
    int meses =
        (now.year - fechaNacimiento.year) * 12 +
        now.month -
        fechaNacimiento.month;
    if (now.day < fechaNacimiento.day) {
      meses--;
    }
    return meses;
  }

  @override
  String toString() {
    return 'Mascota{id: $id, nombre: $nombre, especie: $especie, raza: $raza, edad: $edadEnAnios años}';
  }
}
