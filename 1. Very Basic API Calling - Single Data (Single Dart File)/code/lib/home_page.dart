import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class HomePage extends StatefulWidget {
    const HomePage({super.key});

    @override
    State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
    String userId = 'Loading...';
    String id = 'Loading...';
    String title = 'Loading...';
    String body = 'Loading...';

    @override
    void initState() {
        super.initState();
        fetchData();
    }

    Future<void> fetchData() async {
        final url = Uri.parse('https://jsonplaceholder.typicode.com/posts/1');
        final response = await http.get(url);

        if (response.statusCode == 200) {
            final data = jsonDecode(response.body);

            setState(() {
                userId = data['userId'].toString();
                id = data['id'].toString();
                title = data['title'];
                body = data['body'];
            });
        } else {
            setState(() {
                title = 'Failed to load data';
            });
        }
    }

    @override
    Widget build(BuildContext context) {
        return Scaffold(
            body: Center(
                child: Padding(
                    // padding: const EdgeInsets.symmetric(horizontal: 15),
                    padding: const EdgeInsets.symmetric(horizontal: 15),

                    child: Text(
                        'userId: $userId\n\nid: $id\n\ntitle: $title\n\nbody: $body',
                        textAlign: TextAlign.start,
                        
                        style: const TextStyle(
                            fontSize: 20,
                            color: Colors.deepOrangeAccent,
                            fontWeight: FontWeight.bold
                        ),
                    ),
                ),
            ),
        );
    }
}
