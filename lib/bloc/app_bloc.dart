import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/api/mock_api.dart';
import 'app_event.dart';
import 'app_state.dart';

class AppBloc extends Bloc<AppEvent, AppState> {
  final MockApi _api = MockApi();
  String? _currentPrompt;

  AppBloc() : super(const PromptState()) {
    on<PromptSubmitted>(_onPromptSubmitted);
    on<GenerateImage>(_onGenerateImage);
    on<TryAnother>(_onTryAnother);
    on<NewPrompt>(_onNewPrompt);
    on<RetryGeneration>(_onRetryGeneration);
  }

  void _onPromptSubmitted(PromptSubmitted event, Emitter<AppState> emit) {
    _currentPrompt = event.prompt;
    emit(GeneratingState(event.prompt));
    add(const GenerateImage());
  }

  Future<void> _onGenerateImage(
    GenerateImage event,
    Emitter<AppState> emit,
  ) async {
    if (_currentPrompt == null) return;

    try {
      final imageUrl = await _api.generate(_currentPrompt!);
      emit(ResultState(prompt: _currentPrompt!, imageUrl: imageUrl));
    } catch (e) {
      emit(ErrorState(
        prompt: _currentPrompt!,
        errorMessage: e.toString().replaceAll('Exception: ', ''),
      ));
    }
  }

  void _onTryAnother(TryAnother event, Emitter<AppState> emit) {
    if (_currentPrompt == null) return;
    emit(GeneratingState(_currentPrompt!));
    add(const GenerateImage());
  }

  void _onNewPrompt(NewPrompt event, Emitter<AppState> emit) {
    final savedPrompt = _currentPrompt;
    emit(PromptState(savedPrompt: savedPrompt));
  }

  void _onRetryGeneration(RetryGeneration event, Emitter<AppState> emit) {
    if (_currentPrompt == null) return;
    emit(GeneratingState(_currentPrompt!));
    add(const GenerateImage());
  }
}

