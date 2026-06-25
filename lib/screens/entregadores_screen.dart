import 'package:flutter/material.dart';
import 'package:new_project/models/entregador.dart';
import 'package:new_project/services/sistema_entregas.dart';

class EntregadoresScreen extends StatelessWidget {
  final SistemaEntregas sistema;
  final VoidCallback onAtualizar;

  const EntregadoresScreen({
    super.key,
    required this.sistema,
    required this.onAtualizar,
  });

  void _finalizar(BuildContext context, Entregador e) {
    final msg = sistema.finalizarEntrega(e.id);
    onAtualizar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        backgroundColor: Colors.green.shade700,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _atribuir(BuildContext context) {
    final msg = sistema.atribuirPedido();
    onAtualizar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        backgroundColor:
            msg.contains('atribuído') ? const Color(0xFF1565C0) : Colors.orange,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final disponiveis =
        sistema.entregadores.where((e) => e.disponivel).length;

    return SingleChildScrollView(
      physics: const ClampingScrollPhysics(),
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // ─── Resumo ─────────────────────────────────────────
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF1565C0), Color(0xFF1E88E5)],
              ),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _ResumoItem(
                  valor: '$disponiveis',
                  label: 'Disponíveis',
                  icone: Icons.check_circle_outline,
                  cor: Colors.greenAccent,
                ),
                Container(
                    width: 1, height: 40, color: Colors.white30),
                _ResumoItem(
                  valor: '${3 - disponiveis}',
                  label: 'Em entrega',
                  icone: Icons.directions_bike,
                  cor: Colors.orangeAccent,
                ),
                Container(
                    width: 1, height: 40, color: Colors.white30),
                _ResumoItem(
                  valor: '${sistema.totalPendentes}',
                  label: 'Na fila',
                  icone: Icons.list_alt,
                  cor: Colors.lightBlueAccent,
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Botão de atribuição rápida
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () => _atribuir(context),
              icon: const Icon(Icons.send),
              label: const Text('Atribuir próximo pedido da fila'),
              style: OutlinedButton.styleFrom(
                foregroundColor: const Color(0xFF1565C0),
                side: const BorderSide(color: Color(0xFF1565C0)),
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)),
              ),
            ),
          ),

          const SizedBox(height: 16),

          // ─── Cards dos entregadores ──────────────────────────
          ...sistema.entregadores
              .map((e) => _EntregadorCard(
                    entregador: e,
                    onFinalizar: () => _finalizar(context, e),
                  ))
              .toList(),
        ],
      ),
    );
  }
}

class _EntregadorCard extends StatelessWidget {
  final Entregador entregador;
  final VoidCallback onFinalizar;

  const _EntregadorCard({
    required this.entregador,
    required this.onFinalizar,
  });

  @override
  Widget build(BuildContext context) {
    final disponivel = entregador.disponivel;
    final pedido = entregador.pedidoAtual;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: disponivel
              ? Colors.green.shade200
              : Colors.orange.shade200,
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 6,
            offset: const Offset(0, 2),
          )
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Cabeçalho
            Row(
              children: [
                CircleAvatar(
                  radius: 24,
                  backgroundColor: disponivel
                      ? Colors.green.shade50
                      : Colors.orange.shade50,
                  child: Text(
                    entregador.avatar,
                    style: const TextStyle(fontSize: 22),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        entregador.nome,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Entregador #${entregador.id}',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade500,
                        ),
                      ),
                    ],
                  ),
                ),
                // Badge de status
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: disponivel
                        ? Colors.green.shade50
                        : Colors.orange.shade50,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: disponivel
                          ? Colors.green.shade400
                          : Colors.orange.shade400,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        disponivel
                            ? Icons.check_circle
                            : Icons.directions_bike,
                        size: 14,
                        color: disponivel
                            ? Colors.green.shade700
                            : Colors.orange.shade700,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        disponivel ? 'Disponível' : 'Em entrega',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: disponivel
                              ? Colors.green.shade700
                              : Colors.orange.shade700,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            // Detalhes do pedido atual
            if (pedido != null) ...[
              const SizedBox(height: 12),
              const Divider(height: 1),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.orange.shade50,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.inventory_2_outlined,
                            size: 14, color: Colors.orange.shade700),
                        const SizedBox(width: 4),
                        Text(
                          'Pedido ${pedido.id}',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                            color: Colors.orange.shade700,
                          ),
                        ),
                        const Spacer(),
                        Text(
                          pedido.horarioFormatado,
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.orange.shade600,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        Icon(Icons.place_outlined,
                            size: 13, color: Colors.grey.shade600),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            pedido.endereco,
                            style: const TextStyle(fontSize: 13),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(Icons.my_location,
                            size: 13, color: Colors.grey.shade500),
                        const SizedBox(width: 4),
                        Text(
                          '${pedido.latitude.toStringAsFixed(4)}, ${pedido.longitude.toStringAsFixed(4)}',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey.shade600,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: onFinalizar,
                  icon: const Icon(Icons.check, size: 18),
                  label: const Text('Finalizar Entrega'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green.shade600,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _ResumoItem extends StatelessWidget {
  final String valor;
  final String label;
  final IconData icone;
  final Color cor;

  const _ResumoItem({
    required this.valor,
    required this.label,
    required this.icone,
    required this.cor,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icone, color: cor, size: 22),
        const SizedBox(height: 4),
        Text(
          valor,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
        Text(
          label,
          style: const TextStyle(color: Colors.white70, fontSize: 11),
        ),
      ],
    );
  }
}
