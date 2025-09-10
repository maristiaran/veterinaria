import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../dominio/entidades/mascota.dart';
import '../../cubits/mascotas_cubit.dart';

class FormularioMascota extends StatefulWidget {
  final Mascota? mascota; // Para edición, null para nueva mascota

  const FormularioMascota({super.key, this.mascota});

  @override
  State<FormularioMascota> createState() => _FormularioMascotaState();
}

class _FormularioMascotaState extends State<FormularioMascota> {
  final _formKey = GlobalKey<FormState>();
  final _scrollController = ScrollController();

  // Controladores de texto
  late final TextEditingController _nombreController;
  late final TextEditingController _razaController;
  late final TextEditingController _pesoController;
  late final TextEditingController _colorController;
  late final TextEditingController _propietarioNombreController;
  late final TextEditingController _propietarioTelefonoController;
  late final TextEditingController _propietarioEmailController;
  late final TextEditingController _numeroChipController;
  late final TextEditingController _observacionesController;

  // Variables de estado
  Especie _especieSeleccionada = Especie.perro;
  Sexo _sexoSeleccionado = Sexo.macho;
  DateTime _fechaNacimiento = DateTime.now().subtract(
    const Duration(days: 365),
  );
  bool _castrado = false;
  List<String> _vacunas = [];

  bool get _esEdicion => widget.mascota != null;

  @override
  void initState() {
    super.initState();
    _inicializarControladores();
    if (_esEdicion) {
      _cargarDatosMascota();
    }
  }

  void _inicializarControladores() {
    _nombreController = TextEditingController();
    _razaController = TextEditingController();
    _pesoController = TextEditingController();
    _colorController = TextEditingController();
    _propietarioNombreController = TextEditingController();
    _propietarioTelefonoController = TextEditingController();
    _propietarioEmailController = TextEditingController();
    _numeroChipController = TextEditingController();
    _observacionesController = TextEditingController();
  }

