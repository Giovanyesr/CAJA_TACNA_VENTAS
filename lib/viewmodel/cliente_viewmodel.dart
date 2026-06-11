import 'package:flutter/foundation.dart';
import '../model/ficha_campo.dart';
import '../services/supabase_service.dart';

class ClienteViewModel extends ChangeNotifier {
  final SupabaseService _api;

  List<PerfilCliente> _clientes = [];
  List<PerfilCliente> get clientes => _clientes;

  Map<String, dynamic>? _clienteDetalle;
  Map<String, dynamic>? get clienteDetalle => _clienteDetalle;

  bool _isLoading = false;
  bool get isLoading => _isLoading;
  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  ClienteViewModel(this._api);

  Future<void> loadClientes() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();
    try {
      final data = await _api.getClientes();
      _clientes = (data['clientes'] as List)
          .map((j) => PerfilCliente.fromJson(j))
          .toList();
    } catch (e) {
      _errorMessage = e.toString();
    }
    _isLoading = false;
    notifyListeners();
  }

  Future<void> loadCliente(String id) async {
    _isLoading = true;
    notifyListeners();
    try {
      _clienteDetalle = await _api.getCliente(id);
    } catch (e) {
      _errorMessage = e.toString();
    }
    _isLoading = false;
    notifyListeners();
  }
}
