import 'package:flutter/material.dart';

class RecipeStepsArgs {
  final String title;
  final List<String> steps;

  const RecipeStepsArgs({
    required this.title,
    required this.steps,
  });
}

class RecipeStepsScreen extends StatefulWidget {
  const RecipeStepsScreen({super.key});

  @override
  State<RecipeStepsScreen> createState() => _RecipeStepsScreenState();
}

class _RecipeStepsScreenState extends State<RecipeStepsScreen> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)?.settings.arguments;

    final data = args is RecipeStepsArgs
        ? args
        : const RecipeStepsArgs(
            title: 'Receita',
            steps: ['Sem passos disponíveis.'],
          );

    final steps = data.steps.isNotEmpty ? data.steps : ['Sem passos disponíveis.'];
    final isFirst = _index == 0;
    final isLast = _index == steps.length - 1;

    return Scaffold(
      appBar: AppBar(
        title: Text(data.title),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Passo ${_index + 1} de ${steps.length}',
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 12),

            Expanded(
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  border: Border.all(color: const Color(0xFFEAEAEA)),
                  borderRadius: BorderRadius.circular(12),
                  color: Colors.white,
                ),
                child: Align(
                  alignment: Alignment.topLeft,
                  child: Text(
                    steps[_index],
                    style: const TextStyle(fontSize: 15, height: 1.4),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 14),

            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: isFirst
                        ? null
                        : () => setState(() => _index--),
                    child: const Text('Anterior'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: isLast
                        ? null
                        : () => setState(() => _index++),
                    child: const Text('Próximo'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
