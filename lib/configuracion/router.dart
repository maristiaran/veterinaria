import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../presentacion/pantallas/pantalla_menu.dart';
import '../presentacion/pantallas/mascotas/pantalla_mascotas.dart';
import '../presentacion/cubits/mascotas_cubit.dart';
import 'inyeccion_dependencias.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    // Ruta principal - Pantalla de Menú
    GoRoute(
      path: '/',
      name: 'menu',
      builder: (context, state) => const PantallaMenu(),
    ),

    // Rutas para las pantallas principales
    GoRoute(
      path: '/mascotas',
      name: 'mascotas',
      builder: (context, state) => BlocProvider(
        create: (context) => serviceLocator<MascotasCubit>(),
        child: const PantallaMascotas(),
      ),
    ),

    GoRoute(
      path: '/turnos',
      name: 'turnos',
      builder: (context, state) => const _PantallaPendiente(
        titulo: 'Turnos',
        descripcion: 'Agenda y citas veterinarias',
        icono: Icons.schedule,
      ),
    ),

    GoRoute(
      path: '/facturacion',
      name: 'facturacion',
      builder: (context, state) => const _PantallaPendiente(
        titulo: 'Facturación',
        descripcion: 'Gestión de facturas y pagos',
        icono: Icons.receipt_long,
      ),
    ),

    GoRoute(
      path: '/stock',
      name: 'stock',
      builder: (context, state) => const _PantallaPendiente(
        titulo: 'Stock',
        descripcion: 'Productos y servicios',
        icono: Icons.inventory,
      ),
    ),
  ],
);

// Widget temporal para pantallas pendientes
class _PantallaPendiente extends StatelessWidget {
  final String titulo;
  final String descripcion;
  final IconData icono;

  const _PantallaPendiente({
    required this.titulo,
    required this.descripcion,
    required this.icono,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(titulo),
        backgroundColor: Colors.blue[700],
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icono, size: 100, color: Colors.grey[400]),
            const SizedBox(height: 20),
            Text(
              'Pantalla de $titulo',
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text(
              descripcion,
              style: TextStyle(fontSize: 16, color: Colors.grey[600]),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),
            Text(
              '🚧 En construcción 🚧',
              style: TextStyle(
                fontSize: 18,
                color: Colors.orange[700],
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () => context.go('/'),
              icon: const Icon(Icons.home),
              label: const Text('Volver al Menú'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue[700],
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 12,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
