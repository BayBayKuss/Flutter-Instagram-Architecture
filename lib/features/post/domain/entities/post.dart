import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:instagram_clone/features/post/domain/entities/comment.dart';

class Post {
  final String id;
  final String userId;
  final String userName;
  final String text;
  final String imageUrl;
  final DateTime timestamp;
  final List<String> likes; // store uids
  final List<Comment> comments;

  Post({
    required this.id,
    required this.imageUrl,
    required this.text,
    required this.timestamp,
    required this.userId,
    required this.userName,
    required this.likes,
    required this.comments,
  });

  Post copyWith({String? imageUrl}) {
    return Post(
      id: id,
      imageUrl: imageUrl ?? this.imageUrl,
      text: text,
      timestamp: timestamp,
      userId: userId,
      userName: userName,
      likes: likes,
      comments: comments,
    );
  }

  // convert post -> json
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'name': userName,
      'text': text,
      'imageUrl': imageUrl,
      'timestamp': Timestamp.fromDate(timestamp),
      'likes': likes,
      'comments': comments.map((comment) => comment.toJson()).toList(),
    };
  }

  // convert json -> post
  factory Post.fromJson(Map<String, dynamic> json) {
    // preapre comments
    final List<Comment> comments =
        (json['comments'] as List<dynamic>?)
            ?.map((commentJson) => Comment.fromJson(commentJson))
            .toList() ??
        [];
    return Post(
      id: json['id'],
      imageUrl: json['imageUrl'],
      text: json['text'],
      timestamp: (json['timestamp'] as Timestamp).toDate(),
      userId: json['userId'],
      userName: json['name'],
      likes: List<String>.from(json['likes'] ?? []),
      comments: comments,
    );
  }
}
