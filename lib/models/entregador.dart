import 'package:new_project/models/pedido.dart';

class Entregador {
  final int id;
  final String nome;
  final String avatar;
  bool disponivel;
  Pedido? pedidoAtual;
 
  Entregador({
    required this.id,
    required this.nome,
    required this.avatar,
  }) : disponivel = true;
}