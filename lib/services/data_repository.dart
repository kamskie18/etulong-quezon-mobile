import 'dart:convert';
import '../models/application.dart';
import '../models/evaluation_models.dart';
import '../models/notification_item.dart';
import 'local_storage.dart';

enum UserRole {
  constituent,
  staff,
  admin,
}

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

/// Abstract repository layer so eTulong-Quezon can switch from LocalDataRepository
/// to SupabaseDataRepository cleanly without rewriting UI screens.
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

/// Local persistent JSON repository with Municipality of Quezon, Bukidnon data.
/// Saves all changes across restarts on the current device.
/// TODO: Implement SupabaseDataRepository extending DataRepository for multi-device sync.
class LocalDataRepository implements DataRepository {
  static const _storageKey = 'etulong_quezon_state_v2';

  final bool enablePersistence;
  final LocalStorage _storage;

  final List<AssistanceApplication> _applications = [];
  final List<NotificationItem> _notifications = [];
  final List<SusSubmission> _susSubmissions = [];
  bool _initialized = false;

  static const Map<String, ({String password, UserAccount account})> _demoUsers = {
    '09171234567': (
      password: 'password123',
      account: UserAccount(
        id: 'usr_resident_01',
        fullName: 'Juan Dela Cruz',
        mobileNumber: '09171234567',
        barangay: 'Poblacion (Kiokong)',
        role: UserRole.constituent,
      ),
    ),
    '09198882026': (
      password: 'password123',
      account: UserAccount(
        id: 'usr_staff_01',
        fullName: 'Francis Roy Veranda',
        mobileNumber: '09198882026',
        barangay: 'Poblacion (Kiokong)',
        role: UserRole.staff,
      ),
    ),
    '09229995555': (
      password: 'password123',
      account: UserAccount(
        id: 'usr_admin_01',
        fullName: 'Kamil Cairbre Cloma',
        mobileNumber: '09229995555',
        barangay: 'Poblacion (Kiokong)',
        role: UserRole.admin,
      ),
    ),
  };

  LocalDataRepository({
    this.enablePersistence = true,
    LocalStorage? storage,
  }) : _storage = storage ?? createLocalStorage();

  Future<void> _ensureInitialized() async {
    if (_initialized) return;
    _initialized = true;

    if (enablePersistence) {
      final raw = await _storage.read(_storageKey);
      if (raw != null && raw.isNotEmpty) {
        try {
          final decoded = jsonDecode(raw) as Map<String, dynamic>;
          final appsJson = decoded['applications'] as List<dynamic>? ?? [];
          final notifsJson = decoded['notifications'] as List<dynamic>? ?? [];
          final susJson = decoded['susSubmissions'] as List<dynamic>? ?? [];

          _applications
            ..clear()
            ..addAll(appsJson.map((e) =>
                AssistanceApplication.fromJson(e as Map<String, dynamic>)));
          _notifications
            ..clear()
            ..addAll(notifsJson.map(
                (e) => NotificationItem.fromJson(e as Map<String, dynamic>)));
          _susSubmissions
            ..clear()
            ..addAll(susJson
                .map((e) => SusSubmission.fromJson(e as Map<String, dynamic>)));
          return;
        } catch (_) {
          // Fall back to clean seed data if stored JSON is corrupted
        }
      }
    }

    _seedInitialData();
    await _persist();
  }

  Future<void> _persist() async {
    if (!enablePersistence) return;
    final payload = jsonEncode({
      'applications': _applications.map((a) => a.toJson()).toList(),
      'notifications': _notifications.map((n) => n.toJson()).toList(),
      'susSubmissions': _susSubmissions.map((s) => s.toJson()).toList(),
    });
    await _storage.write(_storageKey, payload);
  }

