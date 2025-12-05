import 'dart:convert';
import 'dart:developer';

import 'package:ecommerce_app/models/product_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../services/product_service.dart';

class HomePage extends StatefulWidget {
  String routeName = '/home';

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _productService = ProductService();

  List<ProductModel> _products = [];

  @override
  void initState() {
    fetchProduct();
    super.initState();
  }

  Future<void> fetchProduct() async {
    _products = await _productService.fetchProductData();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF6F7FB),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildGradientHeader(),
              SizedBox(height: 16),
              _buildSearchBar(),
              SizedBox(height: 16),
              _buildBanner(),
              SizedBox(height: 16),
              _buildTitleHeader('Shop By Categories'),
              SizedBox(height: 8),
              _buildListCategory(),
              SizedBox(height: 16),
              _buildTitleHeader('Special Offers'),
              SizedBox(height: 8),
              _buildProductList(_products),
              SizedBox(height: 16),
              _buildTitleHeader('New Products'),
              SizedBox(height: 8),
              _buildProductList(_products),
              SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildGradientHeader() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: 24, horizontal: 20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF667eea), Color(0xFF764ba2)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(32),
          bottomRight: Radius.circular(32),
        ),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 28,
            backgroundColor: Colors.white,
            child: Icon(Icons.person, size: 32, color: Color(0xFF667eea)),
          ),
          SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Welcome Back!',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'Shop the best deals today',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          Icon(Icons.shopping_cart_outlined, color: Colors.white, size: 28),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 8,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: TextField(
          decoration: InputDecoration(
            hintText: 'Search products, brands...'
            , border: InputBorder.none,
            prefixIcon: Icon(Icons.search, color: Color(0xFF667eea)),
            contentPadding: EdgeInsets.symmetric(vertical: 16),
          ),
        ),
      ),
    );
  }
}

_buildBanner() {
  return Container(
    margin: EdgeInsets.all(10),
    clipBehavior: Clip.hardEdge,
    decoration: BoxDecoration(borderRadius: BorderRadius.circular(10)),
    child: Image.network(
      'https://t4.ftcdn.net/jpg/07/51/66/05/360_F_751660549_sbBTsejzwpjXlmuoCk66VTQZGO3hztjy.jpg',
    ),
  );
}

_buildTitleHeader(String title) {
  return Container(
    margin: EdgeInsets.symmetric(horizontal: 10),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        Text(
          'See All',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ],
    ),
  );
}

var categoryData = [
  {
    'title': 'Food',
    'image': 'https://cdn-icons-png.flaticon.com/128/1046/1046784.png',
    // plate of food
  },
  {
    'title': 'Drink',
    'image': 'https://cdn-icons-png.flaticon.com/128/2331/2331945.png',
    // juice/cocktail
  },
  {
    'title': 'Technology',
    'image': 'https://cdn-icons-png.flaticon.com/128/2910/2910762.png',
    // laptop/tech
  },
  {
    'title': 'Travel',
    'image': 'https://cdn-icons-png.flaticon.com/128/427/427735.png',
    // suitcase/travel
  },
  {
    'title': 'Fashion',
    'image': 'https://cdn-icons-png.flaticon.com/128/892/892458.png',
    // t-shirt/dress
  },
  {
    'title': 'Music',
    'image': 'https://cdn-icons-png.flaticon.com/128/727/727245.png',
    // guitar/music
  },
  {
    'title': 'Movies',
    'image': 'https://cdn-icons-png.flaticon.com/128/906/906334.png',
    // film clapper
  },
  {
    'title': 'Books',
    'image': 'https://cdn-icons-png.flaticon.com/128/29/29302.png',
    // books stack
  },
  {
    'title': 'Health',
    'image': 'https://cdn-icons-png.flaticon.com/128/3523/3523063.png',
    // heart/medical
  },
  {
    'title': 'Nature',
    'image': 'https://cdn-icons-png.flaticon.com/128/616/616408.png',
    // tree/forest
  },
  {
    'title': 'Art',
    'image': 'https://cdn-icons-png.flaticon.com/128/2910/2910760.png',
    // paint palette
  },
  {
    'title': 'Photography',
    'image': 'https://cdn-icons-png.flaticon.com/128/1177/1177568.png',
    // camera
  },
  {
    'title': 'Gaming',
    'image': 'https://cdn-icons-png.flaticon.com/128/483/483947.png',
    // game controller
  },
  {
    'title': 'Automotive',
    'image': 'https://cdn-icons-png.flaticon.com/128/743/743131.png', // car
  },
  {
    'title': 'Finance',
    'image': 'https://cdn-icons-png.flaticon.com/128/2564/2564565.png',
    // money stack
  },
  {
    'title': 'Pets',
    'image': 'https://cdn-icons-png.flaticon.com/128/616/616408.png', // paw/dog
  },
];

