sealed class GeneratorEvent {}

class StartGeneration extends GeneratorEvent {
  StartGeneration(this.prompt, {this.isRetry = false});
  final String prompt;
  final bool isRetry;
}
