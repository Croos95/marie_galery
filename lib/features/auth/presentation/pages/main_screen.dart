import 'package:flutter/material.dart';

class main_screen extends StatefulWidget {
  const main_screen({super.key});

  @override
  State<main_screen> createState() => _main_screenState();
}

class _main_screenState extends State<main_screen> {

  final List<Map<String, String>> paintings = [
    {
      "title": "Santiago Ixcuintla, Nayarit",
      "year": "2000",
      "image": "assets/p1.png"
    },
    {
      "title": "Rosa Morada, Nayarit",
      "year": "2001",
      "image": "assets/p2.png"
    },
    {
      "title": "Negrita",
      "year": "2002",
      "image": "assets/p3.png"
    },
    {
      "title": "Cuarenta",
      "year": "2018",
      "image": "assets/p4.png"
    },
    {
      "title": "Retrato",
      "year": "2025",
      "image": "assets/p5.png"
    },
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
        backgroundColor: Colors.white,
        elevation: 0,
      ),

      body: Column(
        children: [

          /// BUSCADOR
          Padding(
            padding: const EdgeInsets.all(10),
            child: TextField(
              decoration: InputDecoration(
                hintText: "Buscar",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),
          ),

          /// LISTA
          Expanded(
            child: ListView.builder(
              itemCount: paintings.length,
              itemBuilder: (context, index) {

                final painting = paintings[index];

                return Card(
                  margin: const EdgeInsets.all(10),

                  child: Padding(
                    padding: const EdgeInsets.all(10),

                    child: Row(
                      children: [

                        /// IMAGEN
                        Container(
                          width: 100,
                          height: 100,
                          color: Colors.purple[100],

                          child: Image.asset(
                            painting["image"]!,
                            fit: BoxFit.cover,
                          ),
                        ),

                        const SizedBox(width: 10),

                        /// TEXTO
                        Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [

                              Text(
                                painting["title"]!,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                              Text("Año: ${painting["year"]}"),

                              const SizedBox(height: 10),

                              Row(
                                children: [

                                  ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.cyan,
                                    ),
                                    onPressed: () {
                                      showDialog(
                                        context: context,
                                        builder: (context) {
                                          return Dialog(
                                            backgroundColor: Colors.transparent,
                                            child: Container(
                                              padding: const EdgeInsets.all(16),
                                              decoration: BoxDecoration(
                                                color: Colors.lightBlue[50],
                                                borderRadius: BorderRadius.circular(32),
                                              ),
                                              child: Column(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  Text(
                                                    painting["title"]!,
                                                    style: const TextStyle(
                                                      fontWeight: FontWeight.bold,
                                                      fontSize: 18,
                                                    ),
                                                    textAlign: TextAlign.center,
                                                  ),
                                                  const SizedBox(height: 8),
                                                  ClipRRect(
                                                    borderRadius: BorderRadius.circular(16),
                                                    child: Image.asset(
                                                      painting["image"]!,
                                                      height: 140,
                                                      fit: BoxFit.cover,
                                                    ),
                                                  ),
                                                  const SizedBox(height: 12),
                                                  const Text(
                                                    "Pintura al óleo que captura la arquitectura sacra de un pueblo tradicional. La obra destaca por la imponente iglesia blanca con cúpula amarilla y su torre campanario detallada, enmarcada por una exuberante vegetación de árboles frondosos. La composición utiliza una perspectiva...",
                                                    style: TextStyle(fontSize: 16),
                                                    textAlign: TextAlign.center,
                                                  ),
                                                  const SizedBox(height: 16),
                                                  Row(
                                                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                                    children: [
                                                      Expanded(
                                                        child: ElevatedButton(
                                                          style: ElevatedButton.styleFrom(
                                                            backgroundColor: Colors.cyan,
                                                            shape: RoundedRectangleBorder(
                                                              borderRadius: BorderRadius.circular(24),
                                                            ),
                                                          ),
                                                          onPressed: () => Navigator.of(context).pop(),
                                                          child: const Text("REGRESAR"),
                                                        ),
                                                      ),
                                                      const SizedBox(width: 16),
                                                      Expanded(
                                                        child: ElevatedButton(
                                                          style: ElevatedButton.styleFrom(
                                                            backgroundColor: Colors.pink,
                                                            shape: RoundedRectangleBorder(
                                                              borderRadius: BorderRadius.circular(24),
                                                            ),
                                                          ),
                                                          onPressed: () {
                                                            // Acción de comprar
                                                          },
                                                          child: const Text("COMPRAR"),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            ),
                                          );
                                        },
                                      );
                                    },
                                    child: const Text("DETALLES"),
                                  ),

                                  const SizedBox(width: 5),

                                  ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.pink,
                                    ),
                                    onPressed: () {

                                      print("Comprar");

                                    },
                                    child: const Text("COMPRAR"),
                                  ),

                                ],
                              )

                            ],
                          ),


                        Icon(Icons.bookmark_border),

                      ],
                    ),
                  ),
                );

              },
            ),
          ),

        ],
      ),

      /// BOTTOM NAVIGATION
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: 0,
        selectedItemColor: Colors.brown,
        unselectedItemColor: Colors.grey,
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



