import 'package:flutter/foundation.dart';
import '../model/cliente_visita.dart';

class CarteraViewModel extends ChangeNotifier {
  // Datos hardcodeados según S9 (mínimo 5 clientes)
  final List<ClienteVisita> _clientes = [
    ClienteVisita(nombre: "Carlos Mendoza", tipoGestion: "Renovación", estado: "Visitado"),
    ClienteVisita(nombre: "Ana Espinoza", tipoGestion: "Cobranza", estado: "Pendiente"),
    ClienteVisita(nombre: "Roberto Luján", tipoGestion: "Nuevo", estado: "Pendiente"),
    ClienteVisita(nombre: "María Paredes", tipoGestion: "Renovación", estado: "Visitado"),
    ClienteVisita(nombre: "Julio Castro", tipoGestion: "Cobranza", estado: "Pendiente"),
  ];

  List<ClienteVisita> get clientes => _clientes;

  int get totalVisitas => _clientes.length;
  int get visitasRealizadas => _clientes.where((c) => c.estado == "Visitado").length;

  void logout() {
    notifyListeners();
  }
}
