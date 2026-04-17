import 'package:flutter/material.dart';

//crearemos una variable para un color
//cuando ponemos el "_" a una variable la convertimos en privado
const Color _customColorRed = Color(0xFFE00C0C);


//creamos una lista de colores para elejir
const List<Color> _colorThemes = [
_customColorRed,
Colors.blue,
Colors.yellow,
Colors.orange,
Colors.green,
Colors.teal,
Colors.pink
];



class AppTheme {

  final int selectedColor;

//Creamos un assert para controllar errores
//selectedColor >= 0 && selectedColor < _colorThemes.length(tambien se acepta por que es menor que 7 y se acepta hasta 6)
  AppTheme({
    this.selectedColor = 0
    }) :assert (selectedColor >= 0 && selectedColor <= _colorThemes.length - 1,
     'Numeros permitidos son mayores 0 y menores ${_colorThemes.length - 1}'); 


  ThemeData theme(){
    return ThemeData(
      useMaterial3: true,
      colorSchemeSeed: _colorThemes[selectedColor],
      //brightness: Brightness.dark, para cambiar de modo de blanco a oscuro.
    );
  }
}