class Offer {
  final String sdp;

  Offer({required this.sdp});

  factory Offer.fromJson(Map<String, dynamic> json) {
    return Offer(sdp: json['sdp'] ?? '');
  }

  Map<String, dynamic> toJson() => {'sdp': sdp};
}

class Answer {
  final String sdp;

  Answer({required this.sdp});

  factory Answer.fromJson(Map<String, dynamic> json) {
    return Answer(sdp: json['sdp'] ?? '');
  }

  Map<String, dynamic> toJson() => {'sdp': sdp};
}

class IceCandidate {
  final String candidate;
  final String sdpMid;
  final int sdpMLineIndex;

  IceCandidate({
    required this.candidate,
    required this.sdpMid,
    required this.sdpMLineIndex,
  });

  factory IceCandidate.fromJson(Map<String, dynamic> json) {
    return IceCandidate(
      candidate: json['candidate'] ?? '',
      sdpMid: json['sdpMid'] ?? '',
      sdpMLineIndex: json['sdpMLineIndex'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() => {
    'candidate': candidate,
    'sdpMid': sdpMid,
    'sdpMLineIndex': sdpMLineIndex,
  };
}
