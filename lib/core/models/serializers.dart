import 'base.dart';

class EmptySerializer implements Serializer<Map<String, dynamic>> {
  @override
  Map<String, dynamic> fromJson(dynamic json) => {};

  @override
  Map<String, dynamic> toJson(Map<String, dynamic> object) => {};
}

final emptySerializer = EmptySerializer();

class DataConnectSerializer<T> implements Serializer<T> {
  final T Function(Map<String, dynamic>) fromJsonFunction;
  final Map<String, dynamic> Function(T) toJsonFunction;

  DataConnectSerializer(this.fromJsonFunction, this.toJsonFunction);

  @override
  T fromJson(dynamic json) {
    if (json is Map<String, dynamic>) {
      return fromJsonFunction(json);
    }
    throw FormatException(
      'Expected a Map<String, dynamic> but got ${json.runtimeType}',
    );
  }

  @override
  Map<String, dynamic> toJson(T object) {
    return toJsonFunction(object);
  }
}

class OptionalSerializer<T> implements Serializer<Optional<T>> {
  final Serializer<T> serializer;

  OptionalSerializer(this.serializer);

  @override
  Optional<T> fromJson(dynamic json) {
    if (json == null) return Optional.absent();
    return Optional.of(serializer.fromJson(json));
  }

  @override
  Map<String, dynamic> toJson(Optional<T> object) {
    if (!object.isPresent) return {};
    return serializer.toJson(object.value);
  }
}
