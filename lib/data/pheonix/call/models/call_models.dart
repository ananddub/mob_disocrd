class UserData {
  final String id;
  final String username;
  
  UserData({required this.id, required this.username});
  
  factory UserData.fromJson(Map<String, dynamic> json) {
    return UserData(
      id: json['id'],
      username: json['username'],
    );
  }
  
  Map<String, dynamic> toJson() {
    return {'id': id, 'username': username};
  }
}

class CallInvite {
  final UserData user;
  final String callId;
  final String callType;
  
  CallInvite({
    required this.user,
    required this.callId,
    this.callType = 'video',
  });
  
  factory CallInvite.fromJson(Map<String, dynamic> json) {
    return CallInvite(
      user: UserData.fromJson(json['user']),
      callId: json['call_id'],
      callType: json['call_type'] ?? 'video',
    );
  }
  
  Map<String, dynamic> toJson() {
    return {
      'user': user.toJson(),
      'call_id': callId,
      'call_type': callType,
    };
  }
}

class CallResponse {
  final String callId;
  final String userId;
  final bool accepted;
  
  CallResponse({
    required this.callId,
    required this.userId,
    required this.accepted,
  });
  
  factory CallResponse.fromJson(Map<String, dynamic> json) {
    return CallResponse(
      callId: json['call_id'],
      userId: json['user_id'],
      accepted: json['accepted'],
    );
  }
  
  Map<String, dynamic> toJson() {
    return {
      'call_id': callId,
      'user_id': userId,
      'accepted': accepted,
    };
  }
}

class CallEnd {
  final String callId;
  final String userId;
  
  CallEnd({required this.callId, required this.userId});
  
  factory CallEnd.fromJson(Map<String, dynamic> json) {
    return CallEnd(
      callId: json['call_id'],
      userId: json['user_id'],
    );
  }
  
  Map<String, dynamic> toJson() {
    return {
      'call_id': callId,
      'user_id': userId,
    };
  }
}

class CallJoin {
  final String callId;
  final String userId;
  
  CallJoin({required this.callId, required this.userId});
  
  factory CallJoin.fromJson(Map<String, dynamic> json) {
    return CallJoin(
      callId: json['call_id'],
      userId: json['user_id'],
    );
  }
  
  Map<String, dynamic> toJson() {
    return {
      'call_id': callId,
      'user_id': userId,
    };
  }
}
