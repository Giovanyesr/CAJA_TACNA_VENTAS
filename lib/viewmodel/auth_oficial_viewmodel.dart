import 'package:flutter/foundation.dart';

enum AuthState { loading, success, error, idle }

class AuthOficialViewModel extends ChangeNotifier {
  AuthState _state = AuthState.idle;
  AuthState get state => _state;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  Future<bool> login(String employeeCode, String pass) async {
    _state = AuthState.loading;
    notifyListeners();

    // Simulamos un delay de red
    await Future.delayed(const Duration(seconds: 1));

    // Permitir ingreso con cualquier dato no vacío según preferencia del usuario
    if (employeeCode.isNotEmpty && pass.isNotEmpty) {
      _state = AuthState.success;
      _errorMessage = null;
      notifyListeners();
      return true;
    } else {
      _state = AuthState.error;
      _errorMessage = "Ingrese código y contraseña";
      notifyListeners();
      return false;
    }
  }

  void resetState() {
    _state = AuthState.idle;
    _errorMessage = null;
    notifyListeners();
  }
}
