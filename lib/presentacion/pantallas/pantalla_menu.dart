import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class PantallaMenu extends StatelessWidget {
  const PantallaMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Veterinaria - Sistema de Gestión'),
        backgroundColor: Colors.blue[700],
        foregroundColor: Colors.white,
        elevation: 2,
      ),
      body: Container(
        padding: const EdgeInsets.all(20.0),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.blue[50]!, Colors.white],
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Título de bienvenida
            Container(
              padding: const EdgeInsets.all(20.0),
              margin: const EdgeInsets.only(bottom: 30.0),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withValues(alpha: 0.3),
                    spreadRadius: 2,
                    blurRadius: 5,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Icon(Icons.pets, size: 60, color: Colors.blue[700]),
                  const SizedBox(height: 15),
                  Text(
                    'Bienvenido al Sistema',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey[800],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Gestión Integral Veterinaria',
                    style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                  ),
                ],
              ),
            ),

            // Lista de opciones del menú
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(vertical: 10),
                children: [
                  _construirBarraMenu(
                    context,
                    titulo: 'Mascotas',
                    icono: Icons.pets,
                    color: Colors.green,
                    descripcion: 'Gestión de mascotas y propietarios',
                    ruta: '/mascotas',
                  ),
                  const SizedBox(height: 12),
                  _construirBarraMenu(
                    context,
                    titulo: 'Turnos',
                    icono: Icons.schedule,
                    color: Colors.orange,
                    descripcion: 'Agenda y citas veterinarias',
                    ruta: '/turnos',
                  ),
                  const SizedBox(height: 12),
                  _construirBarraMenu(
                    context,
                    titulo: 'Facturación',
                    icono: Icons.receipt_long,
                    color: Colors.purple,
                    descripcion: 'Gestión de facturas y pagos',
                    ruta: '/facturacion',
                  ),
                  const SizedBox(height: 12),
                  _construirBarraMenu(
                    context,
                    titulo: 'Stock',
                    icono: Icons.inventory,
                    color: Colors.teal,
                    descripcion: 'Productos y servicios',
                    ruta: '/stock',
                  ),
                ],
              ),
            ),

            // Footer con información adicional
            Container(
              padding: const EdgeInsets.all(15.0),
              margin: const EdgeInsets.only(top: 20.0),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _construirEstadistica(
                    icono: Icons.today,
                    titulo: 'Hoy',
                    valor: '12',
                    subtitulo: 'Turnos',
                  ),
                  _construirEstadistica(
                    icono: Icons.pets,
                    titulo: 'Total',
                    valor: '245',
                    subtitulo: 'Mascotas',
                  ),
                  _construirEstadistica(
                    icono: Icons.attach_money,
                    titulo: 'Mes',
                    valor: '\$45.2K',
                    subtitulo: 'Ingresos',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _construirBarraMenu(
    BuildContext context, {
    required String titulo,
    required IconData icono,
    required Color color,
    required String descripcion,
    required String ruta,
  }) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: () {
          // Navegación usando GoRouter
          context.go(ruta);
        },
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            gradient: LinearGradient(
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
              colors: [
                color.withValues(alpha: 0.1),
                color.withValues(alpha: 0.05),
              ],
            ),
          ),
          child: Row(
            children: [
              // Icono circular
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(color: color, shape: BoxShape.circle),
                child: Icon(icono, size: 28, color: Colors.white),
              ),
              const SizedBox(width: 16),

              // Información del menú
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      titulo,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      descripcion,
                      style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                    ),
                  ],
                ),
              ),

              // Flecha indicadora
              Icon(Icons.arrow_forward_ios, size: 18, color: Colors.grey[400]),
            ],
          ),
        ),
      ),
    );
  }

  Widget _construirEstadistica({
    required IconData icono,
    required String titulo,
    required String valor,
    required String subtitulo,
  }) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icono, size: 24, color: Colors.blue[700]),
        const SizedBox(height: 5),
        Text(
          valor,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        Text(
          subtitulo,
          style: TextStyle(fontSize: 10, color: Colors.grey[600]),
        ),
      ],
    );
  }
}
