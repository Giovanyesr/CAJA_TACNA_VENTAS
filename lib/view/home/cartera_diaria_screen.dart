import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../viewmodel/cartera_viewmodel.dart';
import '../../viewmodel/auth_oficial_viewmodel.dart';

class CarteraDiariaScreen extends StatelessWidget {
  const CarteraDiariaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final carteraViewModel = context.watch<CarteraViewModel>();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Cartera Diaria"),
        actions: [
          IconButton(
            icon: const Icon(Icons.exit_to_app),
            onPressed: () {
              context.read<AuthOficialViewModel>().resetState();
              Navigator.pushReplacementNamed(context, '/');
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            color: Theme.of(context).colorScheme.primaryContainer.withAlpha(50),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildStatColumn("Total Visitas", carteraViewModel.totalVisitas.toString()),
                _buildStatColumn("Realizadas", carteraViewModel.visitasRealizadas.toString()),
                _buildStatColumn("Pendientes", (carteraViewModel.totalVisitas - carteraViewModel.visitasRealizadas).toString()),
              ],
            ),
          ),
          Expanded(
            child: ListView.separated(
              itemCount: carteraViewModel.clientes.length,
              separatorBuilder: (_, _) => const Divider(height: 1),
              itemBuilder: (context, index) {
                final cliente = carteraViewModel.clientes[index];
                return ListTile(
                  leading: CircleAvatar(
                    backgroundColor: cliente.estado == "Visitado" ? Colors.green : Colors.orange,
                    child: Icon(
                      cliente.estado == "Visitado" ? Icons.check : Icons.schedule,
                      color: Colors.white,
                      size: 20,
                    ),
                  ),
                  title: Text(cliente.nombre, style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text("Gestión: ${cliente.tipoGestion}"),
                  trailing: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: cliente.estado == "Visitado" ? Colors.green.withAlpha(40) : Colors.orange.withAlpha(40),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      cliente.estado.toUpperCase(),
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: cliente.estado == "Visitado" ? Colors.green : Colors.orange,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatColumn(String label, String value) {
    return Column(
      children: [
        Text(value, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
      ],
    );
  }
}
