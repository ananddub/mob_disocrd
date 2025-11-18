class AttachmentPayload {
  final String messageId;
  final String attachmentId;
  final String attachmentUrl;
  final String attachmentType;
  final int? fileSize;
  final String? fileName;

  AttachmentPayload({
    required this.messageId,
    required this.attachmentId,
    required this.attachmentUrl,
    required this.attachmentType,
    this.fileSize,
    this.fileName,
  });

  Map<String, dynamic> toJson() {
    return {
      'message_id': messageId,
      'attachment_id': attachmentId,
      'attachment_url': attachmentUrl,
      'attachment_type': attachmentType,
      if (fileSize != null) 'file_size': fileSize,
      if (fileName != null) 'file_name': fileName,
    };
  }

  factory AttachmentPayload.fromJson(Map<String, dynamic> json) {
    return AttachmentPayload(
      messageId: json['message_id']?.toString() ?? '',
      attachmentId: json['attachment_id']?.toString() ?? '',
      attachmentUrl: json['attachment_url']?.toString() ?? '',
      attachmentType: json['attachment_type']?.toString() ?? '',
      fileSize: json['file_size'],
      fileName: json['file_name']?.toString(),
    );
  }
}
