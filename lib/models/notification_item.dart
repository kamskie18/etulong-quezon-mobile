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
}
