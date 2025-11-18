class SocketPayload {
  final Map<String, dynamic> data;
  final String event;
  final String topic;

  SocketPayload(this.data, this.event, this.topic);

  Map<String, dynamic> toJson() {
    return {'data': data, 'event': event, 'topic': topic};
  }
}
