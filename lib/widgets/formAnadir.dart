import 'package:flutter/material.dart';
import '../themes/app_theme.dart';

// WIDGET ANADIRPRODUCTO
// Es un StatefulWidget porque necesita un controlador para leer
// el texto escrito y activar o desactivar el botón según su contenido.
class FormAnadir extends StatefulWidget {

  // Función que comunica al widget padre el nombre del nuevo producto.
  final ValueChanged<String> onAnadir;

  const FormAnadir({
    super.key,
    required this.onAnadir,
  });

  @override
  State<FormAnadir> createState() => _FormAnadirState();
}

class _FormAnadirState extends State<FormAnadir> {

  // Controlador que permite leer y borrar el texto del campo.
  final TextEditingController _controlador = TextEditingController();

  // Libera el controlador cuando el widget se elimina.
  @override
  void dispose() {
    _controlador.dispose();
    super.dispose();
  }

  // Envía el producto al widget padre y vacía el campo de texto.
  void _anadir() {
    String nombre = _controlador.text.trim();

    // No permite añadir productos sin texto.
    if (nombre.isEmpty) return;

    widget.onAnadir(nombre);
    setState(() {
      _controlador.clear();
    });
  }

  @override
  Widget build(BuildContext context) {

    // CONTENEDOR PRINCIPAL
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        // Título del formulario.
        Text(
          "Añadir producto",
          style: TextStyle(
            color: AppColors.textoOscuro,
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 14),

        // FILA DEL FORMULARIO
        // Contiene el campo de texto y el botón para añadir.
        Row(
          spacing: 12,
          children: [

            // CAMPO DE TEXTO
            // Expanded hace que ocupe todo el espacio libre de la fila.
            Expanded(
              child: TextField(
                controller: _controlador,

                // Utiliza el estilo definido en AppTheme.
                decoration: const InputDecoration(
                hintText: '¿Qué necesitas comprar?',
                filled: true,
                fillColor: AppColors.fondoApp,

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(
                    Radius.circular(13)
                  )
                ),
                ),

                // Actualiza la interfaz para activar o desactivar el botón.
                onChanged: (texto) {
                  setState(() {});
                },

                // Permite añadir el producto con la tecla Enter.
                onSubmitted: (texto) => _anadir(),
              ),
            ),

            // BOTÓN AÑADIR
            // Está desactivado (null) mientras el campo esté vacío.
            FilledButton(
              style: AppTheme.botonAnadir,
              onPressed: _controlador.text.trim().isEmpty ? null : _anadir,

              // Símbolo + que representa la acción de añadir.
              child: const Icon(Icons.add, size: 22),
            ),
          ],
        ),
      ],
    );
  }
}