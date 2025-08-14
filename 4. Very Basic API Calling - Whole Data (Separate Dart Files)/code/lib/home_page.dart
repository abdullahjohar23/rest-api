import 'post.dart';
import 'remote_services.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
    const HomePage({super.key});

    @override
    State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
    List<Post> posts = [];
    bool isLoading = true;
    String errorMessage = '';

    @override
    void initState() {
        super.initState();
        loadPosts();
    }

    Future<void> loadPosts() async {
        try {
            final fetchedPosts = await RemoteServices.fetchPosts();
            setState(() {
                posts = fetchedPosts ?? [];
                isLoading = false;
            });
        } catch (e) {
            setState(() {
                isLoading = false;
                errorMessage = 'Failed to load posts: ${e.toString()}';
            });
        }
    }

    @override
    Widget build(BuildContext context) {
        return Scaffold(
            appBar: AppBar(
                title: const Text('All Posts'),
                actions: [
                    IconButton(
                        icon: const Icon(Icons.refresh),
                        onPressed: loadPosts,
                    ),
                ],
            ),
        
            body: isLoading ? const Center(child: CircularProgressIndicator()) : errorMessage.isNotEmpty
            ? Center(child: Text(errorMessage))
            : ListView.builder(
                itemCount: posts.length,
                itemBuilder: (context, index) {
                    final post = posts[index];
                    return Card(
                        margin: const EdgeInsets.only(left: 30, right: 30, bottom: 20),
                        color: Colors.lightGreen,
                        
                        child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
                            child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                
                                children: [
                                    Text('Post ${post.id}', style: Theme.of(context).textTheme.titleMedium),
                                    const SizedBox(height: 12),

                                    Text('Post Title: ${post.title}'),
                                    const SizedBox(height: 12),
                                    
                                    Text('Post Body: ${post.body}'),
                                    const SizedBox(height: 12),
                                    
                                    Text('User ID: ${post.userId}'),
                                    const SizedBox(height: 12),
                                ],
                            ),
                        ),
                    );
                },
            ),
        );
    }
}
