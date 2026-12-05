import 'package:collection/collection.dart';

extension ListWidgetExtensions<T> on List<T> {
  List<T> separated(T separator) {
    if (isEmpty) return this;

    final list = map((e) => [e] + [separator]).flattenedToList;

    list.removeLast();

    return list;
  }
}
