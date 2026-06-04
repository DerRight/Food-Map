import 'package:flutter/material.dart';

void main() {
  runApp(const FoodMapApp());
}

class FoodMapApp extends StatelessWidget {
  const FoodMapApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Food Map',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.orange,
        ),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Food Map"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children:[
            TextField(
              decoration: InputDecoration(
                hintText: "搜尋美食...",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 20),

            Wrap(
              spacing: 8,
              children: [
                Chip(label: Text("早餐")),
                Chip(label: Text("咖啡")),
                Chip(label: Text("火鍋")),
                Chip(label: Text("宵夜")),
              ],
            ),

            const SizedBox(height: 20),

            Expanded(
              child: ListView(
                children: const [
                  Card(
                    child: ListTile(
                      leading: Icon(Icons.restaurant),
                      title: Text("阿明牛肉麵"),
                      subtitle: Text("評分 4.8"),
                    ),
                  ),
                  Card(
                    child: ListTile(
                      leading: Icon(Icons.restaurant),
                      title: Text("老王雞排"),
                      subtitle: Text("評分 4.7"),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}