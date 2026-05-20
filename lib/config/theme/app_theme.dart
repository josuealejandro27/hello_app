import 'package:flutter/material.dart';

const colorList=<Color>[
  Colors.teal,
  Colors.blue,
  Colors.red,
  Colors.yellow,
];

class AppTheme {

  final int selectColor;

  AppTheme({ this.selectColor=0
  }): assert (selectColor>=0, 'Selected Color must be greater the 0'),
      assert (selectColor < colorList.length, 'Selected color must be less or equals than ${ colorList.length}');

  ThemeData getTheme() => ThemeData(
    //useMaterial3: true,
    colorSchemeSeed: colorList[selectColor],
    appBarTheme: AppBarTheme(
      centerTitle: true,
    )
  );
}