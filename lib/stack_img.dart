import 'package:flutter/material.dart';

class StackImagePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Image Page")),
      body: Center(
        child: Stack(
          children: [
            // Background network image
            Image.network(
              'https://picsum.photos/id/6/400/300',
              height: 300,
              width: 400,
              fit: BoxFit.cover,
            ),
            // Positioned text at bottom-right
            Positioned(
              bottom: 10,
              right: 10,
              child: Text(
                'Overlay Text By Positioned',
                style: TextStyle(
                  fontSize: 20,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  backgroundColor: Colors.black54,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}