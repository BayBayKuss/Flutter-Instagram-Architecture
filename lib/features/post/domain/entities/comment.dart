import 'package:cloud_firestore/cloud_firestore.dart';

class Comment {
  final String id;
  final String postId;
  final String userId;
  final String userName;
  final String text;
  final DateTime timestamp;

  Comment({
    required this.id,
    required this.postId,
    required this.text,
    required this.timestamp,
    required this.userId,
    required this.userName,
  });

  // convert comment -> json
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'postId': postId,
      'userId': userId,
      'userName': userName,
      'text': text,
      'timestamp': Timestamp.fromDate(timestamp),
    };
  }

  // convert json -> comment
  factory Comment.fromJson(Map<String, dynamic> jSon) {
    return Comment(
      id: jSon['id'],
      postId: jSon['postId'],
      text: jSon['text'],
      timestamp: (jSon['timestamp'] as Timestamp).toDate(),
      userId: jSon['userId'],
      userName: jSon['userName'],
    );
  }
}
