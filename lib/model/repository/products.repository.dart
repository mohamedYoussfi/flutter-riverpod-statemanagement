import 'package:my_app/model/product.dart';

class ProductsRepository {
  List<Product> getAllProducts() {
    return [
      Product(
        id: 1,
        name: "Computer",
        price: 22000,
        quantity: 3,
        image: "images/computer.webp",
      ),
      Product(
        id: 1,
        name: "Printer",
        price: 800,
        quantity: 12,
        image: "images/printer.webp",
      ),
      Product(
        id: 1,
        name: "Smart Phone",
        price: 1100,
        quantity: 8,
        image: "images/smartphone.jpeg",
      ),
    ];
  }
}
