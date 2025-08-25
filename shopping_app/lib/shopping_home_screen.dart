import 'package:flutter/material.dart';

class ShoppingHomeScreen extends StatelessWidget {
  final List<String> featured = [
    'https://picsum.photos/200?1',
    'https://picsum.photos/200?2',
    'https://picsum.photos/200?3',
  ];

  final List<Map<String, String>> products = [
    {
      'title': 'Product 1',
      'image': 'https://picsum.photos/100?1',
    },
    {
      'title': 'Product 2',
      'image': 'https://picsum.photos/100?2',
    },
    {
      'title': 'Product 3',
      'image': 'https://picsum.photos/100?3',
    },
    {
      'title': 'Product 4',
      'image': 'https://picsum.photos/100?4',
    },
  ];

  final List<Map<String, String>> offers = List.generate(
    5,
    (i) => {
      'image': 'https://picsum.photos/80?offer$i',
      'desc': 'Special offer ${i + 1}',
    },
  );

  ShoppingHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Our Products')),
      body: ListView(
        children: [
          Container(
            height: 200,
            child: PageView.builder(
              itemCount: featured.length,
              itemBuilder: (context, index) =>
                  Image.network(
                    featured[index],
                    fit: BoxFit.cover,
                  ),
            ),
          ),
          GridView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            gridDelegate:
                SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.8,
                ),
            itemCount: products.length,
            itemBuilder: (context, index) {
              final product = products[index];
              return Card(
                margin: EdgeInsets.all(8),
                child: Column(
                  mainAxisAlignment:
                      MainAxisAlignment.center,
                  children: [
                    Image.network(
                      product['image']!,
                      width: 80,
                      height: 80,
                    ),
                    Text(product['title']!),
                    IconButton(
                      icon: Icon(Icons.add_shopping_cart),
                      onPressed: () {
                        ScaffoldMessenger.of(
                          context,
                        ).showSnackBar(
                          SnackBar(
                            content: Text(
                              'Item added to the cart',
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              );
            },
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              'Hot Offers',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          ListView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemCount: offers.length,
            itemBuilder: (context, index) {
              final offer = offers[index];
              return Card(
                margin: EdgeInsets.all(8),
                child: Row(
                  children: [
                    Image.network(
                      offer['image']!,
                      width: 80,
                      height: 80,
                    ),
                    SizedBox(width: 10),
                    Expanded(child: Text(offer['desc']!)),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
