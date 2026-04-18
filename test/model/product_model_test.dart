import 'package:flutter_test/flutter_test.dart';
import 'package:coma_product_manager/models/product_model.dart';

void main() {
  group('Product.fromMap', () {
    test('parses name and price correctly', () {
      final product = Product.fromMap('-abc123', {
        'name': 'Doritos',
        'price': 30,
      });

      expect(product.id, '-abc123');
      expect(product.name, 'Doritos');
      expect(product.price, 30.0);
    });

    test('uses empty string when name is missing', () {
      final product = Product.fromMap('-abc123', {'price': 10});
      expect(product.name, '');
    });

    test('uses 0.0 when price is missing', () {
      final product = Product.fromMap('-abc123', {'name': 'Lays'});
      expect(product.price, 0.0);
    });

    test('handles decimal price', () {
      final product = Product.fromMap('-abc123', {
        'name': 'Test',
        'price': 9.99,
      });
      expect(product.price, 9.99);
    });
  });

  group('Product.toMap', () {
    test('converts to map correctly', () {
      final product = Product(id: '-abc123', name: 'Doritos', price: 30.0);
      final map = product.toMap();

      expect(map['name'], 'Doritos');
      expect(map['price'], 30.0);
      expect(map.containsKey('id'), false); // id is NOT stored in Firebase
    });
  });
}

