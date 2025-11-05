/// Attachment model matching JSON schema directly

class AttachmentPayload {
  final String message_id;
  final String attachment_id;
  final String attachment_url;
  final String attachment_type;
  final int? file_size;
  final String? file_name;

  AttachmentPayload({
    required this.message_id,
    required this.attachment_id,
    required this.attachment_url,
    required this.attachment_type,
    this.file_size,
    this.file_name,
  });

  Map<String, dynamic> toJson() {
    return {
      'message_id': message_id,
      'attachment_id': attachment_id,
      'attachment_url': attachment_url,
      'attachment_type': attachment_type,
      if (file_size != null) 'file_size': file_size,
      if (file_name != null) 'file_name': file_name,
    };
  }

  factory AttachmentPayload.fromJson(Map<String, dynamic> json) {
    return AttachmentPayload(
      message_id: json['message_id']?.toString() ?? '',
      attachment_id: json['attachment_id']?.toString() ?? '',
      attachment_url: json['attachment_url']?.toString() ?? '',
      attachment_type: json['attachment_type']?.toString() ?? '',
      file_size: json['file_size'],
      file_name: json['file_name']?.toString(),
    );
  }
}
