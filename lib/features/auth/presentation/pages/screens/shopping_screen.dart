import 'package:flutter/material.dart';
// AGREGADO: Import del tema global para usar colores consistentes
import 'package:marie_galery/app/theme.dart';

class ShoppingScreen extends StatefulWidget {
  const ShoppingScreen({super.key});

  @override
  State<ShoppingScreen> createState() => _ShoppingScreenState();
}

class _ShoppingScreenState extends State<ShoppingScreen> {
  final List<Map<String, dynamic>> purchases = [
    {
      "title": "Santiago Ixcuintla, Nayarit",
      "year": "2000",
      "image": "assets/p1.png",
      "price": "\$5,000.00",
      "status": "Entregado",
      // CAMBIO: Estado con AppColors.success (verde)
      "statusColor": AppColors.success,
    },
    {
      "title": "Rosa Morada, Nayarit",
      "year": "2001",
      "image": "assets/p2.png",
      "price": "\$3,500.00",
      "status": "En camino",
      // CAMBIO: Estado con AppColors.info (azul cian)
      "statusColor": AppColors.info,
    },
    {
      "title": "Negrita",
      "year": "2002",
      "image": "assets/p3.png",
      "price": "\$4,200.00",
      "status": "Procesando",
      // CAMBIO: Estado con AppColors.primaryVariant (azul grisáceo)
      "statusColor": AppColors.primaryVariant,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        /// ENCABEZADO
        Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Mis Compras",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                "Total de compras: ${purchases.length}",
                style: const TextStyle(
                  fontSize: 14,
                  // CAMBIO: Color de texto secundario con AppColors.textSecondary (gris)
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),

        /// LISTA DE COMPRAS
        Expanded(
          child: ListView.builder(
            itemCount: purchases.length,
            itemBuilder: (context, index) {
              final purchase = purchases[index];

              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    children: [
                      /// IMAGEN
                      Container(
                        width: 100,
                        height: 100,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          // CAMBIO: Color de fondo con AppColors.border (gris claro)
                          color: AppColors.border,
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.asset(
                            purchase["image"],
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),

                      const SizedBox(width: 12),

                      /// INFORMACIÓN
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              purchase["title"],
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              "Año: ${purchase["year"]}",
                              style: const TextStyle(
                                fontSize: 12,
                                // CAMBIO: Color de texto secundario con AppColors.textSecondary
                                color: AppColors.textSecondary,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              purchase["price"],
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                                // CAMBIO: Precio en verde con AppColors.success
                                color: AppColors.success,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: purchase["statusColor"]
                                    .withOpacity(0.2),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                purchase["status"],
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: purchase["statusColor"],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      /// ACCIONES
                      Column(
                        children: [
                          IconButton(
                            icon: const Icon(Icons.download, size: 20),
                            onPressed: () {
                              // Descargar factura
                            },
                          ),
                          IconButton(
                            icon: const Icon(Icons.info_outline, size: 20),
                            onPressed: () {
                              // Ver detalles
                            },
                          ),
                        ],
                      ),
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
}
