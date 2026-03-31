import 'package:flutter/material.dart';
import 'package:tiebreaker_app/screens/processing_screen.dart';


class HomeScreen extends StatefulWidget{
  const HomeScreen ({super.key});
  
  @override 
  State<HomeScreen> createState() => _HomeScreenState();
  
}

class _HomeScreenState extends State<HomeScreen> {
  final _controller = TextEditingController();
  
  
  @override
  Widget build(BuildContext context) {
    return Scaffold (
      appBar: AppBar(title: const Text('                                          ▂▃▅▇█▓▒  𝗧𝗜𝗘𝗕𝗥𝗘𝗔𝗞𝗘𝗥  ▒▓█▇▅▃▂')),
      body: Padding(
          padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: _controller,
              decoration: const InputDecoration(labelText: '𝑾𝑯𝑨𝑻 𝑨𝑹𝑬 𝑾𝑬 𝑽𝑰𝑩𝑰𝑵𝑮 𝑾𝑰𝑻𝑯? 👋'),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
                onPressed: () {
                  if (_controller.text.isNotEmpty) {
                    Navigator.push(context, MaterialPageRoute(builder: (_)=> ProcessingScreen(decision: _controller.text)));
                  }
                },
                
                child: const Text('𝗱𝗲-𝗰𝗹𝘂𝘁𝘁𝗲𝗿 𝗺𝘆 𝗯𝗿𝗮𝗶𝗻👽'),
            ),
          ],
        ),

      ),
    );
  }
}