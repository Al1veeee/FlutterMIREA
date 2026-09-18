import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Image Changer",
      home: Scaffold(
        appBar: AppBar(
          title: const Text("Image Changer",
          style: TextStyle(
              color: Colors.white,
              fontFamily: "RobotoBoldItalic",
              fontWeight: FontWeight.w900)),
          backgroundColor: Colors.red,
        ),
        body: const Center(
          child: ImageChanger()
        ),
      )
    );
  }
}

class ImageChanger extends StatefulWidget {
  const ImageChanger({super.key});

  @override
  State<ImageChanger> createState() => _ImageChangerState();
}

class _ImageChangerState extends State<ImageChanger> {
  static const List<String> _images = [
    "assets/images/image1.png",
    "assets/images/image2.png",
    "assets/images/image3.png",
    "assets/images/image4.png",
    "assets/images/image5.png",
  ];

  int _currentIndex = 0;

  void changeImage() {
    setState(() {
      _currentIndex = (_currentIndex + 1) % _images.length;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        GestureDetector(
          onTap: changeImage,
          child: Image.asset(
            _images[_currentIndex],
            width: 350,
            height: 200,
            fit: BoxFit.contain,
          ),
        ),
        const SizedBox(height: 20),
        Text("Фотография № ${_currentIndex + 1} / ${_images.length}",
          style: TextStyle(fontFamily: "RobotoBoldItalic", fontSize: 20, fontWeight: FontWeight.w900),
        ),
        const SizedBox(height: 5),
        TextButton(
            onPressed: () {
              setState(() {
                _currentIndex = 0;
              });
            },
            child: const Text(
                "Сбросить",
            style: TextStyle(fontSize: 15, color: Colors.black)),
        ),
      ],
    );
  }
}



