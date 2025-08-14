import 'post.dart';
import 'package:http/http.dart' as http;

class RemoteServices {
    static Future<Post?> fetchPost() async {
        final uri = 'https://jsonplaceholder.typicode.com/posts/1';
        final parsedUri = Uri.parse(uri);

        final response = await http.get(parsedUri);
        
        if (response.statusCode == 200) {
            return postFromJson(response.body);
        }
        return null;
    }
}
