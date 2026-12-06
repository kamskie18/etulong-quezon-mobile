import '../models/application.dart';
import '../models/evaluation_models.dart';
import '../models/notification_item.dart';

class UserAccount {
  final String id;
  final String fullName;
  final String mobileNumber;
  final String barangay;
  final UserRole role;

  const UserAccount({
    required this.id,
    required this.fullName,
    required this.mobileNumber,
    required this.barangay,
    required this.role,
  });
}

enum UserRole {
  constituent,
  staff,
  admin,
}

/// Abstract backend interface for eTulong-Quezon.
/// LocalDataRepository implements this now; FirebaseDataRepository will plug in here.
abstract class DataRepository {
  Future<UserAccount?> signIn({
    required String mobileNumber,
    required String password,
  });

  Future<List<AssistanceApplication>> getApplications();

  Future<AssistanceApplication> submitApplication({
    required String applicantName,
    required String mobileNumber,
    required String barangay,
    required AssistanceType assistanceType,
  });

  Future<void> updateDocumentVerification({
    required String referenceNumber,
    required String documentId,
    required bool isVerified,
    String? remarks,
  });

  Future<void> updateApplicationStatus({
    required String referenceNumber,
    required ApplicationStatus newStatus,
    required String staffName,
    required String office,
    required String note,
  });

  Future<List<NotificationItem>> getNotifications();
  Future<void> markNotificationRead(String notificationId);
  Future<void> broadcastAnnouncement(String title, String message);

  Future<List<SusSubmission>> getSusSubmissions();
  Future<void> submitSusEvaluation(SusSubmission submission);
}
