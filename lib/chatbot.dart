import 'package:flutter/material.dart';
import 'chatbot_data.dart'; // Import the data file for chatbot responses
import 'home_screen.dart'; // Import the HomeScreen

void main() {
  runApp(ChatbotScreen());
}

class ChatbotScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Livestock Care Chatbot',
      theme: ThemeData(
        primarySwatch: Colors.green,
      ),
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Livestock Care Chatbot'),
        backgroundColor: Colors.green,
        leading: IconButton(
            icon: Icon(Icons.arrow_back),
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(
                    builder: (context) =>
                        HomeScreens()), // Navigate to HomeScreen
                (Route<dynamic> route) => false, // Remove all previous routes
              );
            }),
        actions: [
          PopupMenuButton<String>(
            icon: Icon(Icons.language),
            onSelected: (String language) {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ChatScreen(language: language),
                ),
              );
            },
            itemBuilder: (BuildContext context) {
              return {'English', 'Hindi', 'Tamil', 'Telugu'}
                  .map((String language) {
                return PopupMenuItem<String>(
                  value: language,
                  child: Text(language),
                );
              }).toList();
            },
          ),
        ],
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ChatScreen(language: 'English'),
              ),
            );
          },
          child: Text('Start Chat'),
        ),
      ),
    );
  }
}

class ChatScreen extends StatefulWidget {
  final String language;

  ChatScreen({required this.language});

  @override
  _ChatScreenState createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  TextEditingController _controller = TextEditingController();
  String _response = '';

  // Function to get chatbot response based on the selected language
  void _getChatbotResponse() {
    String query = _controller.text;
    String response = getChatbotResponse(query, widget.language);
    setState(() {
      _response = response;
    });
  }

  // Function to handle Enter key press
  void _handleEnterKey(String value) {
    _getChatbotResponse();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Chat with Bot - ${widget.language}'),
        backgroundColor: Colors.green,
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(
                context); // This takes the user back to the HomeScreen
          },
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Text(
                      'Response: $_response',
                      style: TextStyle(fontSize: 18),
                    ),
                    SizedBox(height: 20),
                  ],
                ),
              ),
            ),
            TextField(
              controller: _controller,
              decoration: InputDecoration(
                hintText: 'Ask me something...',
                border: OutlineInputBorder(),
              ),
              onSubmitted: _handleEnterKey, // Handle Enter key press
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed:
                  _getChatbotResponse, // Use the same function for button press
              child: Text('Send'),
            ),
          ],
        ),
      ),
    );
  }
}
