import 'package:flutter/material.dart';
import 'package:myapp/components/block.dart';
import 'package:myapp/screen/home.dart';

void main(){
  runApp(const Meovv());
}

class Meovv extends StatefulWidget{
  const Meovv({super.key});

  @override
  State<Meovv> createState() => _MeovvState();
}

class _MeovvState extends State<Meovv>{
    ThemeMode _themeMode = ThemeMode.light;

    void _toggleTheme(){
      setState(() {
        if (_themeMode == ThemeMode.light){
            _themeMode = ThemeMode.dark;
            } else {
            _themeMode = ThemeMode.light;
        }
    });
}


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      themeMode: _themeMode,
      home: HomePage(
        isDarkMode: _themeMode == ThemeMode.dark,
        onToggleTheme: _toggleTheme,
      ),
    );
  }
}