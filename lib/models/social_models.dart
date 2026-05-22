import 'package:flutter/material.dart';

class SocialPost {
  SocialPost({
    required this.id,
    required this.authorId,
    required this.authorName,
    required this.authorAvatarUrl,
    required this.text,
    required this.createdAt,
    this.imageUrl,
    this.linkedBubbleId,
    this.likes = 0,
    this.likedByMe = false,
  });

  final String id;
  final String authorId;
  final String authorName;
  final String authorAvatarUrl;
  final String text;
  final DateTime createdAt;
  final String? imageUrl;
  final String? linkedBubbleId;
  int likes;
  bool likedByMe;
}

class ProfileReview {
  ProfileReview({
    required this.id,
    required this.reviewerId,
    required this.reviewerName,
    required this.targetUserId,
    required this.safetyRating,
    required this.comment,
    required this.createdAt,
  });

  final String id;
  final String reviewerId;
  final String reviewerName;
  final String targetUserId;
  final double safetyRating;
  final String comment;
  final DateTime createdAt;
}

class Vouch {
  Vouch({
    required this.id,
    required this.voucherId,
    required this.voucherName,
    required this.targetUserId,
    required this.message,
    required this.createdAt,
  });

  final String id;
  final String voucherId;
  final String voucherName;
  final String targetUserId;
  final String message;
  final DateTime createdAt;
}

class PlaceReview {
  PlaceReview({
    required this.id,
    required this.authorName,
    required this.rating,
    required this.comment,
    required this.createdAt,
  });

  final String id;
  final String authorName;
  final double rating;
  final String comment;
  final DateTime createdAt;
}

class MenuItem {
  MenuItem({required this.name, required this.price, this.description});

  final String name;
  final String price;
  final String? description;
}

enum NotificationType {
  joinAccepted,
  friendRequest,
  friendAccepted,
  newPost,
  vouch,
  review,
  nearYou,
}

class AppNotification {
  AppNotification({
    required this.id,
    required this.title,
    required this.body,
    required this.createdAt,
    required this.type,
    this.isRead = false,
    this.bubbleId,
    this.userId,
  });

  final String id;
  final String title;
  final String body;
  final DateTime createdAt;
  final NotificationType type;
  bool isRead;
  final String? bubbleId;
  final String? userId;
}

class ChatThread {
  ChatThread({
    required this.bubbleId,
    required this.title,
    required this.emoji,
    required this.color,
    required this.lastMessage,
    required this.updatedAt,
    this.unread = 0,
  });

  final String bubbleId;
  final String title;
  final String emoji;
  final Color color;
  String lastMessage;
  DateTime updatedAt;
  int unread;
}