  void _seedInitialData() {
    _applications.clear();
    _notifications.clear();
    _susSubmissions.clear();

    final now = DateTime.now();

    _applications.addAll([
      AssistanceApplication(
        referenceNumber: 'TQ-2026-0812',
        applicantName: 'Juan Dela Cruz',
        mobileNumber: '09171234567',
        barangay: 'Poblacion (Kiokong)',
        assistanceType: AssistanceType.cashAssistance,
        status: ApplicationStatus.underReview,
        requestedAmount: AssistanceType.cashAssistance.fixedAmount,
        dateSubmitted: now.subtract(const Duration(days: 4)),
        documents: [
          DocumentItem(
            id: 'doc_1',
            name: 'Certificate of Indigency (Barangay)',
            isRequired: true,
            isVerifiedByStaff: true,
          ),
          DocumentItem(
            id: 'doc_2',
            name: 'Barangay Referral Letter',
            isRequired: true,
            isVerifiedByStaff: false,
          ),
          DocumentItem(
            id: 'doc_3',
            name: 'Community Tax Certificate (Cedula)',
            isRequired: true,
            isVerifiedByStaff: true,
          ),
          DocumentItem(
            id: 'doc_4',
            name: 'Valid Government-issued ID',
            isRequired: true,
            isVerifiedByStaff: true,
          ),
          DocumentItem(
            id: 'doc_5',
            name: 'Proof of Income (if applicable)',
            isRequired: true,
            isVerifiedByStaff: true,
          ),
        ],
        checkpointLogs: [
          CheckpointLog(
            statusName: 'Received',
            recordedBy: 'Barangay Affairs Receiving Counter',
            office: 'Office of Barangay Affairs',
            timestamp: now.subtract(const Duration(days: 4)),
            note: 'Physical documents received in 3 copies at municipal intake.',
          ),
          CheckpointLog(
            statusName: 'Under Review',
            recordedBy: 'Francis Roy Veranda',
            office: 'Office of Barangay Affairs',
            timestamp: now.subtract(const Duration(days: 2)),
            note: 'Document completeness check in progress.',
          ),
        ],
        staffNotes: 'Awaiting Barangay Referral Letter verification.',
      ),
      AssistanceApplication(
        referenceNumber: 'TQ-2026-0788',
        applicantName: 'Juan Dela Cruz',
        mobileNumber: '09171234567',
        barangay: 'Poblacion (Kiokong)',
        assistanceType: AssistanceType.medicalAssistance,
        status: ApplicationStatus.readyForRelease,
        requestedAmount: AssistanceType.medicalAssistance.fixedAmount,
        dateSubmitted: now.subtract(const Duration(days: 9)),
        documents: [
          DocumentItem(
            id: 'doc_j1',
            name: 'Certificate of Indigency (Barangay)',
            isRequired: true,
            isVerifiedByStaff: true,
          ),
          DocumentItem(
            id: 'doc_j2',
            name: 'Doctor\'s Prescription / Reseta',
            isRequired: true,
            isVerifiedByStaff: true,
          ),
          DocumentItem(
            id: 'doc_j3',
            name: 'Hospital Billing or Medical Certificate',
            isRequired: true,
            isVerifiedByStaff: true,
          ),
          DocumentItem(
            id: 'doc_j4',
            name: 'Community Tax Certificate (Cedula)',
            isRequired: true,
            isVerifiedByStaff: true,
          ),
          DocumentItem(
            id: 'doc_j5',
            name: 'Valid Government-issued ID',
            isRequired: true,
            isVerifiedByStaff: true,
          ),
        ],
        checkpointLogs: [
          CheckpointLog(
            statusName: 'Received',
            recordedBy: 'Barangay Affairs Receiving Counter',
            office: 'Office of Barangay Affairs',
            timestamp: now.subtract(const Duration(days: 9)),
            note: 'Intake recorded.',
          ),
          CheckpointLog(
            statusName: 'Under Review',
            recordedBy: 'Francis Roy Veranda',
            office: 'Office of Barangay Affairs',
            timestamp: now.subtract(const Duration(days: 7)),
            note: 'All 5 medical requirements verified complete.',
          ),
          CheckpointLog(
            statusName: 'For Verification',
            recordedBy: 'MSWDO Case Worker',
            office: 'MSWDO',
            timestamp: now.subtract(const Duration(days: 4)),
            note: 'Interview and case study assessment completed.',
          ),
          CheckpointLog(
            statusName: 'Ready for Release',
            recordedBy: 'Disbursement Coordinator',
            office: 'Office of Barangay Affairs',
            timestamp: now.subtract(const Duration(hours: 12)),
            note: 'Grant check ready for claiming at Quezon Municipal Hall.',
          ),
        ],
      ),
      AssistanceApplication(
        referenceNumber: 'TQ-2026-0815',
        applicantName: 'Maria Santos',
        mobileNumber: '09285551122',
        barangay: 'Libertad',
        assistanceType: AssistanceType.medicalAssistance,
        status: ApplicationStatus.forVerification,
        requestedAmount: AssistanceType.medicalAssistance.fixedAmount,
        dateSubmitted: now.subtract(const Duration(days: 6)),
        documents: [
          DocumentItem(
            id: 'doc_m1',
            name: 'Certificate of Indigency (Barangay)',
            isRequired: true,
            isVerifiedByStaff: true,
          ),
          DocumentItem(
            id: 'doc_m2',
            name: 'Doctor\'s Prescription / Reseta',
            isRequired: true,
            isVerifiedByStaff: true,
          ),
          DocumentItem(
            id: 'doc_m3',
            name: 'Hospital Billing or Medical Certificate',
            isRequired: true,
            isVerifiedByStaff: true,
          ),
          DocumentItem(
            id: 'doc_m4',
            name: 'Community Tax Certificate (Cedula)',
            isRequired: true,
            isVerifiedByStaff: true,
          ),
          DocumentItem(
            id: 'doc_m5',
            name: 'Valid Government-issued ID',
            isRequired: true,
            isVerifiedByStaff: true,
          ),
        ],
        checkpointLogs: [
          CheckpointLog(
            statusName: 'Received',
            recordedBy: 'Nicolle Jan Bustamante',
            office: 'Office of Barangay Affairs',
            timestamp: now.subtract(const Duration(days: 6)),
            note: 'Intake recorded.',
          ),
          CheckpointLog(
            statusName: 'Under Review',
            recordedBy: 'Nicolle Jan Bustamante',
            office: 'Office of Barangay Affairs',
            timestamp: now.subtract(const Duration(days: 4)),
            note: 'Hospital billing checked; verified all 5 requirements.',
          ),
          CheckpointLog(
            statusName: 'For Verification',
            recordedBy: 'MSWDO Case Worker',
            office: 'Municipal Social Welfare & Development Office',
            timestamp: now.subtract(const Duration(days: 1)),
            note: 'Case study evaluation for medical assistance.',
          ),
        ],
      ),
      AssistanceApplication(
        referenceNumber: 'TQ-2026-0799',
        applicantName: 'Pedro Penduko',
        mobileNumber: '09357773344',
        barangay: 'Butong',
        assistanceType: AssistanceType.educationalAssistance,
        status: ApplicationStatus.readyForRelease,
        requestedAmount: AssistanceType.educationalAssistance.fixedAmount,
        dateSubmitted: now.subtract(const Duration(days: 10)),
        documents: [
          DocumentItem(
            id: 'doc_e1',
            name: 'Certificate of Indigency (Barangay)',
            isRequired: true,
            isVerifiedByStaff: true,
          ),
          DocumentItem(
            id: 'doc_e2',
            name: 'Certificate of Registration / Enrollment Form',
            isRequired: true,
            isVerifiedByStaff: true,
          ),
          DocumentItem(
            id: 'doc_e3',
            name: 'Valid Student or Guardian ID',
            isRequired: true,
            isVerifiedByStaff: true,
          ),
          DocumentItem(
            id: 'doc_e4',
            name: 'Community Tax Certificate (Cedula)',
            isRequired: true,
            isVerifiedByStaff: true,
          ),
        ],
        checkpointLogs: [
          CheckpointLog(
            statusName: 'Received',
            recordedBy: 'Staff Front Desk',
            office: 'Office of Barangay Affairs',
            timestamp: now.subtract(const Duration(days: 10)),
            note: 'Application documents received.',
          ),
          CheckpointLog(
            statusName: 'Under Review',
            recordedBy: 'Francis Roy Veranda',
            office: 'Office of Barangay Affairs',
            timestamp: now.subtract(const Duration(days: 7)),
            note: 'Requirements verified complete.',
          ),
          CheckpointLog(
            statusName: 'For Verification',
            recordedBy: 'MSWDO Case Worker',
            office: 'MSWDO',
            timestamp: now.subtract(const Duration(days: 4)),
            note: 'Endorsed for release.',
          ),
          CheckpointLog(
            statusName: 'Ready for Release',
            recordedBy: 'Disbursement Coordinator',
            office: 'Office of Barangay Affairs',
            timestamp: now.subtract(const Duration(hours: 18)),
            note: 'Grant check prepared. Ready for municipal releasing.',
          ),
        ],
      ),
      AssistanceApplication(
        referenceNumber: 'TQ-2026-0750',
        applicantName: 'Elena Ramos',
        mobileNumber: '09458884411',
        barangay: 'Salawagan',
        assistanceType: AssistanceType.burialAssistance,
        status: ApplicationStatus.released,
        requestedAmount: AssistanceType.burialAssistance.fixedAmount,
        dateSubmitted: now.subtract(const Duration(days: 18)),
        documents: [
          DocumentItem(
            id: 'doc_b1',
            name: 'Certificate of Indigency (Barangay)',
            isRequired: true,
            isVerifiedByStaff: true,
          ),
          DocumentItem(
            id: 'doc_b2',
            name: 'Death Certificate with Registry Number',
            isRequired: true,
            isVerifiedByStaff: true,
          ),
          DocumentItem(
            id: 'doc_b3',
            name: 'Funeral Contract / Agreement',
            isRequired: true,
            isVerifiedByStaff: true,
          ),
          DocumentItem(
            id: 'doc_b4',
            name: 'Community Tax Certificate (Cedula)',
            isRequired: true,
            isVerifiedByStaff: true,
          ),
          DocumentItem(
            id: 'doc_b5',
            name: 'Valid Government-issued ID',
            isRequired: true,
            isVerifiedByStaff: true,
          ),
        ],
        checkpointLogs: [
          CheckpointLog(
            statusName: 'Released',
            recordedBy: 'Municipal Releasing Officer',
            office: 'Municipal Treasurer / Barangay Affairs',
            timestamp: now.subtract(const Duration(days: 2)),
            note: 'Cash aid released to beneficiary with signed disbursement voucher.',
          ),
        ],
      ),
    ]);

    _notifications.addAll([
      NotificationItem(
        id: 'notif_1',
        title: 'Ready for Release (TQ-2026-0788)',
        message:
            'Your Medical Assistance application (Ref: TQ-2026-0788, Fixed Grant: ₱5,000) is now Ready for Release at Quezon Municipal Hall. Please bring your original Valid Government ID, Cedula, and digital claim stub when claiming.',
        timestamp: now.subtract(const Duration(hours: 12)),
        referenceNumber: 'TQ-2026-0788',
        isRead: false,
      ),
      NotificationItem(
        id: 'notif_2',
        title: 'Under Review (TQ-2026-0812)',
        message:
            'Your Cash Assistance application (Ref: TQ-2026-0812) is currently at Step 2 of 5 (Under Review). Office of Barangay Affairs staff are checking your paper requirements.',
        timestamp: now.subtract(const Duration(days: 2)),
        referenceNumber: 'TQ-2026-0812',
        isRead: true,
      ),
      NotificationItem(
        id: 'notif_3',
        title: 'Application Received (TQ-2026-0812)',
        message:
            'Your application (Ref: TQ-2026-0812) was officially received by the Office of Barangay Affairs counter. You will receive updates here as each step completes.',
        timestamp: now.subtract(const Duration(days: 4)),
        referenceNumber: 'TQ-2026-0812',
        isRead: true,
      ),
    ]);

    _susSubmissions.addAll([
      SusSubmission(
        participantCode: 'APP-001',
        role: 'Applicant',
        timestamp: now.subtract(const Duration(days: 3)),
        responses: {1: 5, 2: 2, 3: 5, 4: 1, 5: 4, 6: 2, 7: 5, 8: 1, 9: 5, 10: 2},
      ),
      SusSubmission(
        participantCode: 'APP-002',
        role: 'Applicant',
        timestamp: now.subtract(const Duration(days: 2)),
        responses: {1: 4, 2: 2, 3: 4, 4: 2, 5: 4, 6: 1, 7: 4, 8: 2, 9: 4, 10: 2},
      ),
      SusSubmission(
        participantCode: 'STF-001',
        role: 'Staff',
        timestamp: now.subtract(const Duration(days: 1)),
        responses: {1: 5, 2: 1, 3: 5, 4: 1, 5: 5, 6: 1, 7: 5, 8: 1, 9: 5, 10: 1},
      ),
    ]);
  }

