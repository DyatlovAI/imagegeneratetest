import 'package:equatable/equatable.dart';

abstract class AppState extends Equatable {
  const AppState();

  @override
  List<Object?> get props => [];
}

class PromptState extends AppState {
  final String? savedPrompt;

  const PromptState({this.savedPrompt});

  @override
  List<Object?> get props => [savedPrompt];
}

class GeneratingState extends AppState {
  final String prompt;

  const GeneratingState(this.prompt);

  @override
  List<Object?> get props => [prompt];
}

class ResultState extends AppState {
  final String prompt;
  final String imageUrl;

  const ResultState({
    required this.prompt,
    required this.imageUrl,
  });

  @override
  List<Object?> get props => [prompt, imageUrl];
}

class ErrorState extends AppState {
  final String prompt;
  final String errorMessage;

  const ErrorState({
    required this.prompt,
    required this.errorMessage,
  });

  @override
  List<Object?> get props => [prompt, errorMessage];
}

