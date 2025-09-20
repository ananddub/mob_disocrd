import 'package:freezed_annotation/freezed_annotation.dart';

part 'friend.freezed.dart';
part 'friend.g.dart';

@freezed
sealed class Friend with _$Friend {
  const factory Friend({
    required int id,
    int? userId,
    required int friendId,
    @Default(false) bool isAccepted,
    @Default(false) bool isBlocked,
    @Default(true) bool isPending,
    @Default(false) bool isFavorite,
    @Default(false) bool isRejected,
    required String status,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _Friend;

  factory Friend.fromJson(Map<String, dynamic> json) => _$FriendFromJson(json);
}