  @override
  Future<UserAccount?> signIn({
    required String mobileNumber,
    required String password,
  }) async {
    await _ensureInitialized();
    final normalized = mobileNumber.replaceAll(RegExp(r'[^0-9]'), '');
    final entry = _demoUsers[normalized];
    if (entry != null && entry.password == password) {
      return entry.account;
    }
    return null;
  }

  @override
  Future<List<AssistanceApplication>> getApplications() async {
    await _ensureInitialized();
    return List.unmodifiable(_applications);
  }

  @override
  Future<AssistanceApplication> submitApplication({
    required String applicantName,
    required String mobileNumber,
    required String barangay,
    required AssistanceType assistanceType,
  }) async {
    await _ensureInitialized();
    final nextNumber = 820 + _applications.length;
    final ref = 'TQ-2026-0$nextNumber';
    final fixedAmount = assistanceType.fixedAmount;

    final reqDocs = assistanceType
        .requiredDocuments('en')
        .map(
          (name) => DocumentItem(
            id: 'doc_${DateTime.now().millisecondsSinceEpoch}_${name.hashCode}',
            name: name,
            isRequired: true,
            isUploaded: false,
            isVerifiedByStaff: false,
          ),
        )
        .toList();

    final newApp = AssistanceApplication(
      referenceNumber: ref,
      applicantName: applicantName,
      mobileNumber: mobileNumber,
      barangay: barangay,
      assistanceType: assistanceType,
      status: ApplicationStatus.received,
      requestedAmount: fixedAmount,
      dateSubmitted: DateTime.now(),
      documents: reqDocs,
      checkpointLogs: [
        CheckpointLog(
          statusName: 'Received',
          recordedBy: 'eTulong Mobile Portal',
          office: 'Office of Barangay Affairs',
          timestamp: DateTime.now(),
          note:
              'Application registered (Fixed Grant: ₱${fixedAmount.toStringAsFixed(0)}). Submit 3 physical copies at intake.',
        ),
      ],
    );

    _applications.insert(0, newApp);

    _notifications.insert(
      0,
      NotificationItem(
        id: 'notif_${DateTime.now().millisecondsSinceEpoch}',
        title: 'Application Received ($ref)',
        message:
            'Your ${assistanceType.title('en')} application ($ref) for the fixed grant of ₱${fixedAmount.toStringAsFixed(0)} has been received (Step 1 of 5). Please bring 3 physical copies of your requirements to the Office of Barangay Affairs for staff verification.',
        timestamp: DateTime.now(),
        referenceNumber: ref,
      ),
    );

    await _persist();
    return newApp;
  }

