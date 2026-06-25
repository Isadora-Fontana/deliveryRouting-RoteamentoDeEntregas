import 'package:flutter/material.dart';
import 'package:new_project/screens/entregadores_screen.dart';
import 'package:new_project/screens/historico_screen.dart';
import 'package:new_project/screens/pedidos_screen.dart';
import 'package:new_project/services/sistema_entregas.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
 
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}
 
class _HomeScreenState extends State<HomeScreen> {
  final SistemaEntregas _sistema = SistemaEntregas();
  int _abaSelecionada = 0;
 
  void _atualizar() => setState(() {});
 
  @override
  Widget build(BuildContext context) {
    final telas = [
      PedidosScreen(sistema: _sistema, onAtualizar: _atualizar),
      EntregadoresScreen(sistema: _sistema, onAtualizar: _atualizar),
      HistoricoScreen(sistema: _sistema),
    ];
 
    return Scaffold(
      backgroundColor: const Color(0xFFF0F4FF),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1565C0),
        foregroundColor: Colors.white,
        elevation: 0,
        title: Row(
          children: [
            const Icon(Icons.local_shipping, size: 22),
            const SizedBox(width: 8),
            const Text(
              'EntregasCWB',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
          ],
        ),
        actions: [
          // Badges de resumo rápido
          _BadgeResumo(
            icone: Icons.inbox,
            valor: _sistema.totalPendentes,
            cor: Colors.orange,
          ),
          const SizedBox(width: 4),
          _BadgeResumo(
            icone: Icons.check_circle,
            valor: _sistema.totalEntregues,
            cor: Colors.green,
          ),
          const SizedBox(width: 12),
        ],
      ),
      body: telas[_abaSelecionada],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _abaSelecionada,
        onDestinationSelected: (i) => setState(() => _abaSelecionada = i),
        backgroundColor: Colors.white,
        indicatorColor: const Color(0xFFBBD6FB),
        destinations: [
          NavigationDestination(
            icon: Badge(
              isLabelVisible: _sistema.totalPendentes > 0,
              label: Text('${_sistema.totalPendentes}'),
              child: const Icon(Icons.list_alt_outlined),
            ),
            selectedIcon: const Icon(Icons.list_alt),
            label: 'Pedidos',
          ),
          const NavigationDestination(
            icon: Icon(Icons.people_outline),
            selectedIcon: Icon(Icons.people),
            label: 'Entregadores',
          ),
          NavigationDestination(
            icon: Badge(
              isLabelVisible: _sistema.totalEntregues > 0,
              label: Text('${_sistema.totalEntregues}'),
              child: const Icon(Icons.history_outlined),
            ),
            selectedIcon: const Icon(Icons.history),
            label: 'Histórico',
          ),
        ],
      ),
    );
  }
}
 
class _BadgeResumo extends StatelessWidget {
  final IconData icone;
  final int valor;
  final Color cor;
 
  const _BadgeResumo({
    required this.icone,
    required this.valor,
    required this.cor,
  });
 
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icone, size: 16, color: cor),
        const SizedBox(width: 2),
        Text(
          '$valor',
          style: TextStyle(
            color: cor,
            fontWeight: FontWeight.bold,
            fontSize: 13,
          ),
        ),
      ],
    );
  }
}