import "dart:io";

import "package:drift/drift.dart";

/// A JSON object
typedef Json = Map<String, dynamic>;

/// Utils on [Map].
extension MapUtils<K, V> on Map<K, V> {
  /// Gets all the keys and values as 2-element records.
	Iterable<(K, V)> get records => entries.map((entry) => (entry.key, entry.value));
}

/// Zips two lists, like Python
Iterable<(E1, E2)> zip<E1, E2>(List<E1> list1, List<E2> list2) sync* {
  if (list1.length != list2.length) throw ArgumentError("Trying to zip lists of different lengths");
  for (var index = 0; index < list1.length; index++) {
    yield (list1[index], list2[index]);
  }
}

/// Extensions on lists
extension ListUtils<E> on List<E> {
  /// Iterates over a pair of indexes and elements, like Python
  Iterable<(int, E)> get enumerate sync* {
    for (var i = 0; i < length; i++) {
      yield (i, this[i]);
    }
  }

  Future<List<E>> whereNotAsync(Future<bool> Function(E) func) async => [
    for (final element in this)
      if (!await func(element))
        element,
  ];
}

List<int> range(int n) => List.generate(n, (i) => i);

extension FileUtils on File {
  String get filename => uri.pathSegments.last;
  String get extension => filename.split(".").last;
}

extension DirUtils on Directory {
  String operator /(String other) => "$path/$other";
}

extension SetUtils<E> on Set<E> {
  void toggle(E element) => contains(element) ? remove(element) : add(element);
}

extension ColumnUtils<T extends Object> on ColumnBuilder<T> {
  // NOTE: This does not work as expected!
  // See: https://github.com/simolus3/drift/issues/3730
  // ColumnBuilder<T> extensionType<E>() => map(TypeConverter.extensionType<E, T>());
}

extension StringUtils on String {
  String get lastWord => split(" ").last;
}
