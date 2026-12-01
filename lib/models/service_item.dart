import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class ServiceItem {
  final String id;
  final String title;
  final String description;
  final String iconKey;

  ServiceItem({
    required this.id,
    required this.title,
    required this.description,
    required this.iconKey,
  });

  // Curated icon choices for the user to pick from
  static const Map<String, IconData> iconOptions = {
    'build': Icons.build_rounded,
    'medical': Icons.medical_services_rounded,
    'code': Icons.code_rounded,
    'design': Icons.palette_rounded,
    'delivery': Icons.local_shipping_rounded,
    'support': Icons.support_agent_rounded,
  };

  IconData get iconData => iconOptions[iconKey] ?? Icons.miscellaneous_services_rounded;

  factory ServiceItem.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return ServiceItem(
      id: doc.id,
      title: data['title'] ?? '',
      description: data['description'] ?? '',
      iconKey: data['iconKey'] ?? 'build',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
      'iconKey': iconKey,
      'updatedAt': FieldValue.serverTimestamp(),
    };
  }
}