import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/bloc.dart';
import 'package:prompt_app/extensions/single_tap_extension.dart';
import 'widgets/loading_view.dart';
import 'widgets/success_view.dart';
import 'widgets/error_view.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key});

  void _retry(BuildContext context) {
    final state = context.read<GeneratorBloc>().state;
    final String prompt = state.prompt;
    context.read<GeneratorBloc>().add(StartGeneration(prompt, isRetry: true));
  }

  void _newPrompt(BuildContext context) {
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Result')),
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        behavior: HitTestBehavior.opaque,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: BlocBuilder<GeneratorBloc, GeneratorState>(
            builder: (context, state) {
              Widget content;
              if (state is GeneratorLoading) {
                content = const LoadingView();
              } else if (state is GeneratorSuccess) {
                content = SuccessView(
                  imageUrl: state.imageUrl,
                  prompt: state.prompt,
                );
              } else if (state is GeneratorError) {
                content = ErrorView(message: state.message);
              } else {
                content = const LoadingView();
              }

              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(child: content),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: _retry.singleTap(context),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 14),
                          ),
                          child: const Text('Try another'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: FilledButton(
                          onPressed: _newPrompt.singleTap(context),
                          style: FilledButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 14),
                          ),
                          child: const Text('New prompt'),
                        ),
                      ),
                    ],
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