  void _cargarDatosMascota() {
    final mascota = widget.mascota!;
    _nombreController.text = mascota.nombre;
    _razaController.text = mascota.raza ?? '';
    _pesoController.text = mascota.peso?.toString() ?? '';
    _colorController.text = mascota.color;
    _propietarioNombreController.text = mascota.propietarioNombre ?? '';
    _propietarioTelefonoController.text = mascota.propietarioTelefono ?? '';
    _propietarioEmailController.text = mascota.propietarioEmail ?? '';
    _numeroChipController.text = mascota.numeroChip ?? '';
    _observacionesController.text = mascota.observacionesMedicas ?? '';

    _especieSeleccionada = mascota.especie;
    _sexoSeleccionado = mascota.sexo;
    _fechaNacimiento = mascota.fechaNacimiento;
    _castrado = mascota.castrado;
    _vacunas = List.from(mascota.vacunas);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _nombreController.dispose();
    _razaController.dispose();
    _pesoController.dispose();
    _colorController.dispose();
    _propietarioNombreController.dispose();
    _propietarioTelefonoController.dispose();
    _propietarioEmailController.dispose();
    _numeroChipController.dispose();
    _observacionesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_esEdicion ? 'Editar Mascota' : 'Nueva Mascota'),
        actions: [
          TextButton(
            onPressed: _guardarMascota,
            child: Text(
              'GUARDAR',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: Scrollbar(
          controller: _scrollController,
          child: SingleChildScrollView(
            controller: _scrollController,
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _construirSeccionInformacionBasica(),
                const SizedBox(height: 24),
                _construirSeccionPropietario(),
                const SizedBox(height: 24),
                _construirSeccionAdicional(),
                const SizedBox(height: 32),
                _construirBotonesAccion(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _construirSeccionInformacionBasica() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Información de la Mascota',
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            // Nombre
            TextFormField(
              controller: _nombreController,
              decoration: const InputDecoration(
                labelText: 'Nombre *',
                hintText: 'Ingrese el nombre de la mascota',
                prefixIcon: Icon(Icons.pets),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'El nombre es obligatorio';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),

            // Especie y Sexo
            Row(
              children: [
                Expanded(
                  child: DropdownButtonFormField<Especie>(
                    value: _especieSeleccionada,
                    decoration: const InputDecoration(
                      labelText: 'Especie *',
                      prefixIcon: Icon(Icons.category),
                    ),
                    items: Especie.values.map((especie) {
                      return DropdownMenuItem(
                        value: especie,
                        child: Text(_obtenerNombreEspecie(especie)),
                      );
                    }).toList(),
                    onChanged: (especie) {
                      setState(() {
                        _especieSeleccionada = especie!;
                      });
                    },
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: DropdownButtonFormField<Sexo>(
                    value: _sexoSeleccionado,
                    decoration: const InputDecoration(
                      labelText: 'Sexo *',
                      prefixIcon: Icon(Icons.wc),
                    ),
                    items: Sexo.values.map((sexo) {
                      return DropdownMenuItem(
                        value: sexo,
                        child: Text(sexo.name.toUpperCase()),
                      );
                    }).toList(),
                    onChanged: (sexo) {
                      setState(() {
                        _sexoSeleccionado = sexo!;
                      });
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Raza y Color
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _razaController,
                    decoration: const InputDecoration(
                      labelText: 'Raza',
                      hintText: 'Ej: Golden Retriever',
                      prefixIcon: Icon(Icons.pets),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: TextFormField(
                    controller: _colorController,
                    decoration: const InputDecoration(
                      labelText: 'Color *',
                      hintText: 'Ej: Dorado, Negro',
                      prefixIcon: Icon(Icons.palette),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'El color es obligatorio';
                      }
                      return null;
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Fecha de nacimiento y peso
            Row(
              children: [
                Expanded(
                  child: InkWell(
                    onTap: _seleccionarFechaNacimiento,
                    child: InputDecorator(
                      decoration: const InputDecoration(
                        labelText: 'Fecha de Nacimiento *',
                        prefixIcon: Icon(Icons.calendar_today),
                      ),
                      child: Text(
                        '${_fechaNacimiento.day}/${_fechaNacimiento.month}/${_fechaNacimiento.year}',
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: TextFormField(
                    controller: _pesoController,
                    decoration: const InputDecoration(
                      labelText: 'Peso (kg)',
                      hintText: 'Ej: 25.5',
                      prefixIcon: Icon(Icons.fitness_center),
                    ),
                    keyboardType: TextInputType.number,
                    validator: (value) {
                      if (value != null && value.isNotEmpty) {
                        if (double.tryParse(value) == null) {
                          return 'Ingrese un número válido';
                        }
                      }
                      return null;
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Castrado
            SwitchListTile(
              title: const Text('¿Está castrado/a?'),
              value: _castrado,
              onChanged: (value) {
                setState(() {
                  _castrado = value;
                });
              },
              secondary: const Icon(Icons.medical_services),
            ),
          ],
        ),
      ),
    );
  }

  Widget _construirSeccionPropietario() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Información del Propietario',
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            TextFormField(
              controller: _propietarioNombreController,
              decoration: const InputDecoration(
                labelText: 'Nombre del Propietario',
                hintText: 'Nombre completo',
                prefixIcon: Icon(Icons.person),
              ),
            ),
            const SizedBox(height: 16),

            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _propietarioTelefonoController,
                    decoration: const InputDecoration(
                      labelText: 'Teléfono',
                      hintText: '123-456-7890',
                      prefixIcon: Icon(Icons.phone),
                    ),
                    keyboardType: TextInputType.phone,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: TextFormField(
                    controller: _propietarioEmailController,
                    decoration: const InputDecoration(
                      labelText: 'Email',
                      hintText: 'ejemplo@email.com',
                      prefixIcon: Icon(Icons.email),
                    ),
                    keyboardType: TextInputType.emailAddress,
                    validator: (value) {
                      if (value != null && value.isNotEmpty) {
                        if (!RegExp(
                          r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                        ).hasMatch(value)) {
                          return 'Email inválido';
                        }
                      }
                      return null;
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _construirSeccionAdicional() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Información Adicional',
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            TextFormField(
              controller: _numeroChipController,
              decoration: const InputDecoration(
                labelText: 'Número de Chip',
                hintText: 'Identificación del microchip',
                prefixIcon: Icon(Icons.memory),
              ),
            ),
            const SizedBox(height: 16),

            TextFormField(
              controller: _observacionesController,
              decoration: const InputDecoration(
                labelText: 'Observaciones Médicas',
                hintText: 'Alergias, condiciones especiales, etc.',
                prefixIcon: Icon(Icons.note_add),
              ),
              maxLines: 3,
            ),
          ],
        ),
      ),
    );
  }

  Widget _construirBotonesAccion() {
    return Row(
      children: [
        Expanded(
          child: OutlinedButton.icon(
            onPressed: () => Navigator.of(context).pop(),
            icon: const Icon(Icons.cancel),
            label: const Text('Cancelar'),
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: ElevatedButton.icon(
            onPressed: _guardarMascota,
            icon: const Icon(Icons.save),
            label: Text(_esEdicion ? 'Actualizar' : 'Guardar'),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
            ),
          ),
        ),
      ],
    );
  }

  Future<void> _seleccionarFechaNacimiento() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _fechaNacimiento,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
      helpText: 'Seleccionar fecha de nacimiento',
    );
    if (picked != null && picked != _fechaNacimiento) {
      setState(() {
        _fechaNacimiento = picked;
      });
    }
  }

  void _guardarMascota() {
    if (!_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Por favor, complete todos los campos obligatorios'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    final mascota = Mascota(
      id: _esEdicion
          ? widget.mascota!.id
          : DateTime.now().millisecondsSinceEpoch.toString(),
      nombre: _nombreController.text.trim(),
      especie: _especieSeleccionada,
      raza: _razaController.text.trim().isEmpty
          ? null
          : _razaController.text.trim(),
      fechaNacimiento: _fechaNacimiento,
      sexo: _sexoSeleccionado,
      peso: _pesoController.text.trim().isEmpty
          ? null
          : double.tryParse(_pesoController.text.trim()),
      color: _colorController.text.trim(),
      propietarioNombre: _propietarioNombreController.text.trim().isEmpty
          ? null
          : _propietarioNombreController.text.trim(),
      propietarioTelefono: _propietarioTelefonoController.text.trim().isEmpty
          ? null
          : _propietarioTelefonoController.text.trim(),
      propietarioEmail: _propietarioEmailController.text.trim().isEmpty
          ? null
          : _propietarioEmailController.text.trim(),
      numeroChip: _numeroChipController.text.trim().isEmpty
          ? null
          : _numeroChipController.text.trim(),
      castrado: _castrado,
      vacunas: _vacunas,
      observacionesMedicas: _observacionesController.text.trim().isEmpty
          ? null
          : _observacionesController.text.trim(),
      fechaRegistro: _esEdicion
          ? widget.mascota!.fechaRegistro
          : DateTime.now(),
      activo: _esEdicion ? widget.mascota!.activo : true,
    );

    if (_esEdicion) {
      context.read<MascotasCubit>().actualizarMascota(mascota);
    } else {
      context.read<MascotasCubit>().guardarMascota(mascota);
    }

    Navigator.of(context).pop();
  }

  String _obtenerNombreEspecie(Especie especie) {
    switch (especie) {
      case Especie.perro:
        return 'Perro';
      case Especie.gato:
        return 'Gato';
      case Especie.conejo:
        return 'Conejo';
      case Especie.ave:
        return 'Ave';
      case Especie.pez:
        return 'Pez';
      case Especie.reptil:
        return 'Reptil';
      case Especie.roedor:
        return 'Roedor';
      case Especie.otro:
        return 'Otro';
    }
  }
}
