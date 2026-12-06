import 'dart:convert';
import '../models/application.dart';
import '../models/evaluation_models.dart';
import '../models/notification_item.dart';
import 'data_repository.dart';
import 'local_storage.dart';
import 'seed_data.dart';

/// Local persistent JSON repository with Municipality of Quezon, Bukidnon data.
/// Saves all changes across restarts on the current device.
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
          // Fall back to clean seed data if stored JSON is invalid.
        }
      }
    }

    final now = DateTime.now();
    _applications
      ..clear()
      ..addAll(SeedData.buildApplications(now));
    _notifications
      ..clear()
      ..addAll(SeedData.buildNotifications(now));
    _susSubmissions
      ..clear()
      ..addAll(SeedData.buildSusSubmissions(now));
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

    final smsText = switch (newStatus) {
      ApplicationStatus.received =>
        'Your application ($referenceNumber) has been received (Step 1 of 5).',
      ApplicationStatus.underReview =>
        'Your application ($referenceNumber) is now Under Review (Step 2 of 5). Office of Barangay Affairs staff are checking your documents.',
      ApplicationStatus.forVerification =>
        'Your application ($referenceNumber) has passed document completeness and is now For Verification (Step 3 of 5) with MSWDO and municipal records.',
      ApplicationStatus.readyForRelease =>
        'Your assistance ($referenceNumber) is now Ready for Release (Step 4 of 5)! Please bring your original Valid ID, Cedula, and Claim Stub to Quezon Municipal Hall.',
      ApplicationStatus.released =>
        'Your assistance ($referenceNumber) has been Released (Step 5 of 5). Thank you.',
    };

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
