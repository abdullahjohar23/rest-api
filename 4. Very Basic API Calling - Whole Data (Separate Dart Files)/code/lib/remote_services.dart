import 'post.dart';
import 'package:http/http.dart' as http;

class RemoteServices {
    static Future<List<Post>?> fetchPosts() async {
        final uri = 'https://jsonplaceholder.typicode.com/posts';
        final parsedUri = Uri.parse(uri);
        final response = await http.get(parsedUri);
        
        if (response.statusCode == 200) {
            return postsFromJson(response.body);
        }
        return null;
    }
}
