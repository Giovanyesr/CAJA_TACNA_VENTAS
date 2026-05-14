class ClienteVisita {
  final String nombre;
  final String tipoGestion; // renovacion / nuevo / cobranza
  final String estado; // pendiente / visitado

  ClienteVisita({
    required this.nombre,
    required this.tipoGestion,
    required this.estado,
  });
}
