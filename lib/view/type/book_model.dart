
import 'package:meta/meta.dart';
import 'dart:convert';

class BookModel {
    final String? title;
    final String? description;
    final String? author;
    final int id;
    final DateTime? createdAt;
    final DateTime? updatedAt;
    final List<dynamic> hadiths;

    BookModel({
        required this.title,
        required this.description,
        required this.author,
        required this.id,
        required this.createdAt,
        required this.updatedAt,
        required this.hadiths,
    });

    factory BookModel.fromRawJson(String str) => BookModel.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory BookModel.fromJson(Map<String, dynamic> json) => BookModel(
        title: json["title"],
        description: json["description"],
        author: json["author"],
        id: json["id"],
        createdAt: json["created_at"] != null ? DateTime.parse(json["created_at"]) : null,
        updatedAt:json["updated_at"] != null ? DateTime.parse(json["updated_at"]) : null,
        hadiths: List<dynamic>.from(json["hadiths"] ?? []).map((x) => x).toList(),
    );

    Map<String, dynamic> toJson() => {
        "title": title,
        "description": description,
        "author": author,
        "id": id,
        "created_at":  createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "hadiths": List<dynamic>.from(hadiths.map((x) => x)),
    };
}
