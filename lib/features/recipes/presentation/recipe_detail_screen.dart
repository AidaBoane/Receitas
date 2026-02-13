import 'package:flutter/material.dart';
import '../../../app/routes.dart';
import 'recipe_steps_screen.dart';

class RecipeDetailArgs {
  final String title;
  final String category;
  final String description;
  final String? imagePath;

  const RecipeDetailArgs({
    required this.title,
    required this.category,
    required this.description,
    this.imagePath,
  });
}

class RecipeDetailScreen extends StatelessWidget {
  const RecipeDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)?.settings.arguments;

    
    final data = args is RecipeDetailArgs
        ? args
        : const RecipeDetailArgs(
            title: 'Receita',
            category: 'Receitas',
            description: 'Sem detalhes disponíveis.',
          );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Receita'),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: (data.imagePath != null && data.imagePath!.isNotEmpty)
                ? Image.asset(
                    data.imagePath!,
                    height: 200,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => _placeholderImage(),
                  )
                : _placeholderImage(),
          ),
          const SizedBox(height: 14),
          Text(
            data.title,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 6),
          Text(
            data.category,
            style: const TextStyle(color: Colors.black54),
          ),
          const SizedBox(height: 12),
          const Text('Descrição', style: TextStyle(fontWeight: FontWeight.w700)),
          const SizedBox(height: 6),
          Text(data.description),

          const SizedBox(height: 16),

          // ✅ NOVO: passo a passo
          ElevatedButton(
            onPressed: () {
              final steps = _stepsByTitle[data.title] ??
                  const <String>[
                    'Sem passos definidos para esta receita.',
                  ];

              Navigator.pushNamed(
                context,
                Routes.recipeSteps,
                arguments: RecipeStepsArgs(
                  title: data.title,
                  steps: steps,
                ),
              );
            },
            child: const Text('Ver passo a passo'),
          ),
        ],
      ),
    );
  }

  Widget _placeholderImage() {
    return Container(
      height: 200,
      width: double.infinity,
      color: const Color(0xFFE6E6E6),
      child: const Icon(Icons.image_outlined, color: Colors.black26, size: 56),
    );
  }
}

const Map<String, List<String>> _stepsByTitle = {
  'Rolo de carne recheado': [
    'Pré-aqueça o forno a 200°C.',
    'Misture a carne picada com temperos a gosto.',
    'Abra a carne, coloque o recheio e enrole.',
    'Leve ao forno por 35–45 min, até dourar.',
    'Deixe repousar 5 min e sirva em fatias.',
  ],
  'Medalhões de porco com molho cremoso': [
    'Tempere os medalhões com sal e pimenta.',
    'Sele em frigideira quente até dourar dos dois lados.',
    'Retire a carne e faça o molho na mesma frigideira.',
    'Junte natas/creme e deixe engrossar ligeiramente.',
    'Volte a carne ao molho por 2–3 min e sirva.',
  ],
  'Robalo assado no forno': [
    'Pré-aqueça o forno a 190°C.',
    'Tempere o robalo com sal, limão e ervas.',
    'Coloque num tabuleiro com azeite e rodelas de limão.',
    'Asse 20–25 min (dependendo do tamanho).',
    'Sirva com legumes ou salada.',
  ],
  'Massa com molho de tomate': [
    'Cozinhe a massa em água com sal até ficar al dente.',
    'Refogue alho e cebola em azeite.',
    'Junte tomate e deixe apurar 10–15 min.',
    'Ajuste sal, pimenta e ervas.',
    'Misture a massa no molho e sirva.',
  ],
  'Salada grega': [
    'Corte tomate, pepino e cebola roxa.',
    'Junte azeitonas e queijo.',
    'Tempere com azeite, sal e orégãos.',
    'Misture bem e sirva fresca.',
  ],
  'Salada de burrata': [
    'Disponha folhas verdes e tomate num prato.',
    'Coloque a burrata por cima.',
    'Tempere com azeite, sal e pimenta.',
    'Finalize com manjericão e sirva.',
  ],
  'Creme de cenoura': [
    'Refogue cebola e alho em azeite.',
    'Junte cenoura em rodelas e água/ caldo.',
    'Cozinhe até a cenoura ficar macia.',
    'Triture até ficar cremoso.',
    'Ajuste temperos e sirva.',
  ],
  'Creme de ervilhas': [
    'Refogue cebola em azeite.',
    'Junte ervilhas e água/ caldo.',
    'Cozinhe 8–10 min.',
    'Triture até ficar cremoso.',
    'Ajuste temperos e sirva.',
  ],
  'Legumes assados no forno': [
    'Pré-aqueça o forno a 200°C.',
    'Corte legumes em pedaços semelhantes.',
    'Tempere com azeite, sal e ervas.',
    'Asse 25–35 min, mexendo a meio.',
    'Sirva quente.',
  ],
  'Humus': [
    'Escorra o grão-de-bico.',
    'Bata com tahine, limão, alho e azeite.',
    'Ajuste a textura com um pouco de água.',
    'Tempere com sal e cominhos.',
    'Sirva com azeite e paprika por cima.',
  ],
};
