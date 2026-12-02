import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../themes/app_theme.dart';
import '../providers/shopping_provider.dart';
import '../widgets/formAnadir.dart';
import '../widgets/listaProductos.dart';
import '../widgets/estadoVacio.dart';

class CestaScreen extends StatelessWidget {
  const CestaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ShoppingProvider>();

    return Scaffold(
      backgroundColor: AppColors.fondoApp,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Lista de la compra",
                style: TextStyle(
                  color: AppColors.textoOscuro,
                  fontSize: 26,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                "Organiza los productos que necesitas",
                style: TextStyle(
                  color: AppColors.textoGris,
                  fontSize: 15,
                ),
              ),
              const SizedBox(height: 24),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: AppTheme.tarjeta,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      FormAnadir(
                        onAnadir: (nombre) {
                          context
                              .read<ShoppingProvider>()
                              .anadirProducto(nombre);
                        },
                      ),
                      const SizedBox(height: 22),
                      Divider(
                        color: AppColors.divisor,
                        height: 1,
                      ),
                      const SizedBox(height: 18),
                      Row(
                        mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Productos",
                            style: TextStyle(
                              color: AppColors.textoGris,
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Text(
                            provider.totalUnidades == 1
                                ? "1 unidad"
                                : provider.totalUnidades == 0 ? "" : "${provider.totalUnidades} unidades",
                            style: TextStyle(
                              color: AppColors.textoGris,
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                      Expanded(
                        child: provider.productos.isEmpty
                            ? const EstadoVacio()
                            : ListaProductos(
                          productos: provider.productos,
                          onCambiarCantidad: (indice, cambio) {
                            context
                                .read<ShoppingProvider>()
                                .cambiarCantidad(indice, cambio);
                          },
                          onBorrar: (indice) {
                            context
                                .read<ShoppingProvider>()
                                .borrarProducto(indice);
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}