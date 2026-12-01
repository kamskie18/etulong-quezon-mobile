import 'package:flutter/material.dart';
import '../models/application.dart';
import '../models/evaluation_models.dart';
import '../models/notification_item.dart';
import '../services/data_repository.dart';

export '../services/data_repository.dart' show UserRole, UserAccount;

class AppState extends ChangeNotifier {
  final DataRepository _repository;

  UserAccount? _currentUser;
  List<AssistanceApplication> _applications = [];
  List<NotificationItem> _notifications = [];
  List<SusSubmission> _susSubmissions = [];
  bool _isLoading = false;

  AppState({DataRepository? repository})
      : _repository = repository ?? LocalDataRepository() {
    _loadInitialData();
  }

  bool get isAuthenticated => _currentUser != null;
  bool get isLoading => _isLoading;
  UserAccount? get currentUser => _currentUser;
  UserRole get currentRole => _currentUser?.role ?? UserRole.constituent;
  String get currentUserName => _currentUser?.fullName ?? 'Guest';
  String get currentUserMobile => _currentUser?.mobileNumber ?? '';
  String get currentUserBarangay =>
      _currentUser?.barangay ?? 'Poblacion (Kiokong)';

  List<AssistanceApplication> get applications => _applications;
  List<NotificationItem> get notifications => _notifications;
  List<SusSubmission> get susSubmissions => _susSubmissions;

  /// RBAC: Constituents only view their own application records.
  List<AssistanceApplication> get visibleApplications {
    if (currentRole == UserRole.constituent && _currentUser != null) {
      final userMobile =
          _currentUser!.mobileNumber.replaceAll(RegExp(r'[^0-9]'), '');
      return _applications.where((app) {
        final appMobile = app.mobileNumber.replaceAll(RegExp(r'[^0-9]'), '');
        return appMobile == userMobile ||
            app.applicantName.toLowerCase() ==
                _currentUser!.fullName.toLowerCase();
      }).toList();
    }
    return _applications;
  }

  double get averageSusScore {
    if (_susSubmissions.isEmpty) return 0.0;
    final total =
        _susSubmissions.fold<double>(0.0, (sum, item) => sum + item.score);
    return total / _susSubmissions.length;
  }

  String get averageSusRating {
    final avg = averageSusScore;
    if (avg >= 85.0) return 'Grade A (Excellent)';
    if (avg >= 70.0) return 'Grade B (Good)';
    if (avg >= 50.0) return 'Grade C (Marginal)';
    return 'Grade F (Poor)';
  }

  Future<void> _loadInitialData() async {
    _isLoading = true;
    _applications = await _repository.getApplications();
    _notifications = await _repository.getNotifications();
    _susSubmissions = await _repository.getSusSubmissions();
    _isLoading = false;
    notifyListeners();
  }

  Future<UserAccount?> login(String mobileNumber, String password) async {
    final account = await _repository.signIn(
      mobileNumber: mobileNumber,
      password: password,
    );
    if (account != null) {
      _currentUser = account;
      _applications = await _repository.getApplications();
      _notifications = await _repository.getNotifications();
      notifyListeners();
    }
    return account;
  }

  void logout() {
    _currentUser = null;
    notifyListeners();
  }

  AssistanceApplication? findByReference(String ref) {
    try {
      final clean = ref.trim().toUpperCase();
      final source = visibleApplications;
      return source.firstWhere(
        (app) => app.referenceNumber.toUpperCase() == clean,
      );
    } catch (_) {
      return null;
    }
  }

  Future<AssistanceApplication> submitNewApplication({
    required String applicantName,
    required String mobileNumber,
    required String barangay,
    required AssistanceType assistanceType,
    required double requestedAmount,
  }) async {
    final newApp = await _repository.submitApplication(
      applicantName: applicantName,
      mobileNumber: mobileNumber,
      barangay: barangay,
      assistanceType: assistanceType,
      requestedAmount: requestedAmount,
    );
    _applications = await _repository.getApplications();
    _notifications = await _repository.getNotifications();
    notifyListeners();
    return newApp;
  }

  Future<void> toggleDocumentVerification(
    String refNumber,
    String docId,
    bool verified, {
    String? remarks,
  }) async {
    await _repository.updateDocumentVerification(
      referenceNumber: refNumber,
      documentId: docId,
      isVerified: verified,
      remarks: remarks,
    );
    _applications = await _repository.getApplications();
    notifyListeners();
  }

  Future<void> updateApplicationStatus({
    required String refNumber,
    required ApplicationStatus newStatus,
    required String staffName,
    required String office,
    required String note,
  }) async {
    await _repository.updateApplicationStatus(
      referenceNumber: refNumber,
      newStatus: newStatus,
      staffName: staffName,
      office: office,
      note: note,
    );
    _applications = await _repository.getApplications();
    _notifications = await _repository.getNotifications();
    notifyListeners();
  }

  Future<void> markNotificationRead(String notifId) async {
    await _repository.markNotificationRead(notifId);
    _notifications = await _repository.getNotifications();
    notifyListeners();
  }

  Future<void> broadcastAnnouncement(String title, String message) async {
    await _repository.broadcastAnnouncement(title, message);
    _notifications = await _repository.getNotifications();
    notifyListeners();
  }

  Future<void> addSusSubmission(SusSubmission sub) async {
    await _repository.submitSusEvaluation(sub);
    _susSubmissions = await _repository.getSusSubmissions();
    notifyListeners();
  }
}
