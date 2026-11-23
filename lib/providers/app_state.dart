import 'package:flutter/material.dart';
import '../models/application.dart';
import '../models/notification_item.dart';
import '../models/evaluation_models.dart';

enum UserRole {
  constituent,
  staff,
  admin,
}

class AppState extends ChangeNotifier {
  UserRole _currentRole = UserRole.constituent;
  String _currentUserName = 'Juan Dela Cruz';
  String _currentUserMobile = '0917-123-4567';
  final String _currentUserBarangay = 'Poblacion';

  UserRole get currentRole => _currentRole;
  String get currentUserName => _currentUserName;
  String get currentUserMobile => _currentUserMobile;
  String get currentUserBarangay => _currentUserBarangay;

  List<AssistanceApplication> _applications = [];
  List<NotificationItem> _notifications = [];
  List<SusSubmission> _susSubmissions = [];

  List<AssistanceApplication> get applications => _applications;
  List<NotificationItem> get notifications => _notifications;
  List<SusSubmission> get susSubmissions => _susSubmissions;

  double get averageSusScore {
    if (_susSubmissions.isEmpty) return 0.0;
    final total =
        _susSubmissions.fold<double>(0.0, (sum, item) => sum + item.score);
    return total / _susSubmissions.length;
  }

  String get averageSusRating {
    final avg = averageSusScore;
    if (avg >= 85.0) return 'Grade A (Excellent)';
    if (avg >= 70.0) return 'Grade B (Good / Acceptable)';
    if (avg >= 50.0) return 'Grade C (Marginal)';
    return 'Grade F (Poor)';
  }

  void addSusSubmission(SusSubmission sub) {
    _susSubmissions.insert(0, sub);
    notifyListeners();
  }

  AppState() {
    _seedInitialData();
  }

  void switchRole(UserRole newRole, {String? customName}) {
    _currentRole = newRole;
    switch (newRole) {
      case UserRole.constituent:
        _currentUserName = customName ?? 'Juan Dela Cruz';
        _currentUserMobile = '0917-123-4567';
        break;
      case UserRole.staff:
        _currentUserName = customName ?? 'Francis Roy Veranda (Staff)';
        _currentUserMobile = '0919-888-2026';
        break;
      case UserRole.admin:
        _currentUserName = customName ?? 'Kamil Cairbre Cloma (Admin)';
        _currentUserMobile = '0922-999-5555';
        break;
    }
    notifyListeners();
  }

