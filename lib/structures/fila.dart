class Fila<T> {
  final List<T> _itens = [];
 
  /// Adiciona um elemento ao final da fila.
  void enqueue(T item) => _itens.add(item);
 
  /// Remove e retorna o primeiro elemento da fila.
  T dequeue() {
    if (isEmpty) throw Exception('Fila vazia');
    return _itens.removeAt(0);
  }
 
  /// Retorna o primeiro elemento sem removê-lo.
  T get frente {
    if (isEmpty) throw Exception('Fila vazia');
    return _itens.first;
  }
 
  bool get isEmpty => _itens.isEmpty;
 
  int get tamanho => _itens.length;
 
  /// Retorna uma cópia imutável dos itens da fila.
  List<T> get itens => List.unmodifiable(_itens);
}
