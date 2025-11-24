import 'package:assignment/button_n_gesture.dart';
import 'package:assignment/form_page.dart';
import 'package:assignment/stack_img.dart';
import 'package:flutter/material.dart';

class MyHomePage extends StatelessWidget {
  final String title = 'Flutter Widgets';
  final String centerText = 'Hello, Flutter!';
  final List<String> items = List.generate(10, (index) => "Item ${index + 1}");

  MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title, style: const TextStyle(color: Colors.white)),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 20),
              Text(centerText, style: const TextStyle(fontSize: 24)),

              // Container Box
              const SizedBox(height: 20),
              Container(
                height: 200,
                width: 200,
                decoration: BoxDecoration(
                  color: const Color.fromARGB(204, 114, 187, 247),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: const Color.fromARGB(
                        255,
                        69,
                        243,
                        255,
                      ).withOpacity(0.3),
                      spreadRadius: 5,
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                  border: Border.all(
                    color: const Color.fromARGB(255, 138, 217, 231),
                    width: 5,
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Rounded Image
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.network(
                  'https://picsum.photos/250?image=9',
                  height: 200,
                  width: 200,
                  fit: BoxFit.cover,
                ),
              ),

              const SizedBox(height: 20),

              // Circular Image
              ClipOval(
                child: Image.network(
                  'https://picsum.photos/250?image=10',
                  height: 150,
                  width: 150,
                  fit: BoxFit.cover,
                ),
              ),

              const SizedBox(height: 40),

              // Two Text Widgets
              Column(
                children: const [
                  Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Text(
                      'Hello, Flutter!',
                      style: TextStyle(
                        fontSize: 24,
                        color: Colors.blue,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Text(
                      'Building layouts is fun!',
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.green,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // Row Icons
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: const [
                  Icon(Icons.home, size: 40, color: Colors.red),
                  Icon(Icons.star, size: 40, color: Colors.orange),
                  Icon(Icons.settings, size: 40, color: Colors.purple),
                ],
              ),

              const SizedBox(height: 40),

              // List inside scroll view
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: items.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    leading: const Icon(Icons.star, color: Colors.blue),
                    title: Text(
                      items[index],
                      style: const TextStyle(fontSize: 18),
                    ),
                  );
                },
              ),

              const SizedBox(height: 40),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => ButtonPage()),
                  );
                },
                child: Text("Go to Button Page"),
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => UserForm()),
                  );
                },
                child: Text("Go to Form Page"),
              ),
              SizedBox(height: 20),
              ElevatedButton(
                child: Text("Go to Stack Page"),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => StackImagePage()),
                  );
                },
              ),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