  void _seedInitialData() {
    // 1. Initial Mock Applications (reflecting real Quezon, Bukidnon context)
    final app1 = AssistanceApplication(
      referenceNumber: 'TQ-2026-0812',
      applicantName: 'Juan Dela Cruz',
      mobileNumber: '0917-123-4567',
      barangay: 'Poblacion',
      assistanceType: AssistanceType.cashAssistance,
      status: ApplicationStatus.underReview,
      requestedAmount: 3000.0,
      dateSubmitted: DateTime.now().subtract(const Duration(days: 4)),
      documents: [
        DocumentItem(
          id: 'doc_1',
          name: 'Certificate of Indigency (Barangay)',
          isRequired: true,
          isUploaded: true,
          isVerifiedByStaff: true,
        ),
        DocumentItem(
          id: 'doc_2',
          name: 'Barangay Referral Letter',
          isRequired: true,
          isUploaded: true,
          isVerifiedByStaff: false,
        ),
        DocumentItem(
          id: 'doc_3',
          name: 'Community Tax Certificate (Cedula)',
          isRequired: true,
          isUploaded: true,
          isVerifiedByStaff: true,
        ),
        DocumentItem(
          id: 'doc_4',
          name: 'Valid Government-issued ID',
          isRequired: true,
          isUploaded: true,
          isVerifiedByStaff: true,
        ),
      ],
      checkpointLogs: [
        CheckpointLog(
          statusName: 'Received',
          recordedBy: 'Barangay Affairs Receiving Counter',
          office: 'Office of Barangay Affairs',
          timestamp: DateTime.now().subtract(const Duration(days: 4)),
          note: 'Physical documents received in 3 copies at municipal intake.',
        ),
        CheckpointLog(
          statusName: 'Under Review',
          recordedBy: 'Francis Roy Veranda (Staff)',
          office: 'Office of Barangay Affairs',
          timestamp: DateTime.now().subtract(const Duration(days: 2)),
          note: 'Document completeness check in progress.',
        ),
      ],
      staffNotes: 'Documents complete in initial check. Awaiting barangay referral confirmation.',
    );

    final app2 = AssistanceApplication(
      referenceNumber: 'TQ-2026-0815',
      applicantName: 'Maria Santos',
      mobileNumber: '0928-555-1122',
      barangay: 'Libertad',
      assistanceType: AssistanceType.medicalAssistance,
      status: ApplicationStatus.forVerification,
      requestedAmount: 5000.0,
      dateSubmitted: DateTime.now().subtract(const Duration(days: 6)),
      documents: [
        DocumentItem(
          id: 'doc_m1',
          name: 'Certificate of Indigency (Barangay)',
          isRequired: true,
          isUploaded: true,
          isVerifiedByStaff: true,
        ),
        DocumentItem(
          id: 'doc_m2',
          name: 'Doctor\'s Prescription / Reseta',
          isRequired: true,
          isUploaded: true,
          isVerifiedByStaff: true,
        ),
        DocumentItem(
          id: 'doc_m3',
          name: 'Hospital Billing / Medical Certificate',
          isRequired: true,
          isUploaded: true,
          isVerifiedByStaff: true,
        ),
        DocumentItem(
          id: 'doc_m4',
          name: 'Community Tax Certificate (Cedula)',
          isRequired: true,
          isUploaded: true,
          isVerifiedByStaff: true,
        ),
        DocumentItem(
          id: 'doc_m5',
          name: 'Valid Government-issued ID',
          isRequired: true,
          isUploaded: true,
          isVerifiedByStaff: true,
        ),
      ],
      checkpointLogs: [
        CheckpointLog(
          statusName: 'Received',
          recordedBy: 'Nicolle Jan Bustamante (Staff)',
          office: 'Office of Barangay Affairs',
          timestamp: DateTime.now().subtract(const Duration(days: 6)),
          note: 'Intake recorded.',
        ),
        CheckpointLog(
          statusName: 'Under Review',
          recordedBy: 'Nicolle Jan Bustamante (Staff)',
          office: 'Office of Barangay Affairs',
          timestamp: DateTime.now().subtract(const Duration(days: 4)),
          note: 'Hospital billing checked; verified all 5 requirements.',
        ),
        CheckpointLog(
          statusName: 'For Verification',
          recordedBy: 'MSWDO Case Worker',
          office: 'Municipal Social Welfare & Development Office',
          timestamp: DateTime.now().subtract(const Duration(days: 1)),
          note: 'Case study evaluation for assistance above ₱3,000.',
        ),
      ],
      staffNotes: 'Medical certificate verified from Bukidnon Provincial Hospital.',
    );

    final app3 = AssistanceApplication(
      referenceNumber: 'TQ-2026-0799',
      applicantName: 'Pedro Penduko',
      mobileNumber: '0935-777-3344',
      barangay: 'Butong',
      assistanceType: AssistanceType.educationalAssistance,
      status: ApplicationStatus.readyForRelease,
      requestedAmount: 2500.0,
      dateSubmitted: DateTime.now().subtract(const Duration(days: 10)),
      documents: [
        DocumentItem(
          id: 'doc_e1',
          name: 'Certificate of Indigency',
          isRequired: true,
          isUploaded: true,
          isVerifiedByStaff: true,
        ),
        DocumentItem(
          id: 'doc_e2',
          name: 'Certificate of Registration (College)',
          isRequired: true,
          isUploaded: true,
          isVerifiedByStaff: true,
        ),
        DocumentItem(
          id: 'doc_e3',
          name: 'Valid Student / Parent ID',
          isRequired: true,
          isUploaded: true,
          isVerifiedByStaff: true,
        ),
        DocumentItem(
          id: 'doc_e4',
          name: 'Cedula',
          isRequired: true,
          isUploaded: true,
          isVerifiedByStaff: true,
        ),
      ],
      checkpointLogs: [
        CheckpointLog(
          statusName: 'Received',
          recordedBy: 'Staff Front Desk',
          office: 'Office of Barangay Affairs',
          timestamp: DateTime.now().subtract(const Duration(days: 10)),
          note: 'Application documents received.',
        ),
        CheckpointLog(
          statusName: 'Under Review',
          recordedBy: 'Francis Roy Veranda',
          office: 'Office of Barangay Affairs',
          timestamp: DateTime.now().subtract(const Duration(days: 7)),
          note: 'Requirements verified complete.',
        ),
        CheckpointLog(
          statusName: 'For Verification',
          recordedBy: 'Budget Office Staff',
          office: 'Budget Office',
          timestamp: DateTime.now().subtract(const Duration(days: 3)),
          note: 'Budget voucher approved by Municipal Administrator.',
        ),
        CheckpointLog(
          statusName: 'Ready for Release',
          recordedBy: 'Disbursement Coordinator',
          office: 'Office of Barangay Affairs',
          timestamp: DateTime.now().subtract(const Duration(hours: 18)),
          note: 'Grant check prepared. Ready for municipal releasing.',
        ),
      ],
    );

    final app4 = AssistanceApplication(
      referenceNumber: 'TQ-2026-0750',
      applicantName: 'Elena Ramos',
      mobileNumber: '0945-888-4411',
      barangay: 'Salawagan',
      assistanceType: AssistanceType.burialAssistance,
      status: ApplicationStatus.released,
      requestedAmount: 5000.0,
      dateSubmitted: DateTime.now().subtract(const Duration(days: 18)),
      documents: [
        DocumentItem(
          id: 'doc_b1',
          name: 'Certificate of Indigency',
          isRequired: true,
          isUploaded: true,
          isVerifiedByStaff: true,
        ),
        DocumentItem(
          id: 'doc_b2',
          name: 'Death Certificate with Registry Number',
          isRequired: true,
          isUploaded: true,
          isVerifiedByStaff: true,
        ),
        DocumentItem(
          id: 'doc_b3',
          name: 'Funeral Agreement Contract',
          isRequired: true,
          isUploaded: true,
          isVerifiedByStaff: true,
        ),
        DocumentItem(
          id: 'doc_b4',
          name: 'Valid ID & Cedula',
          isRequired: true,
          isUploaded: true,
          isVerifiedByStaff: true,
        ),
      ],
      checkpointLogs: [
        CheckpointLog(
          statusName: 'Released',
          recordedBy: 'Municipal Treasurer Releasing Officer',
          office: 'Municipal Treasurer / Barangay Affairs',
          timestamp: DateTime.now().subtract(const Duration(days: 2)),
          note: 'Cash aid released to beneficiary with signed disbursement voucher.',
        ),
      ],
    );

    _applications = [app1, app2, app3, app4];

    // 2. Initial Mock Notifications (Matching Presentation Proposal Slide 4)
    _notifications = [
      NotificationItem(
        id: 'notif_1',
        title: 'Status Update: Ready for Release',
        message:
            'Maayong balita! Ang imong aplikasyon (Ref: TQ-2026-0799) andam na ipagawas sa Munisipyo sa Quezon, Bukidnon. Palihug dad-a ang imong balidong ID.',
        timestamp: DateTime.now().subtract(const Duration(hours: 18)),
        referenceNumber: 'TQ-2026-0799',
        isRead: false,
      ),
      NotificationItem(
        id: 'notif_2',
        title: 'Documents Under Review',
        message:
            'Ang imong aplikasyon (Ref: TQ-2026-0812) ginasusi na karon sa mga kawani sa Office of Barangay Affairs.',
        timestamp: DateTime.now().subtract(const Duration(days: 2)),
        referenceNumber: 'TQ-2026-0812',
        isRead: true,
      ),
      NotificationItem(
        id: 'notif_3',
        title: 'Application Received',
        message:
            'Nadawat na ang imong aplikasyon (Ref: TQ-2026-0812) sa Office of Barangay Affairs. Salamat sa paghulat.',
        timestamp: DateTime.now().subtract(const Duration(days: 4)),
        referenceNumber: 'TQ-2026-0812',
        isRead: true,
      ),
    ];

    // 3. Initial Mock SUS Survey Responses (Matching Pilot Sample in Chapter 1.2 & 3.10)
    _susSubmissions = [
      SusSubmission(
        participantCode: 'APP-001',
        role: 'Applicant',
        timestamp: DateTime.now().subtract(const Duration(days: 3)),
        responses: {1: 5, 2: 2, 3: 5, 4: 1, 5: 4, 6: 2, 7: 5, 8: 1, 9: 5, 10: 2},
      ),
      SusSubmission(
        participantCode: 'APP-002',
        role: 'Applicant',
        timestamp: DateTime.now().subtract(const Duration(days: 2)),
        responses: {1: 4, 2: 2, 3: 4, 4: 2, 5: 4, 6: 1, 7: 4, 8: 2, 9: 4, 10: 2},
      ),
      SusSubmission(
        participantCode: 'STF-001',
        role: 'Staff',
        timestamp: DateTime.now().subtract(const Duration(days: 1)),
        responses: {1: 5, 2: 1, 3: 5, 4: 1, 5: 5, 6: 1, 7: 5, 8: 1, 9: 5, 10: 1},
      ),
    ];
  }

