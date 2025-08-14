import 'dart:convert';
import 'package:code/post.dart';
import 'package:http/http.dart' as http;

class RemoteServices {
    static const String uri = 'https://jsonplaceholder.typicode.com/posts';

    // GET all posts
    static Future<List<Post>> fetchPosts() async {
        final response = await http.get(Uri.parse(uri));
        if (response.statusCode == 200) {
            return postsFromJson(response.body);
        }
        throw Exception('Failed to load posts');
    }

    // CREATE post (actually works in JSONPlaceholder)
    static Future<Post> createPost(Post post) async {
        final response = await http.post(
            Uri.parse(uri),
            headers: {'Content-Type': 'application/json'},
            body: postsToJson([post]),
        );
        if (response.statusCode == 201) {
            return Post.fromJson(json.decode(response.body));
        }
        throw Exception('Failed to create post');
    }

    // UPDATE post (mock)
    static Future<void> updatePost(Post post) async {
        await http.put(
            Uri.parse('$uri/${post.id}'),
            headers: {'Content-Type': 'application/json'},
            body: postsToJson([post]),
        );
        // Always return success since we're mocking
    }

    // DELETE post (mock)
    static Future<void> deletePost(int id) async {
        await http.delete(Uri.parse('$uri/$id'));
        // Always return success since we're mocking
    }
}