_buildListCategory() {
  return Container(
    height: 100,
    child: ListView.builder(
      scrollDirection: Axis.horizontal,
      itemCount: categoryData.length,
      itemBuilder: (context, index) {
        return Container(
          margin: EdgeInsets.all(10),

          child: Column(
            children: [
              Container(
                height: 50,
                width: 50,
                child: Image.network('${categoryData[index]['image']}'),
              ),
              SizedBox(height: 10),
              Text('${categoryData[index]['title']}'),
            ],
          ),
        );
      },
    ),
  );
}

// List<Map<String, dynamic>> productData = [
//   {
//     'title': 'Food',
//     'image': 'https://images.unsplash.com/photo-1546069901-ba9599a7e63c',
//     'price': '1200',
//     'rating': 2.5,
//     'description':
//         'Delicious meals made with fresh ingredients, perfect for family gatherings or quick bites.',
//   },
//   {
//     'title': 'Drink',
//     'image': 'https://images.unsplash.com/photo-1509042239860-f550ce710b93',
//     'price': '800',
//     'rating': 4.6,
//     'description':
//         'Refreshing beverages including juices, soft drinks, and energy boosters.',
//   },
//   {
//     'title': 'Technology',
//     'image': 'https://images.unsplash.com/photo-1518773553398-650c184e0bb3',
//     'price': '4500',
//     'rating': 2.0,
//     'description':
//         'Latest gadgets and devices designed to make life smarter and more efficient.',
//   },
//   {
//     'title': 'Travel',
//     'image': 'https://images.unsplash.com/photo-1506744038136-46273834b3fb',
//     'price': '3000',
//     'rating': 4.8,
//     'description':
//         'Explore breathtaking destinations and experience new adventures around the world.',
//   },
//   {
//     'title': 'Fashion',
//     'image': 'https://images.unsplash.com/photo-1491553895911-0055eca6402d',
//     'price': '1500',
//     'rating': 2.9,
//     'description':
//         'Trendy outfits and stylish accessories to express your unique personality.',
//   },
//   {
//     'title': 'Music',
//     'image': 'https://images.unsplash.com/photo-1503376780353-7e6692767b70',
//     'price': '1700',
//     'rating': 4.2,
//     'description':
//         'From classical to modern beats, music that fits every mood and occasion.',
//   },
//   {
//     'title': 'Movies',
//     'image': 'https://images.unsplash.com/photo-1513151233558-d860c5398176',
//     'price': '1000',
//     'rating': 4.9,
//     'description':
//         'Blockbuster hits and indie films for endless entertainment at home or on the go.',
//   },
//   {
//     'title': 'Books',
//     'image': 'https://images.unsplash.com/photo-1512820790803-83ca734da794',
//     'price': '600',
//     'rating': 3.4,
//     'description':
//         'Expand your knowledge and imagination with books across all genres.',
//   },
//   {
//     'title': 'Health',
//     'image': 'https://images.unsplash.com/photo-1505751172876-fa1923c5c528',
//     'price': '1400',
//     'rating': 4.3,
//     'description':
//         'Supplements and essentials to help you maintain a balanced and healthy lifestyle.',
//   },
//   {
//     'title': 'Nature',
//     'image': 'https://images.unsplash.com/photo-1506748686214-e9df14d4d9d0',
//     'price': '2500',
//     'rating': 4.6,
//     'description':
//         'Reconnect with the outdoors through eco-friendly products and experiences.',
//   },
//   {
//     'title': 'Art',
//     'image': 'https://images.unsplash.com/photo-1461749280684-dccba630e2f6',
//     'price': '900',
//     'rating': 2.5,
//     'description':
//         'Creative works and supplies that inspire imagination and self-expression.',
//   },
//   {
//     'title': 'Photography',
//     'image': 'https://images.unsplash.com/photo-1494526585095-c41746248156',
//     'price': '1600',
//     'rating': 4.4,
//     'description':
//         'Capture life’s best moments with quality gear and artistic techniques.',
//   },
//   {
//     'title': 'Gaming',
//     'image': 'https://images.unsplash.com/photo-1504384308090-c894fdcc538d',
//     'price': '3500',
//     'rating': 4.1,
//     'description':
//         'Immersive gaming consoles and accessories for casual and pro gamers alike.',
//   },
//   {
//     'title': 'Automotive',
//     'image': 'https://images.unsplash.com/photo-1502877338535-766e1452684a',
//     'price': '5000',
//     'rating': 3.7,
//     'description':
//         'High-performance vehicles, parts, and accessories for auto enthusiasts.',
//   },
//   {
//     'title': 'Finance',
//     'image': 'https://images.unsplash.com/photo-1522202176988-66273c2fd55f',
//     'price': '2000',
//     'rating': 4.0,
//     'description':
//         'Smart tools and resources to help you manage, save, and invest your money wisely.',
//   },
//   {
//     'title': 'Pets',
//     'image': 'https://images.unsplash.com/photo-1517423440428-a5a00ad493e8',
//     'price': '1300',
//     'rating': 4.7,
//     'description':
//         'Everything you need to keep your furry friends happy, healthy, and active.',
//   },
// ];

