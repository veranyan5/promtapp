import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'api/generator_api.dart';
import 'bloc/bloc.dart';
import 'ui/prompt_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => GeneratorBloc(GeneratorApi()),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Prompt App',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
          useMaterial3: true,
        ),
        home: const PromptScreen(),
      ),
    );
  }
}
