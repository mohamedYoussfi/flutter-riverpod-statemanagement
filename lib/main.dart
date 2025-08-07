import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:my_app/model/product.dart';
import 'package:my_app/providers/products.provider.dart';

void main() {
  runApp(ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: HomePage(),
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
        primaryColor: Colors.teal,
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.teal,
          iconTheme: IconThemeData(color: Colors.white),
          foregroundColor: Colors.white,
        ),
        drawerTheme: DrawerThemeData(backgroundColor: Colors.white),
      ),
    );
  }
}

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final products = ref.watch(cardNotifierProvider).toList();
    return Scaffold(
      drawer: Drawer(
        child: Column(
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.white, Theme.of(context).primaryColor],
                ),
              ),
              child: Row(),
            ),
          ],
        ),
      ),
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("RiverPod Example"),
            CircleAvatar(
              backgroundColor: Colors.white,
              child: Text("${ref.read(cardNotifierProvider).length}"),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {
              ref
                  .read(cardNotifierProvider.notifier)
                  .addProduct(
                    Product(
                      id: 0,
                      name: "Computer",
                      price: 3200,
                      quantity: 12,
                      image: "images/computer.webp",
                    ),
                  );
            },
            icon: Icon(Icons.add),
          ),
          IconButton(
            onPressed: () {
              ref.read(cardNotifierProvider.notifier).loadAllProducts();
            },
            icon: Icon(Icons.list),
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder:
            (context, index) => ListTile(
              title: SizedBox(
                width: double.infinity,
                child: Card(
                  elevation: 2,
                  color: Colors.white,
                  child: Column(
                    children: [
                      IntrinsicHeight(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Image.asset(products[index].image, width: 200),
                            VerticalDivider(),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Text(
                                  "${products[index].price} MAD",
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                Text(
                                  "${products[index].quantity} Units",
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      Divider(),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(products[index].name),
                            IconButton(
                              onPressed: () {
                                ref
                                    .read(cardNotifierProvider.notifier)
                                    .removeProduct(products[index]);
                              },
                              icon: Icon(Icons.remove_circle),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
      ),
    );
  }
}
