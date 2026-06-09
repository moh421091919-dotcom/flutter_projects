import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:chat_app/constants.dart';

class Message {
  final String message;
  final String senderId;
  final String receiverId;
  final Timestamp timestamp;

  Message(this.message, this.senderId, this.receiverId, this.timestamp);

  factory Message.fromJson(jsonData) {
    return Message(
      jsonData[kMessage],
      jsonData['senderId'],
      jsonData['receiverId'],
      jsonData[kCreatedAt],
    );
  }
}
