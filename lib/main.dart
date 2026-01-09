import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Детская Камера',
      debugShowCheckedModeBanner: false, // Убирает надпись Debug в углу
      theme: ThemeData(primarySwatch: Colors.orange),
      home: const HomeScreen(),
    );
  }
}

// ГЛАВНЫЙ ЭКРАН
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  // Функция для мгновенного перехода к вашему фото
  void _openMyImage(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const ImageScreen(imagePath: 'assets/photo_5974044263584567033_y.jpg'), 
        // Если у файла расширение .png, замените .jpg на .png выше
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFDE7), // Приятный желтый фон
      appBar: AppBar(
        title: const Text('📸 Моя Камера'),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Большая кнопка "СДЕЛАТЬ ФОТО"
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green, 
                foregroundColor: Colors.white, 
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
              ),
              onPressed: () => _openMyImage(context),
              icon: const Icon(Icons.camera_alt, size: 30),
              label: const Text('СДЕЛАТЬ ФОТО', style: TextStyle(fontSize: 22)),
            ),
          ],
        ),
      ),
    );
  }
}

// ВТОРОЙ ЭКРАН С ВАШИМ ФОТО
class ImageScreen extends StatelessWidget {
  final String imagePath;
  const ImageScreen({super.key, required this.imagePath});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Результат')),
      body: Column(
        children: [
          Expanded(
            child: Container(
              margin: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.orange, width: 8),
                borderRadius: BorderRadius.circular(20),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                // Используем Image.asset для загрузки вашего файла из папки assets
                child: Image.asset(
                  imagePath,
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 40),
            child: ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Назад'),
            ),
          ),
        ],
      ),
    );
  }
}