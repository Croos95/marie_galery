import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/forum_screen.dart';
import 'screens/shopping_screen.dart';

// Pantalla principal con navegación tabbed entre 3 secciones
class main_screen extends StatefulWidget {
  const main_screen({super.key});

  @override
  State<main_screen> createState() => _main_screenState();
}

class _main_screenState extends State<main_screen> {
  // Variable para rastrear la pestaña seleccionada
  int _selectedIndex = 0;

  // Lista de pantallas para cada tab (Inicio, Foro, Mis compras)
  final List<Widget> _screens = [
    const HomeScreen(),
    const ForumScreen(),
    const ShoppingScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: true,
        title: const Text(
          "Marié-Gallery",
          style: TextStyle(
            color: Colors.brown,
            fontWeight: FontWeight.bold,
            fontSize: 24,
          ),
        ),
        // AGREGADO: Logo del colibrí (Marié) en la esquina superior derecha
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Image.asset(
              'assets/logo_Marie.png',
              height: 40,
              width: 40,
            ),
          ),
        ],
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      // CAMBIO: Body ahora muestra la pantalla según el índice seleccionado
      body: _screens[_selectedIndex],
      // AGREGADO: Barra de navegación inferior con 3 opciones
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.brown,
        unselectedItemColor: Colors.grey,
        // CAMBIO: Callback para cambiar la pestaña y hacer highlight
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Inicio",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.forum),
            label: "Foro",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: "Mis compras",
          ),
        ],
      ),
    );
  }
}



