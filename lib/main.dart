import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.black87,
          centerTitle: true,
          title: const Text(
            'List Tile',
            style: TextStyle(
              color: Colors.amber,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        body: ListView(
          children: const [
            Chat(name: 'ahmed', message: 'How are you?', time: '02:07'),
            Chat(name: 'ali', message: 'Hello', time: '03:11'),
            Chat(name: 'mohamed', message: 'HI', time: '04:10'),
            Chat(name: 'omar', message: 'I am omar', time: '05:00'),
            Chat(name: 'amr', message: 'lets meet', time: '14:07'),
            Chat(name: 'mohand', message: 'come on', time: '18:00'),
          ],
        ),
      ),
    );
  }
}

class Chat extends StatelessWidget {
  final String name;
  final String message;
  final String time;

  const Chat({
    super.key,
    required this.name,
    required this.message,
    required this.time,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const CircleAvatar(
        child: Icon(Icons.person),
      ),
      title: Text(
        name,
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
      subtitle: Text(message),
      trailing: Text(
        time,
        style: const TextStyle(fontSize: 12, color: Colors.grey),
      ),
    );
  }
}
