import 'post.dart';
import 'remote_services.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
    Post? post;
    bool isLoading = false;
    String message = '';

    final TextEditingController _titleController = TextEditingController();
    final TextEditingController _bodyController = TextEditingController();

    @override
    void initState() {
        super.initState();
        _fetchPost(1); // Default to post with ID 1
    }

    Future<void> _fetchPost(int id) async {
        setState(() {
            isLoading = true;
            message = '';
        });

        try {
            final fetchedPost = await RemoteServices.fetchPost(id);
            setState(() {
                post = fetchedPost;
                if (fetchedPost != null) {
                _titleController.text = fetchedPost.title;
                _bodyController.text = fetchedPost.body;
                }
            });
        } catch (e) {
            setState(() => message = 'Error: ${e.toString()}');
        } finally {
            setState(() => isLoading = false);
        }
    }

    Future<void> _updatePost() async {
        if (post == null) return;
        
        setState(() {
            isLoading = true;
            message = '';
        });
        
        try {
            final updatedPost = post!.copyWith(
                title: _titleController.text,
                body: _bodyController.text,
            );
            final result = await RemoteServices.updatePost(updatedPost);
            setState(() {
                post = result;
                message = 'Post updated successfully!';
            });
        } catch (e) {
            setState(() => message = 'Error: ${e.toString()}');
        } finally {
            setState(() => isLoading = false);
        }
    }

    Future<void> _deletePost() async {
        if (post == null) return;
        
        setState(() {
            isLoading = true;
            message = '';
        });
        
        try {
            final success = await RemoteServices.deletePost(post!.id);
            setState(() {
                if (success) {
                    post = null;
                    _titleController.clear();
                    _bodyController.clear();
                    message = 'Post deleted successfully!';
                } else {
                    message = 'Failed to delete post';
                }
            });
        } catch (e) {
            setState(() => message = 'Error: ${e.toString()}');
        } finally {
            setState(() => isLoading = false);
        }
    }

    @override
    void dispose() {
        _titleController.dispose();
        _bodyController.dispose();
        super.dispose();
    }

    @override
    Widget build(BuildContext context) {
        return Scaffold(
            appBar: AppBar(title: const Text('Post CRUD')),
        
            body: Padding(
                padding: const EdgeInsets.all(16.0),
                child: isLoading
                ? const Center(child: CircularProgressIndicator())
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                        if (message.isNotEmpty)
                            Padding(
                                padding: const EdgeInsets.only(bottom: 16),
                                child: Text(
                                    message,
                                    style: TextStyle(
                                        color: message.contains('Error') ? Colors.red : Colors.green,
                                    ),
                                ),
                            ),
                        
                            TextField(
                                controller: _titleController,
                                decoration: const InputDecoration(labelText: 'Title'),
                            ),
                            TextField(
                                controller: _bodyController,
                                decoration: const InputDecoration(labelText: 'Body'),
                                maxLines: 3,
                            ),
                            const SizedBox(height: 20),
                            Row(
                                children: [
                                    Expanded(
                                        child: ElevatedButton(
                                            onPressed: _updatePost,
                                            child: const Text('Update Post'),
                                        ),
                                    ),
                                    const SizedBox(width: 10),
                                    Expanded(
                                        child: ElevatedButton(
                                            onPressed: _deletePost,
                                            style: ElevatedButton.styleFrom(
                                                backgroundColor: Colors.red,
                                            ),
                                            child: const Text('Delete Post', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),),
                                        ),
                                    ),
                                ],
                            ),

                            const SizedBox(height: 20),

                        if (post != null) ...[
                            const Divider(),
                            Text('Current Post:', style: Theme.of(context).textTheme.titleMedium),
                            Text('ID: ${post!.id}'),
                            Text('User ID: ${post!.userId}'),
                            const SizedBox(height: 10),
                            Text('Title: ${post!.title}'),
                            const SizedBox(height: 5),
                            Text('Body: ${post!.body}'),
                        ],
                    ],
                ),
            ),
        );
    }
}
