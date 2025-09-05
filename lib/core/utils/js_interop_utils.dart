@JS()
library js_interop_utils;

import 'dart:js_util' as js_util;
import 'package:js/js.dart';

Object dartify(Object? jsObject) {
  if (jsObject == null) return {};
  final result = js_util.dartify(jsObject);
  return result ?? {};
}

Object jsify(Object dartObject, [Object Function(Object object)? customJsify]) {
  if (customJsify != null) {
    return customJsify(dartObject);
  }
  return js_util.jsify(dartObject);
}

Future<T> handleThenable<T>(Object promise) {
  return js_util.promiseToFuture<T>(promise);
}

@JS('Promise')
class PromiseJsImpl<T> {
  external factory PromiseJsImpl(
    void Function(void Function(T) resolve, void Function(Object) reject)
    executor,
  );
  external PromiseJsImpl then(
    void Function(T) onFulfilled, [
    void Function(Object)? onRejected,
  ]);
}
