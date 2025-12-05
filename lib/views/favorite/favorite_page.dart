import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class FavoritePage extends StatelessWidget {
  final List<Map<String, String>> favorites = [
    { 'title': 'Sample Product', 'image': 'https://cdn-icons-png.flaticon.com/128/1046/1046784.png', 'price': '1200' },
    { 'title': 'Another Product', 'image': 'https://cdn-icons-png.flaticon.com/128/2331/2331945.png', 'price': '800' },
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
        title: Text('Favorites', style: TextStyle(color: Colors.white)),
        centerTitle: true,
        iconTheme: IconThemeData(color: Colors.white),
      ),
      body: ListView.builder(
        padding: EdgeInsets.all(16),
        itemCount: favorites.length,
        itemBuilder: (context, index) {
          final fav = favorites[index];
          return Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            elevation: 4,
            margin: EdgeInsets.only(bottom: 16),
            child: ListTile(
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(fav['image']!, width: 50, height: 50, fit: BoxFit.cover),
              ),
              title: Text(fav['title']!, style: TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text('\$${fav['price']}'),
              trailing: IconButton(
                icon: Icon(Icons.delete, color: Color(0xFF667eea)),
                onPressed: () {
                  // TODO: Remove from favorites
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
