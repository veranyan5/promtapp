import 'package:flutter_bloc/flutter_bloc.dart';
import '../api/generator_api.dart';
import 'generator_event.dart';
import 'generator_state.dart';

class GeneratorBloc extends Bloc<GeneratorEvent, GeneratorState> {
  GeneratorBloc(this._api) : super(const GeneratorIdle(prompt: '')) {
    on<StartGeneration>((event, emit) async {
      emit(GeneratorLoading(prompt: event.prompt));
      try {
        final String url = await _api.generate(event.prompt);
        emit(GeneratorSuccess(prompt: event.prompt, imageUrl: url));
      } catch (e) {
        emit(GeneratorError(prompt: event.prompt, message: e.toString()));
      }
    });
  }

  final GeneratorApi _api;
}
