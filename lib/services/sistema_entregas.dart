import 'package:new_project/models/entregador.dart';
import 'package:new_project/models/pedido.dart';
import 'package:new_project/structures/fila.dart';
import 'package:new_project/structures/pilha.dart';
/// Serviço central que gerencia pedidos, entregadores e histórico.
class SistemaEntregas {
  // Fila de alta prioridade — processada antes da normal
  final Fila<Pedido> _filaAlta = Fila();
 
  // Fila de prioridade normal
  final Fila<Pedido> _filaNormal = Fila();
 
  // Pilha de histórico de entregas concluídas
  final Pilha<Pedido> _historico = Pilha();
 
  // 3 entregadores fixos do sistema
  final List<Entregador> entregadores = [
    Entregador(id: 1, nome: 'Carlos Silva', avatar: '🧑'),
    Entregador(id: 2, nome: 'Ana Souza', avatar: '👩'),
    Entregador(id: 3, nome: 'Pedro Lima', avatar: '👨'),
  ];
 
  int _contadorId = 1;
 
  // ─── Pedidos ────────────────────────────────────────────────
 
  /// Insere um novo pedido na fila correta conforme a prioridade.
  void inserirPedido({
    required String endereco,
    required double latitude,
    required double longitude,
    required Prioridade prioridade,
  }) {
    final pedido = Pedido(
      id: 'P${_contadorId.toString().padLeft(3, '0')}',
      endereco: endereco,
      latitude: latitude,
      longitude: longitude,
      horarioSolicitacao: DateTime.now(),
      prioridade: prioridade,
    );
    _contadorId++;
 
    if (prioridade == Prioridade.alta) {
      _filaAlta.enqueue(pedido);
    } else {
      _filaNormal.enqueue(pedido);
    }
  }
 
  /// Retorna todos os pedidos pendentes (alta prioridade primeiro).
  List<Pedido> get pedidosPendentes => [
        ..._filaAlta.itens,
        ..._filaNormal.itens,
      ];
 
  int get totalPendentes => _filaAlta.tamanho + _filaNormal.tamanho;
 
  /// Retira o próximo pedido da fila (alta prioridade tem precedência).
  Pedido? _proximoPedido() {
    if (!_filaAlta.isEmpty) return _filaAlta.dequeue();
    if (!_filaNormal.isEmpty) return _filaNormal.dequeue();
    return null;
  }
 
  // ─── Entregadores ───────────────────────────────────────────
 
  /// Atribui o próximo pedido da fila ao primeiro entregador disponível.
  /// Retorna mensagem de status da operação.
  String atribuirPedido() {
    final disponivel = entregadores.where((e) => e.disponivel).toList();
    if (disponivel.isEmpty) return 'Nenhum entregador disponível no momento.';
 
    final pedido = _proximoPedido();
    if (pedido == null) return 'Não há pedidos pendentes na fila.';
 
    disponivel.first.disponivel = false;
    disponivel.first.pedidoAtual = pedido;
    return 'Pedido ${pedido.id} atribuído a ${disponivel.first.nome}.';
  }
 
  /// Finaliza a entrega de um entregador e registra no histórico (pilha).
  String finalizarEntrega(int entregadorId) {
    final entregador = entregadores.firstWhere((e) => e.id == entregadorId);
    if (entregador.pedidoAtual == null) return 'Entregador sem pedido ativo.';
 
    final pedido = entregador.pedidoAtual!;
    _historico.push(pedido); // registra na pilha
    entregador.pedidoAtual = null;
    entregador.disponivel = true;
    return 'Entrega ${pedido.id} finalizada e registrada no histórico.';
  }
 
  // ─── Histórico ──────────────────────────────────────────────
 
  /// Retorna os pedidos entregues (mais recente no topo).
  List<Pedido> get historico => _historico.itens;
 
  int get totalEntregues => _historico.tamanho;
}