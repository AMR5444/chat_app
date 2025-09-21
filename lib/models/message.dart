import 'package:scholar_chat/constants.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class Message {
  final String message;
  final String id;

  Message(this.message, this.id);

  factory Message.fromJson(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

    return Message(
      (data[kMessages] ?? '') as String, // safe ضد null
      (data['id'] ?? '') as String,
    );
  }
}
