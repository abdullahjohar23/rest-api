import 'post.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class RemoteServices {
    static const String uri = 'https://jsonplaceholder.typicode.com/posts';

    // GET - Fetch single post
    static Future<Post?> fetchPost(int id) async {
        final response = await http.get(Uri.parse('$uri/$id'));
        return response.statusCode == 200 ? postFromJson(response.body) : null;
    }

    // POST - Create new post
    static Future<Post?> createPost(Post post) async {
        final response = await http.post(
            Uri.parse(uri),
            headers: {'Content-Type': 'application/json'},
            body: postToJson(post),
        );
        return response.statusCode == 201 ? postFromJson(response.body) : null;
    }

    // PUT - Update entire post
    static Future<Post?> updatePost(Post post) async {
        final response = await http.put(
            Uri.parse('$uri/${post.id}'),
            headers: {'Content-Type': 'application/json'},
            body: postToJson(post),
        );
        return response.statusCode == 200 ? postFromJson(response.body) : null;
    }

    // PATCH - Partial update
    static Future<Post?> patchPost(int id, Map<String, dynamic> updates) async {
        final response = await http.patch(
            Uri.parse('$uri/$id'),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode(updates),
        );
        return response.statusCode == 200 ? postFromJson(response.body) : null;
    }

    // DELETE - Remove post
    static Future<bool> deletePost(int id) async {
        final response = await http.delete(Uri.parse('$uri/$id'));
        return response.statusCode == 200;
    }
}
