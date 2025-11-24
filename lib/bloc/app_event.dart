import 'package:equatable/equatable.dart';

abstract class AppEvent extends Equatable {
  const AppEvent();

  @override
  List<Object?> get props => [];
}

class PromptSubmitted extends AppEvent {
  final String prompt;

  const PromptSubmitted(this.prompt);

  @override
  List<Object?> get props => [prompt];
}

class GenerateImage extends AppEvent {
  const GenerateImage();
}

class TryAnother extends AppEvent {
  const TryAnother();
}

class NewPrompt extends AppEvent {
  const NewPrompt();
}

class RetryGeneration extends AppEvent {
  const RetryGeneration();
}

