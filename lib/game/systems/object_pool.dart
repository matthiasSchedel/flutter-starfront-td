import 'dart:collection';

class ObjectPool<T> {
  ObjectPool({required T Function() factory}) : _factory = factory;

  final Queue<T> _pool = Queue<T>();
  final T Function() _factory;

  int get size => _pool.length;

  void prewarm(int count) {
    for (var i = 0; i < count; i++) {
      _pool.add(_factory());
    }
  }

  T acquire() {
    if (_pool.isNotEmpty) {
      return _pool.removeFirst();
    }
    return _factory();
  }

  void release(T item) {
    _pool.add(item);
  }
}
