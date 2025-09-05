@JS()
library js_interop_utils;

import 'dart:async';
import 'package:js/js.dart';
import 'package:js/js_util.dart';

@JS('Promise')
class Promise<T> {
  external Promise(
    void Function(void Function(T) resolve, void Function(Object) reject)
    executor,
  );
  external Promise then(
    void Function(T) onFulfilled, [
    void Function(Object) onRejected,
  ]);
}

@JS('Object.keys')
external List<String> objectKeys(dynamic obj);

@JS()
@anonymous
class JsObject {
  external dynamic toJson();
}

T dartify<T>(dynamic jsObject) {
  return jsObject as T;
}

dynamic jsify(dynamic dartObject) {
  return dartObject;
}

Future<T> handleThenable<T>(Promise<T> promise) {
  final completer = Completer<T>();
  promise.then(
    allowInterop((value) => completer.complete(value)),
    allowInterop((error) => completer.completeError(error)),
  );
  return completer.future;
}

@JS('Error')
class JsError {
  external String get message;
  external String get name;
  external String get stack;
}
