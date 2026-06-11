import 'dart:math';
import 'package:flutter/foundation.dart';
import '../model/consulta_buro.dart';
import '../services/supabase_service.dart';

class BuroViewModel extends ChangeNotifier {
  final SupabaseService _api;

  BuroViewModel(this._api);

  ConsultaBuro? _ultimaConsulta;
  ConsultaBuro? get ultimaConsulta => _ultimaConsulta;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  bool _consentimientoFirmado = false;
  bool get consentimientoFirmado => _consentimientoFirmado;

  Future<ConsultaBuro?> buscarConsultaReciente(String documento) async {
    try {
      final data = await _api.getConsultasBuro(documento);
      if (data.isNotEmpty) {
        final consulta = ConsultaBuro.fromJson(data.first);
        if (consulta.puedeReutilizar) return consulta;
      }
    } catch (_) {}
    return null;
  }

  Future<void> firmarConsentimiento() async {
    await Future.delayed(const Duration(milliseconds: 500));
    _consentimientoFirmado = true;
    notifyListeners();
  }

  Future<ConsultaBuro?> consultar(String documento, String? nombreCliente) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    await Future.delayed(const Duration(seconds: 3));

    final rng = Random(documento.hashCode);
    final enListaNegra = rng.nextDouble() < 0.1;
    final calificaciones = ['A', 'B', 'C', 'D', 'E'];
    final calif = calificaciones[rng.nextInt(calificaciones.length)];
    final deuda = rng.nextDouble() * 50000;
    final entidades = rng.nextInt(8) + 1;
    final mora = calif == 'A' || calif == 'B' ? 0 : rng.nextInt(120);

    String? interpretacion;
    if (enListaNegra) {
      interpretacion = 'El cliente aparece en listas de restricción del sistema financiero. No es posible continuar la evaluación.';
    } else if (calif == 'A' || calif == 'B') {
      interpretacion = 'El cliente tiene historial en $entidades entidades con deuda total de S/ ${deuda.toStringAsFixed(0)}. Sin mora histórica. Recomendación: proceder con la evaluación.';
    } else if (calif == 'C') {
      interpretacion = 'El cliente tiene $entidades entidades reportadas con deuda de S/ ${deuda.toStringAsFixed(0)}. Mora de $mora días. Recomendación: evaluar con garantías.';
    } else {
      interpretacion = 'El cliente presenta $entidades entidades con deuda total de S/ ${deuda.toStringAsFixed(0)} y mora de $mora días. Recomendación: requiere análisis de comité.';
    }

    try {
      final result = await _api.crearConsultaBuro({
        'documento': documento,
        'nombre_cliente': nombreCliente,
        'calificacion_sbs': enListaNegra ? null : calif,
        'entidades_deuda': entidades,
        'deuda_total': deuda,
        'mayor_deuda': deuda * 0.6,
        'dias_mayor_mora': mora,
        'interpretacion': interpretacion,
        'en_lista_negra': enListaNegra,
        'motivo_bloqueo': enListaNegra ? 'Registrado en lista de inhabilitados SBS' : null,
        'consentimiento_ok': _consentimientoFirmado,
      });
      _ultimaConsulta = ConsultaBuro.fromJson(result);
    } catch (e) {
      _errorMessage = e.toString();
    }

    _isLoading = false;
    notifyListeners();
    return _ultimaConsulta;
  }

  void reset() {
    _ultimaConsulta = null;
    _consentimientoFirmado = false;
    _errorMessage = null;
    notifyListeners();
  }
}
