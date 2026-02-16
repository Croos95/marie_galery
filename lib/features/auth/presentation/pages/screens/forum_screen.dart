import 'package:flutter/material.dart';
// AGREGADO: Import del tema global para usar colores consistentes
import 'package:marie_galery/app/theme.dart';

class ForumScreen extends StatefulWidget {
  const ForumScreen({super.key});

  @override
  State<ForumScreen> createState() => _ForumScreenState();
}

class _ForumScreenState extends State<ForumScreen> {
  final List<Map<String, dynamic>> forumPosts = [
    {
      "author": "Mi nueva pintura.",
      "initials": "M",
      // CAMBIO: Avatar con AppColors.primaryLight (azul suave)
      "backgroundColor": AppColors.primaryLight,
      "image": "assets/p1.png",
      "likes": 2,
      "comments": 1,
      "shares": 1,
    },
    {
      "author": "Me falta motivación.",
      "subtitle": "He perdido la motivación en mi vida. Algunos consejos para recuperarla??",
      "initials": "M",
      // CAMBIO: Avatar con AppColors.info (azul cian)
      "backgroundColor": AppColors.info,
      "likes": 1,
      "comments": 1,
      "shares": 3,
    },
    {
      "author": "MARIE es la mejor artista.",
      "subtitle": "Soy un gran fan de MARIE. Ya conozco todas sus obras, no puedo esperar a que haga una nueva <3.",
      "initials": "F",
      // CAMBIO: Avatar con AppColors.secondary (rosa)
      "backgroundColor": AppColors.secondary,
      "likes": 3,
      "comments": 2,
      "shares": 1,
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

        /// LISTA DE POSTS DEL FORO
        Expanded(
          child: ListView.builder(
            itemCount: forumPosts.length,
            itemBuilder: (context, index) {
              final post = forumPosts[index];

              return Card(
                margin: const EdgeInsets.all(10),
                // CAMBIO: Fondo de card con AppColors.primary (blanco consistente)
                color: AppColors.primary,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      /// ENCABEZADO CON AVATAR Y AUTOR
                      Row(
                        children: [
                          CircleAvatar(
                            backgroundColor: post["backgroundColor"],
                            radius: 24,
                            child: Text(
                              post["initials"],
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              post["author"],
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ),
                          Icon(
                            Icons.more_vert,
                            // CAMBIO: Color de icono con AppColors.textSecondary (gris)
                            color: AppColors.textSecondary,
                          ),
                        ],
                      ),

                      const SizedBox(height: 12),

                      /// CONTENIDO
                      if (post["subtitle"] != null) ...[
                        // CAMBIO: Texto con AppColors.textPrimary (negro oscuro consistente)
                        Text(
                          post["subtitle"],
                          style: const TextStyle(
                            fontSize: 14,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 12),
                      ],

                      /// IMAGEN SI EXISTE
                      if (post["image"] != null) ...[
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.asset(
                            post["image"],
                            height: 150,
                            width: double.infinity,
                            fit: BoxFit.cover,
                          ),
                        ),
                        const SizedBox(height: 12),
                      ],

                      /// BOTONES DE INTERACCIÓN
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _buildInteractionButton(
                            icon: Icons.comment,
                            label: "${post["comments"]}",
                            onPressed: () {},
                          ),
                          _buildInteractionButton(
                            icon: Icons.thumb_up,
                            label: "${post["likes"]}",
                            onPressed: () {},
                          ),
                          _buildInteractionButton(
                            icon: Icons.share,
                            label: "",
                            onPressed: () {},
                          ),
                          _buildInteractionButton(
                            icon: Icons.reply,
                            label: "",
                            onPressed: () {},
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

  Widget _buildInteractionButton({
    required IconData icon,
    required String label,
    required VoidCallback onPressed,
  }) {
    return Expanded(
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onPressed,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // CAMBIO: Iconos con AppColors.textSecondary (gris consistente)
                Icon(icon, color: AppColors.textSecondary, size: 20),
                if (label.isNotEmpty) ...[
                  const SizedBox(width: 4),
                  Text(
                    label,
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
