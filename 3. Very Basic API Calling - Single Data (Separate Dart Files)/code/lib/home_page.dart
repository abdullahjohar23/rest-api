import 'package:flutter/material.dart';
import 'post.dart';
import 'remote_services.dart';

class HomePage extends StatefulWidget {
    const HomePage({super.key});

    @override
    State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
    Post? post;
    bool isLoading = true;
    String errorMessage = '';

    @override
    void initState() {
        super.initState();
        loadPost();
    }

    Future<void> loadPost() async {
        try {
            final fetchedPost = await RemoteServices.fetchPost();
            setState(() {
                post = fetchedPost;
                isLoading = false;
            });
        } catch (e) {
            setState(() {
                isLoading = false;
                errorMessage = 'Failed to load post: ${e.toString()}';
            });
        }
    }

    @override
    Widget build(BuildContext context) {
        return Scaffold(
            body: isLoading ? const Center(child: CircularProgressIndicator()) : errorMessage.isNotEmpty
            ? Center(child: Text(errorMessage))
            : Padding(
                padding: const EdgeInsets.only(top: 100, left: 30, right: 30),
                
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                        Text('User ID: ${post?.userId ?? 'N/A'}', style: const TextStyle(fontSize: 18)),
                        const SizedBox(height: 15),
                        
                        Text('Post ID: ${post?.id ?? 'N/A'}', style: const TextStyle(fontSize: 18)),
                        const SizedBox(height: 15),

                        Text('Title: ${post?.title ?? 'No Title'}', style: const TextStyle(fontSize: 16)),
                        const SizedBox(height: 15),
                        
                        Text('Body: ${post?.body ?? 'No Body'}', style: const TextStyle(fontSize: 16)),
                        const SizedBox(height: 15),
                    ],
                ),
            ),
        );
    }
}
