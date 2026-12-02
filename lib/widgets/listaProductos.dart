import 'package:flutter/material.dart';
import '../themes/app_theme.dart';
import '../models/shopping_item.dart';

class ListaProductos extends StatelessWidget {
  final List<ShoppingItem> productos;
  final ValueChanged<int> onBorrar;
  final void Function(int indice, int cambio) onCambiarCantidad;

  const ListaProductos({
    super.key,
    required this.productos,
    required this.onBorrar,
    required this.onCambiarCantidad,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.only(top: 8),
      itemCount: productos.length,
      separatorBuilder: (context, indice) {
        return const SizedBox(height: 8);
      },
      itemBuilder: (context, indice) {
        final producto = productos[indice];

        return Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 8,
          ),
          decoration: BoxDecoration(
            color: AppColors.fondoTarjeta,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.borde),
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  producto.nombre,
                  style: TextStyle(
                    color: AppColors.textoOscuro,
                    fontSize: 16,
                  ),
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  border: Border.all(color: AppColors.borde),
                  borderRadius: BorderRadius.circular(9),
                ),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: producto.cantidad <= 1
                          ? null
                          : () => onCambiarCantidad(indice, -1),
                      icon: const Icon(Icons.remove, size: 18),
                      color: AppColors.textoGris,
                      disabledColor: AppColors.azulDesactivado,
                      constraints: const BoxConstraints(
                        minWidth: 40,
                        minHeight: 36,
                      ),
                    ),
                    Text(
                      producto.cantidad == 1
                          ? '1'
                          : '${producto.cantidad}',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    IconButton(
                      onPressed: () => onCambiarCantidad(indice, 1),
                      icon: const Icon(Icons.add, size: 18),
                      color: AppColors.textoOscuro,
                      constraints: const BoxConstraints(
                        minWidth: 40,
                        minHeight: 36,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Container(
                decoration: BoxDecoration(
                  color: const Color(0xFFFEF2F2),
                  borderRadius: BorderRadius.circular(9),
                ),
                child: IconButton(
                  icon: const Icon(
                    Icons.delete_outline,
                    color: Color(0xFFEF4444),
                  ),
                  onPressed: () => onBorrar(indice),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}