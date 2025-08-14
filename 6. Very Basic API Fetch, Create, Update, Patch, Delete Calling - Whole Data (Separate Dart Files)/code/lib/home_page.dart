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
    bool isLoading = false;
    Post? _postToEdit;

    final TextEditingController _titleController = TextEditingController();
    final TextEditingController _bodyController = TextEditingController();

    @override
    void initState() {
        super.initState();
        _loadPosts();
    }

    Future<void> _loadPosts() async {
        setState(() => isLoading = true);
        try {
            final result = await RemoteServices.fetchPosts();
            setState(() => posts = result);
        } finally {
            setState(() => isLoading = false);
        }
    }

    Future<void> _createPost() async {
        final newPost = Post(
            userId: 1, // Hardcoded for demo
            id: posts.isEmpty ? 1 : posts.last.id + 1,
            title: _titleController.text,
            body: _bodyController.text,
        );
    
        try {
            await RemoteServices.createPost(newPost);
            setState(() => posts.insert(0, newPost));
            _clearForm();
            _showMessage('Post created successfully!');
        } catch (e) {
            _showMessage('Failed to create post');
        }
    }

    Future<void> _updatePost() async {
        if (_postToEdit == null) return;
        
        try {
            await RemoteServices.updatePost(_postToEdit!.copyWith(
                title: _titleController.text,
                body: _bodyController.text,
            ));
            _showMessage('Update successful (not persisted in real API)');
            _clearForm();
            _loadPosts();
        } catch (e) {
            _showMessage('Failed to update');
        }
    }

    Future<void> _deletePost(int id) async {
        try {
            await RemoteServices.deletePost(id);
            _showMessage('Delete successful (not persisted in real API)');
            _loadPosts();
        } catch (e) {
            _showMessage('Failed to delete');
        }
    }

    void _editPost(Post post) {
        _postToEdit = post;
        _titleController.text = post.title;
        _bodyController.text = post.body;
    }

    void _clearForm() {
        _postToEdit = null;
        _titleController.clear();
        _bodyController.clear();
    }

    void _showMessage(String message) {
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(message)),
        );
    }

    @override
    Widget build(BuildContext context) {
        return Scaffold(
            appBar: AppBar(title: const Text('Posts CRUD')),
            
            body: Column(
                children: [
                    Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                            children: [
                                TextField(
                                    controller: _titleController,
                                    decoration: const InputDecoration(labelText: 'Title'),
                                ),
                                
                                TextField(
                                    controller: _bodyController,
                                    decoration: const InputDecoration(labelText: 'Body'),
                                    maxLines: 3,
                                ),
                                
                                const SizedBox(height: 16),
                                
                                Row(
                                    children: [
                                        ElevatedButton(
                                            onPressed: _postToEdit == null ? _createPost : _updatePost,
                                            child: Text(_postToEdit == null ? 'Create' : 'Update'),
                                        ),
                                        
                                        if (_postToEdit != null) ...[
                                            const SizedBox(width: 8),
                                            
                                            TextButton(
                                                onPressed: _clearForm,
                                                child: const Text('Cancel'),
                                            ),
                                        ],
                                    ],
                                ),
                            ],
                        ),
                    ),
                    
                    Expanded(
                        child: isLoading
                        ? const Center(child: CircularProgressIndicator())
                        : ListView.builder(
                            itemCount: posts.length,
                            itemBuilder: (context, index) {
                                final post = posts[index];
                                
                                return Card(
                                    color: const Color.fromARGB(255, 204, 204, 204),
                                    margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                                    
                                    child: Padding(
                                        padding: const EdgeInsets.all(12.0),
                                        child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                                // Display ID and UserID here
                                                Row(
                                                    children: [
                                                        Text('ID: ${post.id}', style: const TextStyle(fontWeight: FontWeight.bold)),
                                                        const SizedBox(width: 16),
                                                        Text('User ID: ${post.userId}', style: const TextStyle(color: Colors.grey)),
                                                    ],
                                                ),
                                                
                                                const SizedBox(height: 8),
                                                
                                                Text(post.title, style: Theme.of(context).textTheme.titleMedium),
                                                const SizedBox(height: 4),
                                                
                                                Text(post.body),
                                                const SizedBox(height: 8),
                                                
                                                Row(
                                                    mainAxisAlignment: MainAxisAlignment.end,
                                                    children: [
                                                        IconButton(
                                                            icon: const Icon(Icons.edit),
                                                            onPressed: () => _editPost(post),
                                                        ),
                                                        
                                                        IconButton(
                                                            icon: const Icon(Icons.delete, color: Colors.red),
                                                            onPressed: () => _deletePost(post.id),
                                                        ),
                                                    ],
                                                ),
                                            ],
                                        ),
                                    ),
                                );
                            },
                        ),
                    ),
                ],
            ),
        );
    }

    @override
    void dispose() {
        _titleController.dispose();
        _bodyController.dispose();
        super.dispose();
    }
}
