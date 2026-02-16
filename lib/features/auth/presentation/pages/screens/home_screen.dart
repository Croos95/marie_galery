import 'package:flutter/material.dart';
// AGREGADO: Import del tema global para colores consistentes
import 'package:marie_galery/app/theme.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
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
    return Column(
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

        /// LISTA DE PINTURAS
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
                        // CAMBIO: De Colors.purple[100] a AppColors.border (gris claro)
                        color: AppColors.border,
                        child: Image.asset(
                          painting["image"]!,
                          fit: BoxFit.cover,
                        ),
                      ),

                      const SizedBox(width: 10),

                      /// TEXTO
                      Expanded(
                        child: Column(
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
                                // CAMBIO: Botón DETALLES ahora usa AppColors.info (azul)
                                ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: AppColors.info,
                                  ),
                                  onPressed: () {
                                    _showPaintingDetails(context, painting);
                                  },
                                  child: const Text("DETALLES"),
                                ),
                                const SizedBox(width: 5),
                                // CAMBIO: Botón COMPRAR ahora usa AppColors.secondary (rosa/magenta)
                                ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: AppColors.secondary,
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
                      ),
                      const Icon(Icons.bookmark_border),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  void _showPaintingDetails(BuildContext context, Map<String, String> painting) {
    showDialog(
      context: context,
      builder: (context) {
        // CAMBIO: Dialog con fondo AppColors.primary (blanco consistente)
        return Dialog(
          backgroundColor: Colors.transparent,
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.primary,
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
                    // CAMBIO: Botón REGRESAR con AppColors.info (azul)
                    Expanded(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.info,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(24),
                          ),
                        ),
                        onPressed: () => Navigator.of(context).pop(),
                        child: const Text("REGRESAR"),
                      ),
                    ),
                    const SizedBox(width: 16),
                    // CAMBIO: Botón COMPRAR con AppColors.secondary (rosa/magenta)
                    Expanded(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.secondary,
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
  }
}
