import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../dominio/entidades/mascota.dart';
import '../../cubits/mascotas_cubit.dart';
import '../../cubits/mascotas_estado.dart';

class PantallaMascotas extends StatelessWidget {
  const PantallaMascotas({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<MascotasCubit, MascotasEstado>(
      listener: (context, state) {
        if (state is MascotaGuardada) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.mensaje),
              backgroundColor: Colors.green,
            ),
          );
        } else if (state is MascotaActualizada) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.mensaje),
              backgroundColor: Colors.blue,
            ),
          );
        } else if (state is MascotaEliminada) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.mensaje),
              backgroundColor: Colors.orange,
            ),
          );
        } else if (state is MascotasError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.mensaje), backgroundColor: Colors.red),
          );
        }
      },
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('Gestión de Mascotas'),
            actions: [
              IconButton(
                onPressed: () => context.go('/'),
                icon: const Icon(Icons.home),
                tooltip: 'Volver al Menú Principal',
              ),
              IconButton(
                onPressed: () => _mostrarFormularioMascota(context),
                icon: const Icon(Icons.add),
                tooltip: 'Agregar Mascota',
              ),
              IconButton(
                onPressed: () => context.read<MascotasCubit>().cargarMascotas(),
                icon: const Icon(Icons.refresh),
                tooltip: 'Actualizar',
              ),
            ],
          ),
          body: Column(
            children: [
              _construirBarraBusqueda(context),
              _construirFiltroEspecie(context),
              Expanded(child: _construirContenido(context, state)),
            ],
          ),
          floatingActionButton: FloatingActionButton(
            onPressed: () => _mostrarFormularioMascota(context),
            backgroundColor: Colors.green,
            child: const Icon(Icons.pets),
          ),
        );
      },
    );
  }

  Widget _construirBarraBusqueda(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      child: TextField(
        decoration: const InputDecoration(
          hintText: 'Buscar por nombre de mascota o propietario...',
          prefixIcon: Icon(Icons.search),
          border: OutlineInputBorder(),
        ),
        onChanged: (valor) {
          context.read<MascotasCubit>().buscarPorNombre(valor);
        },
      ),
    );
  }

  Widget _construirFiltroEspecie(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Row(
        children: [
          const Text('Filtrar por especie: '),
          const SizedBox(width: 10),
          Expanded(
            child: DropdownButton<Especie?>(
              value: null,
              isExpanded: true,
              hint: const Text('Todas las especies'),
              onChanged: (especie) {
                context.read<MascotasCubit>().filtrarPorEspecie(especie);
              },
              items: [
                const DropdownMenuItem<Especie?>(
                  value: null,
                  child: Text('Todas'),
                ),
                ...Especie.values.map(
                  (especie) => DropdownMenuItem(
                    value: especie,
                    child: Text(_obtenerNombreEspecie(especie)),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _construirContenido(BuildContext context, MascotasEstado state) {
    if (state is MascotasInicial) {
      // Cargar mascotas al inicializar
      WidgetsBinding.instance.addPostFrameCallback((_) {
        context.read<MascotasCubit>().cargarMascotas();
      });
      return const Center(child: Text('Inicializando...'));
    }

    if (state is MascotasCargando) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state is MascotasCargadas) {
      if (state.mascotasFiltradas.isEmpty) {
        return const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.pets, size: 64, color: Colors.grey),
              SizedBox(height: 16),
              Text(
                'No se encontraron mascotas',
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),
            ],
          ),
        );
      }

      return ListView.builder(
        padding: const EdgeInsets.all(16.0),
        itemCount: state.mascotasFiltradas.length,
        itemBuilder: (context, index) {
          final mascota = state.mascotasFiltradas[index];
          return _construirTarjetaMascota(context, mascota);
        },
      );
    }

    if (state is MascotasError) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error, size: 64, color: Colors.red),
            const SizedBox(height: 16),
            Text(
              'Error: ${state.mensaje}',
              style: const TextStyle(fontSize: 16),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => context.read<MascotasCubit>().cargarMascotas(),
              child: const Text('Reintentar'),
            ),
          ],
        ),
      );
    }

    return const Center(child: Text('Estado desconocido'));
  }

  Widget _construirTarjetaMascota(BuildContext context, Mascota mascota) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8.0),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: _obtenerColorEspecie(mascota.especie),
          child: Text(
            mascota.nombre.isNotEmpty ? mascota.nombre[0].toUpperCase() : 'M',
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        title: Text(
          mascota.nombre,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${_obtenerNombreEspecie(mascota.especie)} • ${mascota.edadEnAnios} años',
            ),
            if (mascota.propietarioNombre != null)
              Text('Propietario: ${mascota.propietarioNombre}'),
          ],
        ),
        trailing: PopupMenuButton(
          itemBuilder: (context) => [
            const PopupMenuItem(
              value: 'ver',
              child: ListTile(
                leading: Icon(Icons.visibility),
                title: Text('Ver detalles'),
              ),
            ),
            const PopupMenuItem(
              value: 'editar',
              child: ListTile(leading: Icon(Icons.edit), title: Text('Editar')),
            ),
            const PopupMenuItem(
              value: 'eliminar',
              child: ListTile(
                leading: Icon(Icons.delete),
                title: Text('Eliminar'),
              ),
            ),
          ],
          onSelected: (valor) {
            switch (valor) {
              case 'ver':
                _mostrarDetallesMascota(context, mascota);
                break;
              case 'editar':
                _mostrarFormularioMascota(context, mascota: mascota);
                break;
              case 'eliminar':
                _confirmarEliminar(context, mascota);
                break;
            }
          },
        ),
      ),
    );
  }

  void _mostrarFormularioMascota(BuildContext context, {Mascota? mascota}) {
    // Capturar el cubit antes de mostrar el diálogo
    final mascotasCubit = context.read<MascotasCubit>();

    final formKey = GlobalKey<FormState>();
    final nombreController = TextEditingController(text: mascota?.nombre ?? '');
    final propietarioController = TextEditingController(
      text: mascota?.propietarioNombre ?? '',
    );
    final telefonoController = TextEditingController(
      text: mascota?.propietarioTelefono ?? '',
    );
    final edadController = TextEditingController(
      text: mascota?.edadEnAnios.toString() ?? '',
    );
    final pesoController = TextEditingController(
      text: mascota?.peso?.toString() ?? '',
    );
    final razaController = TextEditingController(text: mascota?.raza ?? '');
    final colorController = TextEditingController(text: mascota?.color ?? '');

    Especie especieSeleccionada = mascota?.especie ?? Especie.perro;
    Sexo sexoSeleccionado = mascota?.sexo ?? Sexo.macho;
    bool castrado = mascota?.castrado ?? false;

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: Text(mascota == null ? 'Agregar Mascota' : 'Editar Mascota'),
          content: Form(
            key: formKey,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextFormField(
                    controller: nombreController,
                    decoration: const InputDecoration(
                      labelText: 'Nombre *',
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'El nombre es obligatorio';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  DropdownButtonFormField<Especie>(
                    value: especieSeleccionada,
                    decoration: const InputDecoration(
                      labelText: 'Especie *',
                      border: OutlineInputBorder(),
                    ),
                    items: Especie.values.map((especie) {
                      return DropdownMenuItem(
                        value: especie,
                        child: Text(_obtenerNombreEspecie(especie)),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() {
                        especieSeleccionada = value!;
                      });
                    },
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: razaController,
                    decoration: const InputDecoration(
                      labelText: 'Raza',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 16),
                  DropdownButtonFormField<Sexo>(
                    value: sexoSeleccionado,
                    decoration: const InputDecoration(
                      labelText: 'Sexo *',
                      border: OutlineInputBorder(),
                    ),
                    items: Sexo.values.map((sexo) {
                      return DropdownMenuItem(
                        value: sexo,
                        child: Text(sexo.name.toUpperCase()),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() {
                        sexoSeleccionado = value!;
                      });
                    },
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: edadController,
                    decoration: const InputDecoration(
                      labelText: 'Edad (años) *',
                      border: OutlineInputBorder(),
                    ),
                    keyboardType: TextInputType.number,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'La edad es obligatoria';
                      }
                      final edad = int.tryParse(value);
                      if (edad == null || edad <= 0) {
                        return 'Ingrese una edad válida';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: pesoController,
                    decoration: const InputDecoration(
                      labelText: 'Peso (kg)',
                      border: OutlineInputBorder(),
                    ),
                    keyboardType: TextInputType.number,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: colorController,
                    decoration: const InputDecoration(
                      labelText: 'Color *',
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'El color es obligatorio';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: propietarioController,
                    decoration: const InputDecoration(
                      labelText: 'Propietario',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: telefonoController,
                    decoration: const InputDecoration(
                      labelText: 'Teléfono',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 16),
                  CheckboxListTile(
                    title: const Text('Castrado'),
                    value: castrado,
                    onChanged: (value) {
                      setState(() {
                        castrado = value ?? false;
                      });
                    },
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancelar'),
            ),
            ElevatedButton(
              onPressed: () {
                if (formKey.currentState!.validate()) {
                  final edadEnAnios = int.parse(edadController.text);
                  final fechaNacimiento = DateTime.now().subtract(
                    Duration(days: edadEnAnios * 365),
                  );

                  final nuevaMascota = Mascota(
                    id:
                        mascota?.id ??
                        DateTime.now().millisecondsSinceEpoch.toString(),
                    nombre: nombreController.text.trim(),
                    especie: especieSeleccionada,
                    raza: razaController.text.trim().isEmpty
                        ? null
                        : razaController.text.trim(),
                    fechaNacimiento: fechaNacimiento,
                    sexo: sexoSeleccionado,
                    peso: pesoController.text.trim().isEmpty
                        ? null
                        : double.tryParse(pesoController.text),
                    color: colorController.text.trim(),
                    propietarioNombre: propietarioController.text.trim().isEmpty
                        ? null
                        : propietarioController.text.trim(),
                    propietarioTelefono: telefonoController.text.trim().isEmpty
                        ? null
                        : telefonoController.text.trim(),
                    castrado: castrado,
                    fechaRegistro: mascota?.fechaRegistro ?? DateTime.now(),
                  );

                  Navigator.of(context).pop();

                  if (mascota == null) {
                    // Agregar nueva mascota
                    mascotasCubit.guardarMascota(nuevaMascota);
                  } else {
                    // Actualizar mascota existente
                    mascotasCubit.actualizarMascota(nuevaMascota);
                  }
                }
              },
              child: const Text('OK'),
            ),
          ],
        ),
      ),
    );
  }

  void _mostrarDetallesMascota(BuildContext context, Mascota mascota) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(mascota.nombre),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Especie: ${_obtenerNombreEspecie(mascota.especie)}'),
            if (mascota.raza != null) Text('Raza: ${mascota.raza}'),
            Text('Sexo: ${mascota.sexo.name.toUpperCase()}'),
            Text('Edad: ${mascota.edadEnAnios} años'),
            if (mascota.peso != null) Text('Peso: ${mascota.peso} kg'),
            Text('Color: ${mascota.color}'),
            if (mascota.propietarioNombre != null)
              Text('Propietario: ${mascota.propietarioNombre}'),
            if (mascota.propietarioTelefono != null)
              Text('Teléfono: ${mascota.propietarioTelefono}'),
            Text('Castrado: ${mascota.castrado ? 'Sí' : 'No'}'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cerrar'),
          ),
        ],
      ),
    );
  }

  void _confirmarEliminar(BuildContext context, Mascota mascota) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Confirmar eliminación'),
        content: Text(
          '¿Estás seguro de que deseas eliminar a ${mascota.nombre}?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              context.read<MascotasCubit>().eliminarMascota(
                mascota.id,
                mascota.nombre,
              );
            },
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );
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

  Color _obtenerColorEspecie(Especie especie) {
    switch (especie) {
      case Especie.perro:
        return Colors.brown;
      case Especie.gato:
        return Colors.orange;
      case Especie.conejo:
        return Colors.grey;
      case Especie.ave:
        return Colors.blue;
      case Especie.pez:
        return Colors.cyan;
      case Especie.reptil:
        return Colors.green;
      case Especie.roedor:
        return Colors.purple;
      case Especie.otro:
        return Colors.teal;
    }
  }
}
