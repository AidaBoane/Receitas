import 'package:flutter/material.dart';
import '../../../app/routes.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  static const List<_CategoryItem> _categories = [
    _CategoryItem(
      title: 'Carnes',
      imagePath: 'images/carne/carnes.jpg',
    ),
    _CategoryItem(
      title: 'Peixe e Marisco',
      imagePath: 'images/peixe/peixeemarisco.jpg',
    ),
    _CategoryItem(
      title: 'Massas',
      imagePath: 'images/massas/massas.png',
    ),
    _CategoryItem(
      title: 'Saladas',
      imagePath: 'images/saladas/saladas.png',
    ),
    _CategoryItem(
      title: 'Sopas',
      imagePath: 'images/sopa/sopas.png',
    ),
    _CategoryItem(
      title: 'Vegetariana',
      imagePath: 'images/vegetarianas/vegetarianas.png',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Receitas'),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Categoria',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 14),

          ..._categories.map(
            (c) => Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: InkWell(
                borderRadius: BorderRadius.circular(12),
                onTap: () {
                  Navigator.pushNamed(
                    context,
                    Routes.recipes,
                    arguments: c.title,
                  );
                },
                child: Container(
                  height: 84,
                  decoration: BoxDecoration(
                    color: const Color(0xFFF6EEF9),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.asset(
                          c.imagePath,
                          width: 60,
                          height: 60,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) {
                            return Container(
                              width: 60,
                              height: 60,
                              color: const Color(0xFFE6E6E6),
                              child: const Icon(
                                Icons.image_outlined,
                                color: Colors.black26,
                              ),
                            );
                          },
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Text(
                          c.title,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CategoryItem {
  final String title;
  final String imagePath;

  const _CategoryItem({
    required this.title,
    required this.imagePath,
  });
}
