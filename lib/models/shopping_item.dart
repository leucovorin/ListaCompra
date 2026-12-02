class ShoppingItem {
  final String id;
  final String nombre;
  int cantidad;

  ShoppingItem({
    required this.id,
    required this.nombre,
    this.cantidad = 1,
  });
}