import 'package:flutter/material.dart';

class FirstScreen extends StatelessWidget {
  const FirstScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // بيانات تجريبية للمربعات
    final List<Map<String, String>> items = [
      {'title': 'مشروع 1', 'image': 'https://via.placeholder.com/150'},
      {'title': 'مشروع 2', 'image': 'https://via.placeholder.com/150'},
      {'title': 'مشروع 3', 'image': 'https://via.placeholder.com/150'},
      {'title': 'مشروع 4', 'image': 'https://via.placeholder.com/150'},
      {'title': 'مشروع 5', 'image': 'https://via.placeholder.com/150'},
      {'title': 'مشروع 6', 'image': 'https://via.placeholder.com/150'},
      {'title': 'مشروع 6', 'image': 'https://via.placeholder.com/150'},
      {'title': 'مشروع 6', 'image': 'https://via.placeholder.com/150'},
      {'title': 'مشروع 6', 'image': 'https://via.placeholder.com/150'},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('الواجهة الأولى - المشاريع'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, // عدد المربعات في السطر الواحد
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 0.8, // نسبة الطول للعرض
          ),
          itemCount: items.length,
          itemBuilder: (context, index) {
            return Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(
                    child: ClipRRect(
                      borderRadius: const BorderRadius.vertical(top: Radius.circular(15)),
                      child: Image.network(
                        items[index]['image']!,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      items[index]['title']!,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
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
