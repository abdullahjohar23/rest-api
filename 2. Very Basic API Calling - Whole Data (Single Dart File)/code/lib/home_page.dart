import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class HomePage extends StatefulWidget {
    const HomePage({super.key});

    @override
    State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
    List postsList = [];
    bool isLoading = true;

    @override
    void initState() {
        super.initState();
        fetchData();
    }

    Future<void> fetchData() async {
        final url = Uri.parse('https://jsonplaceholder.typicode.com/posts');
        final response = await http.get(url);

        if (response.statusCode == 200) {
            final data = jsonDecode(response.body);

            setState(() {
                postsList = data;
                isLoading = false;
            });
        } else {
            setState(() {
                isLoading = false;
            });
        }
    }

    @override
    Widget build(BuildContext context) {
        return Scaffold(
            body: isLoading
            ? Center(child: CircularProgressIndicator())
            : ListView.builder(
                itemCount: postsList.length,
                itemBuilder: (context, index) {
                    final post = postsList[index];

                    return Card(
                        margin: EdgeInsets.all(8),
                        child: Padding(
                            padding: EdgeInsets.all(12),
                            child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                    Text(
                                        'User ID: ${post['userId']}',
                                        style: TextStyle(
                                            fontSize: 20,
                                            color: Colors.deepOrangeAccent
                                        ),
                                    ),

                                    Text(
                                        'ID: ${post['id']}',
                                        style: TextStyle(
                                            fontSize: 20,
                                            color: Colors.deepOrangeAccent
                                        ),
                                    ),

                                    Text(
                                        'Title: ${post['title']}',
                                        style: TextStyle(
                                            fontSize: 20,
                                            color: Colors.deepOrangeAccent
                                        ),
                                    ),

                                    Text(
                                        'Body: ${post['body']}',
                                        style: TextStyle(
                                            fontSize: 20,
                                            color: Colors.deepOrangeAccent
                                        ),
                                    ),
                                ],
                            ),
                        ),
                    );
                }
            ),
        );
    }
}
