import 'dart:math';

class GeneratorApi {
  final Random _random = Random();

  Future<String> generate(String prompt) async {
    final int delayMs = 2000 + _random.nextInt(1200);
    await Future.delayed(Duration(milliseconds: delayMs));
    final bool shouldFail = _random.nextBool();
    if (shouldFail) {
      throw Exception('Generation failed. Please try again.');
    }
    return 'https://images.unsplash.com/photo-1520975916090-3105956dac38?w=1200&q=80&auto=format&fit=crop';
  }
}
