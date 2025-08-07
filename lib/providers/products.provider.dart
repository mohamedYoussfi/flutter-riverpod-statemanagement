import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:my_app/model/product.dart';
import 'package:my_app/model/repository/products.repository.dart';

class CardNotifier extends Notifier<Set<Product>> {
  final productReposirory = ProductsRepository();
  @override
  build() {
    List<Product> prods = productReposirory.getAllProducts();
    return prods.toSet();
  }

  void addProduct(Product product) {
    state = {...state, product};
  }

  void removeProduct(Product product) {
    state = state.where((p) => p != product).toSet();
  }

  void loadAllProducts() {
    state = productReposirory.getAllProducts().toSet();
  }
}

final cardNotifierProvider = NotifierProvider<CardNotifier, Set<Product>>(
  () => CardNotifier(),
);
