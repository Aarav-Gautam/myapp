
import 'package:flutter/material.dart';
import 'package:lucide_flutter/lucide_flutter.dart';

void main() {
  runApp(const UnspokenApp());
}

class UnspokenApp extends StatelessWidget {
  const UnspokenApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Unspoken',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
        scaffoldBackgroundColor: const Color(0xFF121212),
        textTheme: const TextTheme(
          bodyLarge: TextStyle(color: Colors.white),
          bodyMedium: TextStyle(color: Colors.white),
        ),
      ),
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  static const List<Widget> _screens = <Widget>[
    TranslateScreen(),
    SpeakAndSignScreen(),
    LearnScreen(),
    AiAssistantScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: _screens.elementAt(_selectedIndex),
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(LucideIcons.camera),
            label: 'Translate',
          ),
          BottomNavigationBarItem(
            icon: Icon(LucideIcons.mic),
            label: 'Speak & Sign',
          ),
          BottomNavigationBarItem(
            icon: Icon(LucideIcons.bookOpen),
            label: 'Learn',
          ),
          BottomNavigationBarItem(
            icon: Icon(LucideIcons.bot),
            label: 'AI Assistant',
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.amber[800],
        unselectedItemColor: Colors.grey,
        backgroundColor: const Color(0xFF1F1F1F),
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed,
      ),
    );
  }
}

class TranslateScreen extends StatelessWidget {
  const TranslateScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Live Translation'),
        backgroundColor: const Color(0xFF1F1F1F),
        elevation: 0,
        actions: [
          Row(
            children: [
              Container(
                width: 10,
                height: 10,
                decoration: const BoxDecoration(
                  color: Colors.green,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 8),
              const Text('Active'),
              const SizedBox(width: 16),
            ],
          )
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: Container(
              color: Colors.black,
              child: const Center(
                child: Icon(
                  LucideIcons.video,
                  color: Colors.grey,
                  size: 100,
                ),
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(16.0),
            width: double.infinity,
            color: const Color(0xFF1F1F1F),
            child: const Text(
              '> Initialized...',
              style: TextStyle(color: Colors.grey),
            ),
          ),
        ],
      ),
    );
  }
}

class SpeakAndSignScreen extends StatelessWidget {
  const SpeakAndSignScreen({super.key});

 @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Text & Speech to Sign'),
        backgroundColor: const Color(0xFF1F1F1F),
        elevation: 0,
      ),
      body: Column(
        children: [
          Expanded(
            child: Container(
              color: Colors.black,
              child: const Center(
                child: Icon(
                  LucideIcons.signLanguage,
                  color: Colors.grey,
                  size: 100,
                ),
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(16.0),
            color: const Color(0xFF1F1F1F),
            child: Row(
              children: [
                const Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Type message...',
                      hintStyle: TextStyle(color: Colors.grey),
                      border: InputBorder.none,
                    ),
                    style: TextStyle(color: Colors.white),
                  ),
                ),
                IconButton(
                  icon: const Icon(LucideIcons.send, color: Colors.amber),
                  onPressed: () {},
                ),
                IconButton(
                  icon: const Icon(LucideIcons.mic, color: Colors.amber),
                  onPressed: () {},
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class LearnScreen extends StatelessWidget {
  const LearnScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Learning Mode'),
        backgroundColor: const Color(0xFF1F1F1F),
        elevation: 0,
      ),
      body: ListView(
        children: const [
          ListTile(
            leading: Icon(LucideIcons.hand, color: Colors.amber),
            title: Text('Hello', style: TextStyle(color: Colors.white)),
            trailing: Icon(Icons.play_circle, color: Colors.green),
          ),
          ListTile(
            leading: Icon(LucideIcons.hand, color: Colors.amber),
            title: Text('Thank You', style: TextStyle(color: Colors.white)),
            trailing: Icon(Icons.play_circle, color: Colors.green),
          ),
          ListTile(
            leading: Icon(LucideIcons.hand, color: Colors.amber),
            title: Text('Yes', style: TextStyle(color: Colors.white)),
            trailing: Icon(Icons.play_circle, color: Colors.green),
          ),
          ListTile(
            leading: Icon(LucideIcons.hand, color: Colors.amber),
            title: Text('No', style: TextStyle(color: Colors.white)),
            trailing: Icon(Icons.play_circle, color: Colors.green),
          ),
          ListTile(
            leading: Icon(LucideIcons.hand, color: Colors.amber),
            title: Text('Please', style: TextStyle(color: Colors.white)),
            trailing: Icon(Icons.play_circle, color: Colors.green),
          ),
          ListTile(
            leading: Icon(LucideIcons.hand, color: Colors.amber),
            title: Text('Help', style: TextStyle(color: Colors.white)),
            trailing: Icon(Icons.play_circle, color: Colors.green),
          ),
        ],
      ),
    );
  }
}


class AiAssistantScreen extends StatelessWidget {
  const AiAssistantScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('AI Assistant'),
        backgroundColor: const Color(0xFF1F1F1F),
        elevation: 0,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16.0),
              children: const [
                Text('AI: Hello! How can I help you today?', style: TextStyle(color: Colors.white)),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.all(16.0),
            color: const Color(0xFF1F1F1F),
            child: Row(
              children: [
                const Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Ask me anything...',
                      hintStyle: TextStyle(color: Colors.grey),
                      border: InputBorder.none,
                    ),
                    style: TextStyle(color: Colors.white),
                  ),
                ),
                IconButton(
                  icon: const Icon(LucideIcons.send, color: Colors.amber),
                  onPressed: () {},
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
