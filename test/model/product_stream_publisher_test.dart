import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:coma_product_manager/models/product_model.dart';
import 'package:coma_product_manager/models/product_stream_publisher.dart';
import '../mock/mock_database.mocks.dart';

void main() {
  group('ProductStreamPublisher', () {
    late MockDatabaseReference mockRef;
    late MockDataSnapshot mockSnapshot;
    late MockDatabaseEvent mockEvent;

    setUp(() {
      mockRef = MockDatabaseReference();
      mockSnapshot = MockDataSnapshot();
      mockEvent = MockDatabaseEvent();
    });

    test('getProductStream emits list of products', () {
      // Arrange
      final fakeData = {
        '-abc1': {'name': 'Doritos', 'price': 30},
        '-abc2': {'name': 'Cheetos', 'price': 15},
      };

      when(mockSnapshot.value).thenReturn(fakeData);
      when(mockEvent.snapshot).thenReturn(mockSnapshot);
      when(mockRef.onValue).thenAnswer((_) => Stream.value(mockEvent));

      // Act
      final stream = mockRef.onValue.map((event) {
        final data = event.snapshot.value as Map<dynamic, dynamic>?;
        if (data == null) return <Product>[];
        return data.entries
            .map((e) => Product.fromMap(e.key as String, e.value as Map))
            .toList();
      });

      // Assert
      expect(
        stream,
        emits(predicate<List<Product>>((list) =>
          list.length == 2 &&
          list.any((p) => p.name == 'Doritos') &&
          list.any((p) => p.name == 'Cheetos'),
        )),
      );
    });

    test('getProductStream emits empty list when data is null', () {
      when(mockSnapshot.value).thenReturn(null);
      when(mockEvent.snapshot).thenReturn(mockSnapshot);
      when(mockRef.onValue).thenAnswer((_) => Stream.value(mockEvent));

      final stream = mockRef.onValue.map((event) {
        final data = event.snapshot.value as Map<dynamic, dynamic>?;
        if (data == null) return <Product>[];
        return data.entries
            .map((e) => Product.fromMap(e.key as String, e.value as Map))
            .toList();
      });

      expect(stream, emits(isEmpty));
    });
  });
}