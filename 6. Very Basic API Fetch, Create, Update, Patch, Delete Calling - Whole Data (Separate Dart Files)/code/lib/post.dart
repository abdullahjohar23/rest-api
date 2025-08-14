// responsible for fetching data from the internet

/*
    Dummy Json file link: https://jsonplaceholder.typicode.com/posts/
    Copy and paste the Json texts into "https://app.quicktype.io/"
    Set the Language to dart & this will give you auto generated code like below
*/

// To parse this JSON data, do "final post = postFromJson(jsonString);"

import 'dart:convert';

List<Post> postsFromJson(String str) => List<Post>.from(json.decode(str).map((x) => Post.fromJson(x)));
String postsToJson(List<Post> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class Post {
    final int userId;
    final int id;
    final String title;
    final String body;

    Post({
        required this.userId,
        required this.id,
        required this.title,
        required this.body,
    });

    // Add this copyWith method
    Post copyWith({
        int? userId,
        int? id,
        String? title,
        String? body,
    }) {
        return Post(
            userId: userId ?? this.userId,
            id: id ?? this.id,
            title: title ?? this.title,
            body: body ?? this.body,
        );
    }

    factory Post.fromJson(Map<String, dynamic> json) => Post(
        userId: json['userId'],
        id: json['id'],
        title: json['title'],
        body: json['body'],
    );

    Map<String, dynamic> toJson() => {
        'userId': userId,
        'id': id,
        'title': title,
        'body': body,
    };
}
