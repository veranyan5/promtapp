sealed class GeneratorState {
  const GeneratorState({required this.prompt});
  final String prompt;
}

class GeneratorIdle extends GeneratorState {
  const GeneratorIdle({required super.prompt});
}

class GeneratorLoading extends GeneratorState {
  const GeneratorLoading({required super.prompt});
}

class GeneratorSuccess extends GeneratorState {
  const GeneratorSuccess({required super.prompt, required this.imageUrl});
  final String imageUrl;
}

class GeneratorError extends GeneratorState {
  const GeneratorError({required super.prompt, required this.message});
  final String message;
}
