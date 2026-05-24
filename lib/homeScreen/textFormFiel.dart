  import 'package:flutter/material.dart';
  Widget textField({
    required TextEditingController
        controller,
    required String label,
    required IconData icon,
  }) {
    return TextFormField(
      controller: controller,
      style:
          const TextStyle(color: Colors.white),

      decoration: InputDecoration(
        labelText: label,

        prefixIcon:
            Icon(icon, color: Colors.white),

        border:
            OutlineInputBorder(
          borderRadius:
              BorderRadius.circular(15),
        ),
      ),
    );
  }
