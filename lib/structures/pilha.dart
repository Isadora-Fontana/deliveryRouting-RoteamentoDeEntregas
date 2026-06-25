class Pilha<T> {
  final List<T> _itens = [];
 
  /// Empilha um elemento no topo.
  void push(T item) => _itens.add(item);
 
  /// Remove e retorna o elemento do topo.
  T pop() {
    if (isEmpty) throw Exception('Pilha vazia');
    return _itens.removeLast();
  }
 
  /// Retorna o elemento do topo sem removê-lo.
  T get topo {
    if (isEmpty) throw Exception('Pilha vazia');
    return _itens.last;
  }
 
  bool get isEmpty => _itens.isEmpty;
 
  int get tamanho => _itens.length;
 
  /// Retorna os itens em ordem decrescente (mais recente primeiro).
  List<T> get itens => List.unmodifiable(_itens.reversed.toList());
}