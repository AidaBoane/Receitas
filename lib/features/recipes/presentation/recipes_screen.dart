import 'package:flutter/material.dart';
import '../../../app/routes.dart';
import '../../../core/widgets/recipe_card.dart';
import 'recipe_detail_screen.dart';

class RecipesScreen extends StatelessWidget {
  const RecipesScreen({super.key});

  static const Map<String, List<_RecipeItem>> _recipesByCategory = {
    'Carnes': [
      _RecipeItem(
        title: 'Rolo de carne recheado',
        imagePath: 'images/carne/rolodecarne.png',
        description:
            'Um rolo de carne suculento, recheado e assado no forno, perfeito para um almoço especial.',
      ),
      _RecipeItem(
        title: 'Medalhões de porco com molho cremoso',
        imagePath: 'images/carne/medalhoesdeporco.png',
        description:
            'Medalhões de porco  com um molho cremoso e aromático, ideal para uma refeição reconfortante.',
      ),
    ],
    'Peixe e Marisco': [
      _RecipeItem(
        title: 'Robalo assado no forno',
        imagePath: 'images/peixe/roubaloassadonoforno.png',
        description:
            'Robalo assado com temperos simples e saborosos, leve e saboroso.',
      ),
    ],
    'Massas': [
      _RecipeItem(
        title: 'Massa com molho de tomate',
        imagePath: 'images/massas/massacomtomate.png',
        description:
            'Massa clássica com molho de tomate caseiro, simples, rápida e deliciosa.',
      ),
    ],
    'Saladas': [
      _RecipeItem(
        title: 'Salada grega',
        imagePath: 'images/saladas/saladagrega.png',
        description:
            'Uma salada fresca com legumes, queijo e sabores mediterrânicos',
      ),
      _RecipeItem(
        title: 'Salada de burrata',
        imagePath: 'images/saladas/saladaburrata.png',
        description:
            'Salada leve e cremosa com burrata, ideal para dias quentes',
      ),
    ],
    'Sopas': [
      _RecipeItem(
        title: 'Creme de cenoura',
        imagePath: 'images/sopa/cremedecenoura.png',
        description:
            'Um creme suave e nutritivo, perfeito para aquecer e confortar.',
      ),
      _RecipeItem(
        title: 'Creme de ervilhas',
        imagePath: 'images/sopa/cremedeervilhas.png',
        description:
            'Sopa cremosa e delicada, com um sabor leve e muito agradável',
      ),
    ],
    'Vegetariana': [
      _RecipeItem(
        title: 'Legumes assados no forno',
        imagePath: 'images/vegetarianas/legumesgrelhados.png',
        description:
            'Legumes assados com ervas e azeite, cheios de sabor e cor.',
      ),
            _RecipeItem(
        title: 'Humus',
        imagePath: 'images/vegetarianas/humus.png',
        description:
            'Pasta cremosa de grão-de-bico, perfeita para barrar ou acompanhar com pão e legumes.',
      ),

    ],
  };

  @override
  Widget build(BuildContext context) {
    final category =
        (ModalRoute.of(context)?.settings.arguments as String?) ?? 'Receitas';

    final recipes = _recipesByCategory[category] ?? const <_RecipeItem>[];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Receitas'),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            category,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 2),
          const Text('Receitas', style: TextStyle(color: Colors.black54)),
          const SizedBox(height: 14),
          if (recipes.isEmpty)
            const Padding(
              padding: EdgeInsets.only(top: 40),
              child: Center(
                child: Text(
                  'Sem receitas nesta categoria.',
                  style: TextStyle(color: Colors.black54),
                ),
              ),
            )
          else
            ...recipes.map(
              (r) => Padding(
                padding: const EdgeInsets.only(bottom: 14),
                child: RecipeCard(
                  title: r.title,
                  description: r.description,
                  imagePath: r.imagePath,
                  onPressed: () {
                    Navigator.pushNamed(
                      context,
                      Routes.recipeDetail,
                      arguments: RecipeDetailArgs(
                        title: r.title,
                        category: category,
                        description: r.description,
                        imagePath: r.imagePath,
                      ),
                    );
                  },
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _RecipeItem {
  final String title;
  final String description;
  final String imagePath;

  const _RecipeItem({
    required this.title,
    required this.description,
    required this.imagePath,
  });
}
