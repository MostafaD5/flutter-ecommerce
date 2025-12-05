import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CategoryPage extends StatelessWidget {
  final List<Map<String, String>> categories = [
    { 'title': 'Food', 'image': 'https://cdn-icons-png.flaticon.com/128/1046/1046784.png' },
    { 'title': 'Drink', 'image': 'https://cdn-icons-png.flaticon.com/128/2331/2331945.png' },
    { 'title': 'Technology', 'image': 'https://cdn-icons-png.flaticon.com/128/2910/2910762.png' },
    { 'title': 'Travel', 'image': 'https://cdn-icons-png.flaticon.com/128/427/427735.png' },
    { 'title': 'Fashion', 'image': 'https://cdn-icons-png.flaticon.com/128/892/892458.png' },
    { 'title': 'Music', 'image': 'https://cdn-icons-png.flaticon.com/128/727/727245.png' },
    { 'title': 'Movies', 'image': 'https://cdn-icons-png.flaticon.com/128/906/906334.png' },
    { 'title': 'Books', 'image': 'https://cdn-icons-png.flaticon.com/128/29/29302.png' },
    { 'title': 'Health', 'image': 'https://cdn-icons-png.flaticon.com/128/3523/3523063.png' },
    { 'title': 'Nature', 'image': 'https://cdn-icons-png.flaticon.com/128/616/616408.png' },
    { 'title': 'Art', 'image': 'https://cdn-icons-png.flaticon.com/128/2910/2910760.png' },
    { 'title': 'Photography', 'image': 'https://cdn-icons-png.flaticon.com/128/1177/1177568.png' },
    { 'title': 'Gaming', 'image': 'https://cdn-icons-png.flaticon.com/128/483/483947.png' },
    { 'title': 'Automotive', 'image': 'https://cdn-icons-png.flaticon.com/128/743/743131.png' },
    { 'title': 'Finance', 'image': 'https://cdn-icons-png.flaticon.com/128/2564/2564565.png' },
    { 'title': 'Pets', 'image': 'https://cdn-icons-png.flaticon.com/128/616/616408.png' },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF6F7FB),
      appBar: AppBar(
        elevation: 0,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF667eea), Color(0xFF764ba2)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        title: Text('Categories', style: TextStyle(color: Colors.white)),
        centerTitle: true,
        iconTheme: IconThemeData(color: Colors.white),
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: 1.2,
          ),
          itemCount: categories.length,
          itemBuilder: (context, index) {
            final category = categories[index];
            return Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 8,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.network(category['image']!, height: 60),
                  SizedBox(height: 12),
                  Text(
                    category['title']!,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF667eea),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
