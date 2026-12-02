import 'package:flutter/material.dart';
import '../themes/app_theme.dart';

// Widget del mensaje que aparece cuando no hay productos.
// Es Stateless porque no necesita gestionar estados propios.
class EstadoVacio extends StatelessWidget {
  const EstadoVacio({super.key});

  @override
  Widget build(BuildContext context) {

    // Center coloca el contenido en el centro del espacio disponible.
    return Padding(
      padding: EdgeInsets.only(top: 70),
      child: Align(
      alignment: Alignment.topCenter,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [

          // CÍRCULO CON EL ICONO DE LA CESTA
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              color: AppColors.azulSuave,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.shopping_basket_outlined,
              color: AppColors.azul,
              size: 28,
            ),
          ),
          const SizedBox(height: 16),

          // Texto principal del mensaje.
          Text(
            "Tu lista está vacía",
            style: TextStyle(
              color: AppColors.textoOscuro,
              fontSize: 17,
              fontWeight: FontWeight(700),
            ),
          ),
          const SizedBox(height: 8),

          // Texto secundario que explica qué hacer.
          Text(
            "Añade tu primer producto y empieza a organizar tu compra.",
            textAlign: TextAlign.center,
            style: TextStyle(
              color: AppColors.textoGris,
              fontSize: 14,
            ),
          ),
        ],
      ),
      )
    );
  }
}