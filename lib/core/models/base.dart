
abstract class Serializer<T> {
  T fromJson(dynamic json);
  Map<String, dynamic> toJson(T object);
}

class Optional<T> {
  final T? _value;
  final bool _present;

  Optional._(this._value, this._present);

  factory Optional.of(T value) {
    return Optional._(value, true);
  }

  factory Optional.absent() {
    return Optional._(null, false);
  }

  bool get isPresent => _present;
  T get value => _value!;
}
