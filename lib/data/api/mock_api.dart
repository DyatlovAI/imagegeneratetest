import 'dart:math';

class MockApi {

  static const String _placeholderImageUrl =
      'https://place.dog/400/400';
  Future<String> generate(String prompt) async {
    final delay = 2000 + Random().nextInt(1000);
    await Future.delayed(Duration(milliseconds: delay));

    if (Random().nextBool()) {
      throw Exception('Failed to generate image. Please try again.');
    }
    return _placeholderImageUrl;
  }
}

