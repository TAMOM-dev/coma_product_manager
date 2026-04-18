import 'package:coma_product_manager/models/product_model.dart';
import 'package:firebase_database/firebase_database.dart';

class ProductStreamPublisher {
  final databaseRef = FirebaseDatabase.instance.ref('products');

  // Expose a stream of product data from Firebase
  Stream<List<Product>> getProductStream() {
    return databaseRef.onValue.map((event) {
      final data = event.snapshot.value as Map<dynamic, dynamic>?;
      if (data == null) return [];

      return data.entries.map((entry) {
        return Product.fromMap(
          entry.key as String,
          entry.value as Map<dynamic, dynamic>,
        );
      }).toList();
    });
  }

  // Delete a product from Firebase
  Future<void> deleteProduct(String id) async {
    await databaseRef.child(id).remove();
  }

  // Update a product in Firebase
  Future<void> updateProduct(Product product) async {
    await databaseRef.child(product.id).update(product.toMap());
  }
}
