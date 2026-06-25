import 'package:flutter/material.dart';
import 'package:new_project/models/pedido.dart';
import 'package:new_project/services/sistema_entregas.dart';

class PedidosScreen extends StatefulWidget {
  final SistemaEntregas sistema;
  final VoidCallback onAtualizar;

  const PedidosScreen({
    super.key,
    required this.sistema,
    required this.onAtualizar,
  });

  @override
  State<PedidosScreen> createState() => _PedidosScreenState();
}

class _PedidosScreenState extends State<PedidosScreen> {
  final _enderecoCtrl = TextEditingController();
  final _latCtrl = TextEditingController();
  final _lngCtrl = TextEditingController();
  Prioridade _prioridadeSelecionada = Prioridade.normal;
  final _formKey = GlobalKey<FormState>();

  // Endereços de exemplo para facilitar testes
  static const _exemplos = [
    ('Av. do CPA, Cuiabá', '-15.5606', '-56.0730'),
    ('Rua Filinto Müller, Cuiabá', '-15.5961', '-56.0971'),
    ('Av. Beira Rio, Várzea Grande', '-15.6470', '-56.1310'),
    ('Rua Júlio Campos, Várzea Grande', '-15.6522', '-56.1388'),
  ];

  void _preencherExemplo(int index) {
    final ex = _exemplos[index];
    _enderecoCtrl.text = ex.$1;
    _latCtrl.text = ex.$2;
    _lngCtrl.text = ex.$3;
    setState(() {});
  }

  void _adicionarPedido() {
    if (!_formKey.currentState!.validate()) return;

    widget.sistema.inserirPedido(
      endereco: _enderecoCtrl.text.trim(),
      latitude: double.parse(_latCtrl.text.trim()),
      longitude: double.parse(_lngCtrl.text.trim()),
      prioridade: _prioridadeSelecionada,
    );

    _enderecoCtrl.clear();
    _latCtrl.clear();
    _lngCtrl.clear();
    setState(() => _prioridadeSelecionada = Prioridade.normal);
    widget.onAtualizar();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Pedido adicionado à fila!'),
        backgroundColor: Color(0xFF1565C0),
        duration: Duration(seconds: 2),
      ),
    );
  }

  void _atribuirProximo() {
    final msg = widget.sistema.atribuirPedido();
    setState(() {});
    widget.onAtualizar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        backgroundColor:
            msg.contains('atribuído') ? Colors.green : Colors.orange,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pendentes = widget.sistema.pedidosPendentes;

    return SingleChildScrollView(
      physics: const ClampingScrollPhysics(),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          // ─── Formulário ───────────────────────────────────────
          _SectionCard(
            titulo: 'Novo Pedido',
            icone: Icons.add_box_outlined,
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Atalhos de endereço
                  const Text(
                    'Endereços de exemplo:',
                    style: TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                  const SizedBox(height: 6),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: List.generate(
                      _exemplos.length,
                      (i) => ActionChip(
                        label: Text(
                          _exemplos[i].$1.split(',').first,
                          style: const TextStyle(fontSize: 11),
                        ),
                        onPressed: () => _preencherExemplo(i),
                        backgroundColor: const Color(0xFFE3EEFF),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),

                  TextFormField(
                    controller: _enderecoCtrl,
                    decoration: _inputDeco('Endereço', Icons.place_outlined),
                    validator: (v) =>
                        v == null || v.isEmpty ? 'Informe o endereço' : null,
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: _latCtrl,
                          keyboardType: const TextInputType.numberWithOptions(
                              decimal: true, signed: true),
                          decoration:
                              _inputDeco('Latitude', Icons.explore_outlined),
                          validator: (v) {
                            if (v == null || v.isEmpty) return 'Obrigatório';
                            if (double.tryParse(v) == null) return 'Inválido';
                            return null;
                          },
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: TextFormField(
                          controller: _lngCtrl,
                          keyboardType: const TextInputType.numberWithOptions(
                              decimal: true, signed: true),
                          decoration:
                              _inputDeco('Longitude', Icons.explore_outlined),
                          validator: (v) {
                            if (v == null || v.isEmpty) return 'Obrigatório';
                            if (double.tryParse(v) == null) return 'Inválido';
                            return null;
                          },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // Seletor de prioridade
                  const Text('Prioridade:',
                      style: TextStyle(fontWeight: FontWeight.w600)),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      _PrioridadeChip(
                        label: 'Normal',
                        cor: const Color(0xFF1565C0),
                        selecionado:
                            _prioridadeSelecionada == Prioridade.normal,
                        onTap: () => setState(
                            () => _prioridadeSelecionada = Prioridade.normal),
                      ),
                      const SizedBox(width: 10),
                      _PrioridadeChip(
                        label: '⚡ Alta',
                        cor: Colors.red.shade700,
                        selecionado: _prioridadeSelecionada == Prioridade.alta,
                        onTap: () => setState(
                            () => _prioridadeSelecionada = Prioridade.alta),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: _adicionarPedido,
                      icon: const Icon(Icons.add),
                      label: const Text('Adicionar à Fila'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF1565C0),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10)),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 16),

          // ─── Fila de Pedidos ──────────────────────────────────
          _SectionCard(
            titulo: 'Fila de Pedidos (${pendentes.length})',
            icone: Icons.queue,
            acaoBotao: pendentes.isNotEmpty
                ? TextButton.icon(
                    onPressed: _atribuirProximo,
                    icon: const Icon(Icons.send, size: 16),
                    label: const Text('Atribuir próximo'),
                  )
                : null,
            child: pendentes.isEmpty
                ? const _EstadoVazio(mensagem: 'Nenhum pedido na fila')
                : Column(
                    children: pendentes
                        .asMap()
                        .entries
                        .map((e) => _PedidoTile(
                              pedido: e.value,
                              posicao: e.key + 1,
                            ))
                        .toList(),
                  ),
          ),
        ],
      ),
    );
  }

  InputDecoration _inputDeco(String label, IconData icone) => InputDecoration(
        labelText: label,
        prefixIcon: Icon(icone, size: 18),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        filled: true,
        fillColor: Colors.white,
      );

  @override
  void dispose() {
    _enderecoCtrl.dispose();
    _latCtrl.dispose();
    _lngCtrl.dispose();
    super.dispose();
  }
}

