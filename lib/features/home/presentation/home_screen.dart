import 'package:flutter/material.dart';
import '../../../app/routes.dart';
import '../../recipes/presentation/recipe_detail_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Receitas'),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.search),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Bem-vindo!',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),

          Container(
            height: 120,
            decoration: BoxDecoration(
              color: const Color(0xFFF6EEF9),
              borderRadius: BorderRadius.circular(12),
            ),
            padding: const EdgeInsets.all(14),
            child: const Row(
              children: [
                Expanded(
                  child: Text(
                    'Escolha uma categoria e descubra receitas incríveis.',
                    style: TextStyle(fontSize: 14),
                  ),
                ),
                SizedBox(width: 10),
                Icon(Icons.restaurant_menu, size: 44, color: Color(0xFF5A34C9)),
              ],
            ),
          ),

          const SizedBox(height: 16),
          const Text(
            'Em destaque',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 10),

          _FeaturedRecipe(
            title: 'Rolo de carne recheado',
            description:
                'Carne suculenta recheada com queijo e espinafres, perfeita para um almoço especial.',
            imagePath: 'images/carne/rolodecarne.png',
            category: 'Carnes',
            onTap: () {
              Navigator.pushNamed(
                context,
                Routes.recipeDetail,
                arguments: const RecipeDetailArgs(
                  title: 'Rolo de carne recheado',
                  category: 'Carnes',
                  description:
                      'Carne suculenta recheada com queijo e espinafres, perfeita para um almoço especial.',
                  imagePath: 'images/carne/rolodecarne.png',
                ),
              );
            },
          ),
          const SizedBox(height: 12),

          _FeaturedRecipe(
            title: 'Medalhões de porco com molho cremoso',
            description:
                'Medalhões dourados com um molho cremoso e aromático, rápido e delicioso.',
            imagePath: 'images/carne/medalhoesdeporco.png',
            category: 'Carnes',
            onTap: () {
              Navigator.pushNamed(
                context,
                Routes.recipeDetail,
                arguments: const RecipeDetailArgs(
                  title: 'Medalhões de porco com molho cremoso',
                  category: 'Carnes',
                  description:
                      'Medalhões dourados com um molho cremoso e aromático, rápido e delicioso.',
                  imagePath: 'images/carne/medalhoesdeporco.png',
                ),
              );
            },
          ),
          const SizedBox(height: 12),

          _FeaturedRecipe(
            title: 'Robalo assado no forno',
            description:
                'Robalo assado com limão e ervas, leve, saudável e cheio de sabor.',
            imagePath: 'images/peixe/roubaloassadonoforno.png',
            category: 'Peixe e Marisco',
            onTap: () {
              Navigator.pushNamed(
                context,
                Routes.recipeDetail,
                arguments: const RecipeDetailArgs(
                  title: 'Robalo assado no forno',
                  category: 'Peixe e Marisco',
                  description:
                      'Robalo assado com limão e ervas, leve, saudável e cheio de sabor.',
                  imagePath: 'images/peixe/roubaloassadonoforno.png',
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _FeaturedRecipe extends StatelessWidget {
  final String title;
  final String description;
  final String imagePath;
  final String category;
  final VoidCallback onTap;

  const _FeaturedRecipe({
    required this.title,
    required this.description,
    required this.imagePath,
    required this.category,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(10),
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: const Color(0xFFEAEAEA)),
          color: Colors.white,
        ),
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.asset(
                imagePath,
                width: 72,
                height: 72,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) {
                  return Container(
                    width: 72,
                    height: 72,
                    color: const Color(0xFFE6E6E6),
                    child: const Icon(Icons.image_outlined, color: Colors.black26),
                  );
                },
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 12, color: Colors.black54),
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right),
          ],
        ),
      ),
    );
  }
}