  // Find application by reference number
  AssistanceApplication? findByReference(String ref) {
    try {
      final clean = ref.trim().toUpperCase();
      return _applications.firstWhere(
        (app) => app.referenceNumber.toUpperCase() == clean,
      );
    } catch (_) {
      return null;
    }
  }

  // Get constituent's applications
  List<AssistanceApplication> get constituentApplications {
    return _applications
        .where((app) => app.applicantName.toLowerCase() == _currentUserName.toLowerCase())
        .toList();
  }

  // Submit new application
  AssistanceApplication submitNewApplication({
    required String applicantName,
    required String mobileNumber,
    required String barangay,
    required AssistanceType assistanceType,
    required double requestedAmount,
  }) {
    final nextNumber = 820 + _applications.length;
    final ref = 'TQ-2026-0$nextNumber';

    final reqDocs = assistanceType
        .requiredDocuments('en')
        .map(
          (name) => DocumentItem(
            id: 'doc_${DateTime.now().millisecondsSinceEpoch}_${name.hashCode}',
            name: name,
            isRequired: true,
            isUploaded: true,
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
      requestedAmount: requestedAmount,
      dateSubmitted: DateTime.now(),
      documents: reqDocs,
      checkpointLogs: [
        CheckpointLog(
          statusName: 'Received',
          recordedBy: 'eTulong Mobile Portal Intake',
          office: 'Office of Barangay Affairs',
          timestamp: DateTime.now(),
          note: 'New application recorded into municipal tracking queue.',
        ),
      ],
    );

    _applications.insert(0, newApp);

    // Auto-generate generic SMS notification
    _notifications.insert(
      0,
      NotificationItem(
        id: 'notif_${DateTime.now().millisecondsSinceEpoch}',
        title: 'Application Received: $ref',
        message:
            'Maayong adlaw! Nadawat na ang imong aplikasyon ($ref). Gisugdan na sa Office of Barangay Affairs ang pagproseso.',
        timestamp: DateTime.now(),
        referenceNumber: ref,
      ),
    );

    notifyListeners();
    return newApp;
  }

  // Staff action: Toggle document verification
  void toggleDocumentVerification(String refNumber, String docId, bool verified) {
    final app = findByReference(refNumber);
    if (app != null) {
      final doc = app.documents.firstWhere((d) => d.id == docId);
      doc.isVerifiedByStaff = verified;
      notifyListeners();
    }
  }

  // Staff action: Update application status
  void updateApplicationStatus({
    required String refNumber,
    required ApplicationStatus newStatus,
    required String staffName,
    required String office,
    required String note,
  }) {
    final app = findByReference(refNumber);
    if (app != null) {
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

      // Trigger simulated generic SMS notification
      String smsText = '';
      switch (newStatus) {
        case ApplicationStatus.received:
          smsText = 'Nadawat na ang imong aplikasyon ($refNumber).';
          break;
        case ApplicationStatus.underReview:
          smsText = 'Ang mga dokumento sa imong aplikasyon ($refNumber) ginasusi na karon.';
          break;
        case ApplicationStatus.forVerification:
          smsText = 'Ang imong aplikasyon ($refNumber) gipamatud-an na sa MSWDO/Admin.';
          break;
        case ApplicationStatus.readyForRelease:
          smsText = 'Andam na ang imong ayuda ($refNumber)! Palihug adto sa munisipyo dala ang imong ID.';
          break;
        case ApplicationStatus.released:
          smsText = 'Ang ayuda ($refNumber) malampusong nahatag na. Daghang salamat!';
          break;
      }

      _notifications.insert(
        0,
        NotificationItem(
          id: 'notif_${DateTime.now().millisecondsSinceEpoch}',
          title: 'Status Update: ${newStatus.label('en')} ($refNumber)',
          message: smsText,
          timestamp: DateTime.now(),
          referenceNumber: refNumber,
        ),
      );

      notifyListeners();
    }
  }

  // Mark notification read
  void markNotificationRead(String notifId) {
    final idx = _notifications.indexWhere((n) => n.id == notifId);
    if (idx != -1) {
      _notifications[idx] = _notifications[idx].copyWith(isRead: true);
      notifyListeners();
    }
  }

  // Admin Broadcast Announcement
  void broadcastAnnouncement(String title, String message) {
    _notifications.insert(
      0,
      NotificationItem(
        id: 'broadcast_${DateTime.now().millisecondsSinceEpoch}',
        title: title,
        message: message,
        timestamp: DateTime.now(),
        referenceNumber: 'QUEZON-ANNOUNCEMENT',
      ),
    );
    notifyListeners();
  }
}
