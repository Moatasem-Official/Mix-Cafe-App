// 1. Offer Model & Status Enum

import 'package:cloud_firestore/cloud_firestore.dart';

enum OfferStatus { Active, Scheduled, Expired }

class Offer {
  final String id;
  final String title;
  final String description;
  final String imageUrl;
  final DateTime startDate;
  final DateTime endDate;
  bool isAllowedToOrder;

  Offer({
    required this.id,
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.startDate,
    required this.endDate,
    required this.isAllowedToOrder,
  });

  static Offer fromMap(Map<String, dynamic> data, String id) {
    return Offer(
      id: id,
      title: data['title'],
      description: data['description'],
      imageUrl: data['imageUrl'],
      startDate: data['startDate'].toDate(),
      endDate: data['endDate'].toDate(),
      isAllowedToOrder: data['isAllowedToOrder'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'imageUrl': imageUrl,
      'startDate': Timestamp.fromDate(startDate),
      'endDate': Timestamp.fromDate(endDate),
      'isAllowedToOrder': isAllowedToOrder,
    };
  }
}
