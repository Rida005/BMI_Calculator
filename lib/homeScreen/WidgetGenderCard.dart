 import 'package:flutter/material.dart';
 Widget genderCard({
    required IconData icon,
    required String label,
    required bool selected,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,

      child: Container(
        width: 120,
        height: 120,

        decoration: BoxDecoration(
          color:
              selected ? Colors.white : color,
          borderRadius:
              BorderRadius.circular(25),
        ),

        child: Column(
          mainAxisAlignment:
              MainAxisAlignment.center,
          children: [

            Icon(
              icon,
              size: 50,
              color: selected
                  ? color
                  : Colors.white,
            ),

            Text(
              label,
              style:
                  const TextStyle(
                fontSize: 18,
                color:
                    Colors.black,
              ),
            )
          ],
        ),
      ),
    );
  }