  @override
  Future<void> updateDocumentVerification({
    required String referenceNumber,
    required String documentId,
    required bool isVerified,
    String? remarks,
  }) async {
    await _ensureInitialized();
    final app = _applications.firstWhere(
      (a) => a.referenceNumber == referenceNumber,
    );
    final doc = app.documents.firstWhere((d) => d.id == documentId);
    doc.isVerifiedByStaff = isVerified;
    if (remarks != null) {
      doc.remarks = remarks;
    }
    await _persist();
  }

  @override
  Future<void> updateApplicationStatus({
    required String referenceNumber,
    required ApplicationStatus newStatus,
    required String staffName,
    required String office,
    required String note,
  }) async {
    await _ensureInitialized();
    final app = _applications.firstWhere(
      (a) => a.referenceNumber == referenceNumber,
    );

    if (app.status.nextStage != newStatus) {
      throw StateError(
        'Sequential progression required: cannot jump from ${app.status.label('en')} to ${newStatus.label('en')}.',
      );
    }

    app.status = newStatus;
    app.checkpointLogs.add(
      CheckpointLog(
        statusName: newStatus.label('en'),
        recordedBy: staffName,
        office: office,
        timestamp: DateTime.now(),
        note: note,
      ),
    );

    String smsText;
    switch (newStatus) {
      case ApplicationStatus.received:
        smsText =
            'Your application ($referenceNumber) has been received (Step 1 of 5).';
        break;
      case ApplicationStatus.underReview:
        smsText =
            'Your application ($referenceNumber) is now Under Review (Step 2 of 5). Office of Barangay Affairs staff are checking your documents.';
        break;
      case ApplicationStatus.forVerification:
        smsText =
            'Your application ($referenceNumber) has passed document completeness and is now For Verification (Step 3 of 5) with MSWDO and municipal records.';
        break;
      case ApplicationStatus.readyForRelease:
        smsText =
            'Your assistance ($referenceNumber) is now Ready for Release (Step 4 of 5)! Please bring your original Valid ID, Cedula, and Claim Stub to Quezon Municipal Hall.';
        break;
      case ApplicationStatus.released:
        smsText =
            'Your assistance ($referenceNumber) has been Released (Step 5 of 5). Thank you.';
        break;
    }

    _notifications.insert(
      0,
      NotificationItem(
        id: 'notif_${DateTime.now().millisecondsSinceEpoch}',
        title: '${newStatus.label('en')} ($referenceNumber)',
        message: smsText,
        timestamp: DateTime.now(),
        referenceNumber: referenceNumber,
      ),
    );

    await _persist();
  }

  @override
  Future<List<NotificationItem>> getNotifications() async {
    await _ensureInitialized();
    return List.unmodifiable(_notifications);
  }

  @override
  Future<void> markNotificationRead(String notificationId) async {
    await _ensureInitialized();
    final idx = _notifications.indexWhere((n) => n.id == notificationId);
    if (idx != -1) {
      _notifications[idx] = _notifications[idx].copyWith(isRead: true);
      await _persist();
    }
  }

  @override
  Future<void> broadcastAnnouncement(String title, String message) async {
    await _ensureInitialized();
    _notifications.insert(
      0,
      NotificationItem(
        id: 'broadcast_${DateTime.now().millisecondsSinceEpoch}',
        title: title,
        message: message,
        timestamp: DateTime.now(),
        referenceNumber: 'QUEZON-NOTICE',
      ),
    );
    await _persist();
  }

  @override
  Future<List<SusSubmission>> getSusSubmissions() async {
    await _ensureInitialized();
    return List.unmodifiable(_susSubmissions);
  }

  @override
  Future<void> submitSusEvaluation(SusSubmission submission) async {
    await _ensureInitialized();
    _susSubmissions.insert(0, submission);
    await _persist();
  }
}