// ─── Widgets auxiliares ─────────────────────────────────────────

class _PedidoTile extends StatelessWidget {
  final Pedido pedido;
  final int posicao;

  const _PedidoTile({required this.pedido, required this.posicao});

  @override
  Widget build(BuildContext context) {
    final isAlta = pedido.prioridade == Prioridade.alta;
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: isAlta ? Colors.red.shade200 : Colors.blue.shade100,
        ),
      ),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor:
              isAlta ? Colors.red.shade50 : Colors.blue.shade50,
          child: Text(
            '$posicao',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: isAlta ? Colors.red.shade700 : Colors.blue.shade700,
            ),
          ),
        ),
        title: Text(
          pedido.endereco,
          style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
        ),
        subtitle: Text(
          '${pedido.id} · ${pedido.horarioFormatado}',
          style: const TextStyle(fontSize: 12),
        ),
        trailing: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: isAlta ? Colors.red.shade50 : Colors.blue.shade50,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: isAlta ? Colors.red.shade300 : Colors.blue.shade300,
            ),
          ),
          child: Text(
            isAlta ? '⚡ Alta' : 'Normal',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.bold,
              color: isAlta ? Colors.red.shade700 : Colors.blue.shade700,
            ),
          ),
        ),
      ),
    );
  }
}

class _PrioridadeChip extends StatelessWidget {
  final String label;
  final Color cor;
  final bool selecionado;
  final VoidCallback onTap;

  const _PrioridadeChip({
    required this.label,
    required this.cor,
    required this.selecionado,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: selecionado ? cor : Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: cor, width: 1.5),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: selecionado ? Colors.white : cor,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  final String titulo;
  final IconData icone;
  final Widget child;
  final Widget? acaoBotao;

  const _SectionCard({
    required this.titulo,
    required this.icone,
    required this.child,
    this.acaoBotao,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 8, 12),
            child: Row(
              children: [
                Icon(icone, size: 18, color: const Color(0xFF1565C0)),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    titulo,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                      color: Color(0xFF1A237E),
                    ),
                  ),
                ),
                if (acaoBotao != null) acaoBotao!,
              ],
            ),
          ),
          const Divider(height: 1),
          Padding(
            padding: const EdgeInsets.all(14),
            child: child,
          ),
        ],
      ),
    );
  }
}

class _EstadoVazio extends StatelessWidget {
  final String mensagem;
  const _EstadoVazio({required this.mensagem});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Center(
        child: Column(
          children: [
            Icon(Icons.inbox_outlined, size: 40, color: Colors.grey.shade400),
            const SizedBox(height: 8),
            Text(
              mensagem,
              style:
                  TextStyle(color: Colors.grey.shade500, fontSize: 13),
            ),
          ],
        ),
      ),
    );
  }
}