_buildProductList(List<ProductModel> productList) {
  return Container(
    height: 220,
    child: ListView.builder(
      scrollDirection: Axis.horizontal,
      itemCount: productList.length,
      itemBuilder: (context, index) {
        double rating = (productList[index].rating.rate ?? 0).toDouble();
        return InkWell(
          onTap: () {
            Navigator.pushNamed(
              context,
              '/product_detail',
              arguments: {
                'product': productList[index],
                'relatedProducts': productList,
              },
            );
          },
          child: Container(
            width: 150,
            margin: EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 8,
                  spreadRadius: 1,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Image with heart icon using Stack
                Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(12),
                      ),
                      child: Image.network(
                        productList[index].image,
                        height: 100,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                    Positioned(
                      top: 8,
                      right: 8,
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.8),
                          shape: BoxShape.circle,
                        ),
                        padding: EdgeInsets.all(4),
                        child: Icon(
                          Icons.favorite_border,
                          size: 18,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 6),

                // Rating stars
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 5),
                  child: Row(
                    children: List.generate(5, (i) {
                      return Icon(
                        i < rating ? Icons.star : Icons.star_border,
                        size: 14,
                        color: Colors.blueAccent,
                      );
                    }),
                  ),
                ),

                SizedBox(height: 4),

                // Product title
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 5),
                  child: Text(
                    productList[index].title,
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),

                Spacer(),

                // Price and cart icon
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 5,
                    vertical: 6,
                  ),
                  child: Row(
                    children: [
                      Text(
                        '\$ ${productList[index].price}',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.blueAccent,
                        ),
                      ),
                      Spacer(),
                      Icon(Icons.shopping_cart, size: 18),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    ),
  );
}

// _buildProductList() {
//   return Container(
//     height: 180,
//     child: ListView.builder(
//       scrollDirection: Axis.horizontal,
//       itemCount: productData.length,
//       itemBuilder: (context, index) {
//         return Container(
//           width: 120,
//           clipBehavior: Clip.hardEdge,
//           decoration: BoxDecoration(
//             color: Colors.white,
//             borderRadius: BorderRadius.circular(8),
//             boxShadow: [BoxShadow(color: Colors.grey, offset: Offset(1, 2))],
//           ),
//           margin: EdgeInsets.symmetric(horizontal: 10),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Stack(
//                 children: [
//                   Container(
//                     width: 120,
//                     height: 90,
//                     child: Image.network('${productData[index]['image']}'),
//                   ),
//                   Positioned(
//                     right: 10,
//                     top: 10,
//                     child: Icon(
//                       Icons.favorite_border,
//                       size: 16,
//                       color: Colors.blueAccent,
//                     ),
//                   ),
//                 ],
//               ),
//               SizedBox(height: 10),
//               Row(
//                 children: [
//                   SizedBox(width: 5),
//                   Icon(Icons.star_border, size: 16),
//                   Icon(Icons.star_border, size: 16),
//                   Icon(Icons.star_border, size: 16),
//                   Icon(Icons.star_border, size: 16),
//                   Icon(Icons.star_border, size: 16),
//                 ],
//               ),
//               Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 5),
//                 child: Text(
//                   '${productData[index]['title']}',
//                   style: TextStyle(fontSize: 18),
//                 ),
//               ),
//               Row(
//                 children: [
//                   SizedBox(width: 5),
//                   Text(
//                     '\$ ${productData[index]['price']}',
//                     style: TextStyle(
//                       fontSize: 18,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.blueAccent,
//                     ),
//                   ),
//                   Spacer(),
//                   Icon(Icons.shopping_cart, size: 16),
//                   SizedBox(width: 5),
//                 ],
//               ),
//             ],
//           ),
//         );
//       },
//     ),
//   );
// }
