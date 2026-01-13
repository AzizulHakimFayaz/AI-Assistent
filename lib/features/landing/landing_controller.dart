import '../../app_imports.dart';

// Riverpod Provider Definition
final landingControllerProvider =
    ChangeNotifierProvider<LandingController>((ref) => LandingController());

enum LandingState { idle, loading, success, error }

class LandingController extends ChangeNotifier {
  final GroqService _groqService = GroqService();

  LandingState _state = LandingState.idle;
  LandingState get state => _state;

  JijiResponse? _response;
  JijiResponse? get response => _response;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  Future<void> generateResponse(String query) async {
    if (query.trim().isEmpty) return;

    _state = LandingState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      final result = await _groqService.fetchResponse(query);
      _response = result;
      _state = LandingState.success;
    } catch (e) {
      _state = LandingState.error;
      _errorMessage = "Something went wrong. Please try again.";
    }

    notifyListeners();
  }
}
