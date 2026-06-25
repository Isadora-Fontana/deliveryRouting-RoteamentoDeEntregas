enum Prioridade { normal, alta }

class Pedido {
  final String id;
  final String endereco;
  final double latitude;
  final double longitude;
  final DateTime horarioSolicitacao;
  final Prioridade prioridade;

  Pedido({
    required this.id,
    required this.endereco,
    required this.latitude,
    required this.longitude,
    required this.horarioSolicitacao,
    required this.prioridade,
  });

    String get prioridadeLabel =>
      prioridade == Prioridade.alta ? 'Alta' : 'Normal';
 
  String get horarioFormatado {
    final h = horarioSolicitacao.hour.toString().padLeft(2, '0');
    final m = horarioSolicitacao.minute.toString().padLeft(2, '0');
    return '$h:$m';
  }
}

