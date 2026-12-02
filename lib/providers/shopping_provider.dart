import 'package:flutter/foundation.dart';
import '../models/shopping_item.dart';

class ShoppingProvider extends ChangeNotifier {
  final List<ShoppingItem> _productos = [];

  // Obtener la lista de productos.
  List<ShoppingItem> get productos => _productos;

  // Añadir un producto.
  void anadirProducto(String nombre) {
    final nombreLimpio = nombre.trim();

    if (nombreLimpio.isEmpty) return;

    // Comprobar si el producto ya existe.
    final indice = _productos.indexWhere(
          (producto) =>
      producto.nombre.toLowerCase() == nombreLimpio.toLowerCase(),
    );

    if (indice != -1) {
      _productos[indice].cantidad++;
    } else {
      _productos.add(
        ShoppingItem(
          id: DateTime.now().microsecondsSinceEpoch.toString(),
          nombre: nombreLimpio,
        ),
      );
    }

    notifyListeners();
  }

  // Cambiar la cantidad de un producto.
  void cambiarCantidad(int indice, int cambio) {
    if (indice < 0 || indice >= _productos.length) return;

    final nuevaCantidad = _productos[indice].cantidad + cambio;

    if (nuevaCantidad >= 1) {
      _productos[indice].cantidad = nuevaCantidad;
      notifyListeners();
    }
  }

  // Eliminar un producto.
  void borrarProducto(int indice) {
    if (indice < 0 || indice >= _productos.length) return;

    _productos.removeAt(indice);
    notifyListeners();
  }

  // Calcular el total de unidades.
  int get totalUnidades {
    int total = 0;

    for (final producto in _productos) {
      total += producto.cantidad;
    }

    return total;
  }
}