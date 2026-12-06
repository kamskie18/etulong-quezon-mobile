class NotificationItem {
  final String id;
  final String title;
  final String message;
  final DateTime timestamp;
  final String referenceNumber;
  final bool isRead;
  final bool isSmsSimulated;

  NotificationItem({
    required this.id,
    required this.title,
    required this.message,
    required this.timestamp,
    required this.referenceNumber,
    this.isRead = false,
    this.isSmsSimulated = true,
  });

  NotificationItem copyWith({
    String? id,
    String? title,
    String? message,
    DateTime? timestamp,
    String? referenceNumber,
    bool? isRead,
    bool? isSmsSimulated,
  }) {
    return NotificationItem(
      id: id ?? this.id,
      title: title ?? this.title,
      message: message ?? this.message,
      timestamp: timestamp ?? this.timestamp,
      referenceNumber: referenceNumber ?? this.referenceNumber,
      isRead: isRead ?? this.isRead,
      isSmsSimulated: isSmsSimulated ?? this.isSmsSimulated,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'message': message,
        'timestamp': timestamp.toIso8601String(),
        'referenceNumber': referenceNumber,
        'isRead': isRead,
        'isSmsSimulated': isSmsSimulated,
      };

  factory NotificationItem.fromJson(Map<String, dynamic> json) =>
      NotificationItem(
        id: json['id'] as String,
        title: json['title'] as String,
        message: json['message'] as String,
        timestamp: DateTime.parse(json['timestamp'] as String),
        referenceNumber: json['referenceNumber'] as String,
        isRead: json['isRead'] as bool? ?? false,
        isSmsSimulated: json['isSmsSimulated'] as bool? ?? true,
      );
}
