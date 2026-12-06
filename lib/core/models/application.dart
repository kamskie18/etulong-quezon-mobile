const List<String> quezonBukidnonBarangays = [
  'Poblacion (Kiokong)',
  'Butong',
  'C-Handumanan',
  'Cawayan',
  'Cebole',
  'Delapa',
  'Dumalama',
  'Kiburiao',
  'Kipaypayon',
  'Libertad',
  'Linabo',
  'Lipa',
  'Lumintao',
  'Magsaysay',
  'Mahayag',
  'Manuto',
  'Merangeran',
  'Mibantang',
  'Minongan',
  'Minsalirac',
  'Minsamongan',
  'Paitan',
  'Palacapao',
  'Pinilayan',
  'Puntian',
  'Salawagan',
  'San Isidro',
  'San Jose',
  'San Roque',
  'Santa Cruz',
  'Santa Filomena',
];

enum ApplicationStatus {
  received,
  underReview,
  forVerification,
  readyForRelease,
  released,
}

extension ApplicationStatusExtension on ApplicationStatus {
  String get id {
    switch (this) {
      case ApplicationStatus.received:
        return 'received';
      case ApplicationStatus.underReview:
        return 'underReview';
      case ApplicationStatus.forVerification:
        return 'forVerification';
      case ApplicationStatus.readyForRelease:
        return 'readyForRelease';
      case ApplicationStatus.released:
        return 'released';
    }
  }

  static ApplicationStatus fromId(String? id) {
    return ApplicationStatus.values.firstWhere(
      (e) => e.id == id,
      orElse: () => ApplicationStatus.received,
    );
  }

  int get stepIndex {
    switch (this) {
      case ApplicationStatus.received:
        return 1;
      case ApplicationStatus.underReview:
        return 2;
      case ApplicationStatus.forVerification:
        return 3;
      case ApplicationStatus.readyForRelease:
        return 4;
      case ApplicationStatus.released:
        return 5;
    }
  }

  /// Strict sequential progression: Staff advances one stage at a time.
  ApplicationStatus? get nextStage {
    switch (this) {
      case ApplicationStatus.received:
        return ApplicationStatus.underReview;
      case ApplicationStatus.underReview:
        return ApplicationStatus.forVerification;
      case ApplicationStatus.forVerification:
        return ApplicationStatus.readyForRelease;
      case ApplicationStatus.readyForRelease:
        return ApplicationStatus.released;
      case ApplicationStatus.released:
        return null;
    }
  }

  String label(String langCode) {
    switch (langCode) {
      case 'ceb':
        switch (this) {
          case ApplicationStatus.received:
            return 'Nadawat na';
          case ApplicationStatus.underReview:
            return 'Ginasusi ang Dokumento';
          case ApplicationStatus.forVerification:
            return 'Gipamatud-an sa Opisina';
          case ApplicationStatus.readyForRelease:
            return 'Andam na Ipagawas';
          case ApplicationStatus.released:
            return 'Nahatag na';
        }
      case 'fil':
        switch (this) {
          case ApplicationStatus.received:
            return 'Natanggap na';
          case ApplicationStatus.underReview:
            return 'Sinusuri ang Dokumento';
          case ApplicationStatus.forVerification:
            return 'Pinatutunayan ng Opisina';
          case ApplicationStatus.readyForRelease:
            return 'Handa nang I-release';
          case ApplicationStatus.released:
            return 'Naibigay na';
        }
      case 'en':
      default:
        switch (this) {
          case ApplicationStatus.received:
            return 'Received';
          case ApplicationStatus.underReview:
            return 'Under Review';
          case ApplicationStatus.forVerification:
            return 'For Verification';
          case ApplicationStatus.readyForRelease:
            return 'Ready for Release';
          case ApplicationStatus.released:
            return 'Released';
        }
    }
  }

  String description(String langCode) {
    switch (langCode) {
      case 'ceb':
        switch (this) {
          case ApplicationStatus.received:
            return 'Nadawat na ang imong aplikasyon sa Office of Barangay Affairs.';
          case ApplicationStatus.underReview:
            return 'Ginasusi sa mga kawani kon kompleto ang imong mga papeles.';
          case ApplicationStatus.forVerification:
            return 'Ginapamatud-an ang rekord sa MSWDO ug Municipal Hall.';
          case ApplicationStatus.readyForRelease:
            return 'Andam na ang imong ayuda. Mahimo ka nang moadto sa munisipyo dala ang imong ID.';
          case ApplicationStatus.released:
            return 'Malampusong nahatag na ang ayuda kanimo.';
        }
      case 'fil':
        switch (this) {
          case ApplicationStatus.received:
            return 'Natanggap na ang iyong aplikasyon sa Office of Barangay Affairs.';
          case ApplicationStatus.underReview:
            return 'Sinusuri ng kawani kung kumpleto ang iyong mga dokumento.';
          case ApplicationStatus.forVerification:
            return 'Pinatutunayan ang talaan sa MSWDO at Municipal Hall.';
          case ApplicationStatus.readyForRelease:
            return 'Handa na ang iyong ayuda. Maaari ka nang magpunta sa munisipyo dala ang iyong ID.';
          case ApplicationStatus.released:
            return 'Matagumpay nang naibigay ang iyong tulong pinansyal.';
        }
      case 'en':
      default:
        switch (this) {
          case ApplicationStatus.received:
            return 'Application officially received by the Office of Barangay Affairs.';
          case ApplicationStatus.underReview:
            return 'Submitted documents are being checked for completeness by staff.';
          case ApplicationStatus.forVerification:
            return 'Application is undergoing verification with MSWDO and municipal records.';
          case ApplicationStatus.readyForRelease:
            return 'Your assistance grant is ready for claiming at the municipal hall.';
          case ApplicationStatus.released:
            return 'Cash assistance has been released to the beneficiary.';
        }
    }
  }
}

enum AssistanceType {
  cashAssistance,
  medicalAssistance,
  educationalAssistance,
  burialAssistance,
  otherAssistance,
}

extension AssistanceTypeExtension on AssistanceType {
  String get id => name;

  static AssistanceType fromId(String? id) {
    return AssistanceType.values.firstWhere(
      (e) => e.name == id,
      orElse: () => AssistanceType.cashAssistance,
    );
  }

  /// Fixed municipal grant amount per assistance category (non-editable by applicant).
  double get fixedAmount {
    switch (this) {
      case AssistanceType.cashAssistance:
        return 3000.0;
      case AssistanceType.medicalAssistance:
        return 5000.0;
      case AssistanceType.educationalAssistance:
        return 2500.0;
      case AssistanceType.burialAssistance:
        return 5000.0;
      case AssistanceType.otherAssistance:
        return 2000.0;
    }
  }

  String title(String langCode) {
    switch (langCode) {
      case 'ceb':
        switch (this) {
          case AssistanceType.cashAssistance:
            return 'Pinansyal nga Tabang';
          case AssistanceType.medicalAssistance:
            return 'Tabang Medikal';
          case AssistanceType.educationalAssistance:
            return 'Tabang sa Edukasyon';
          case AssistanceType.burialAssistance:
            return 'Tabang sa Lubong';
          case AssistanceType.otherAssistance:
            return 'Ubang Emerhensiya nga Tabang';
        }
      case 'fil':
        switch (this) {
          case AssistanceType.cashAssistance:
            return 'Tulong Pinansyal';
          case AssistanceType.medicalAssistance:
            return 'Tulong Medikal';
          case AssistanceType.educationalAssistance:
            return 'Tulong Pang-Edukasyon';
          case AssistanceType.burialAssistance:
            return 'Tulong sa Pagpapalibing';
          case AssistanceType.otherAssistance:
            return 'Iba Pang Tulong';
        }
      case 'en':
      default:
        switch (this) {
          case AssistanceType.cashAssistance:
            return 'Cash Assistance';
          case AssistanceType.medicalAssistance:
            return 'Medical Assistance';
          case AssistanceType.educationalAssistance:
            return 'Educational Assistance';
          case AssistanceType.burialAssistance:
            return 'Burial Assistance';
          case AssistanceType.otherAssistance:
            return 'Other Assistance';
        }
    }
  }

  String subtitle(String langCode) {
    switch (langCode) {
      case 'ceb':
        switch (this) {
          case AssistanceType.cashAssistance:
            return 'Suporta para sa inadlaw-adlaw ug dinalian nga panginahanglan';
          case AssistanceType.medicalAssistance:
            return 'Tabang sa tambal, reseta, ug bayrunon sa ospital';
          case AssistanceType.educationalAssistance:
            return 'Suporta sa matrikula, gamit sa eskwela, ug pagtuon';
          case AssistanceType.burialAssistance:
            return 'Tabang sa gastos sa punerarya ug paglubong';
          case AssistanceType.otherAssistance:
            return 'Tabang sa pagbiyahe o dinalian nga krisis';
        }
      case 'fil':
        switch (this) {
          case AssistanceType.cashAssistance:
            return 'Suporta para sa pang-araw-araw at agarang pangangailangan';
          case AssistanceType.medicalAssistance:
            return 'Tulong para sa gamot, reseta, at bayarin sa ospital';
          case AssistanceType.educationalAssistance:
            return 'Suporta para sa matrikula at gamit sa paaralan';
          case AssistanceType.burialAssistance:
            return 'Tulong para sa gastos sa punerarya at pagpapalibing';
          case AssistanceType.otherAssistance:
            return 'Suporta para sa transportasyon o agarang krisis';
        }
      case 'en':
      default:
        switch (this) {
          case AssistanceType.cashAssistance:
            return 'Financial support for urgent daily and crisis needs';
          case AssistanceType.medicalAssistance:
            return 'Support for prescriptions, medicines, and hospital bills';
          case AssistanceType.educationalAssistance:
            return 'Aid for tuition fees, school supplies, and student needs';
          case AssistanceType.burialAssistance:
            return 'Financial support for funeral contracts and burial costs';
          case AssistanceType.otherAssistance:
            return 'Emergency transportation or crisis assistance';
        }
    }
  }

  List<String> requiredDocuments(String langCode) {
    switch (this) {
      case AssistanceType.medicalAssistance:
        return [
          'Certificate of Indigency (Barangay)',
          'Doctor\'s Prescription / Reseta',
          'Hospital Billing or Medical Certificate',
          'Community Tax Certificate (Cedula)',
          'Valid Government-issued ID',
        ];
      case AssistanceType.burialAssistance:
        return [
          'Certificate of Indigency (Barangay)',
          'Death Certificate with Registry Number',
          'Funeral Contract / Agreement',
          'Community Tax Certificate (Cedula)',
          'Valid Government-issued ID',
        ];
      case AssistanceType.educationalAssistance:
        return [
          'Certificate of Indigency (Barangay)',
          'Certificate of Registration / Enrollment Form',
          'Valid Student or Guardian ID',
          'Community Tax Certificate (Cedula)',
        ];
      case AssistanceType.cashAssistance:
      case AssistanceType.otherAssistance:
        return [
          'Certificate of Indigency (Barangay)',
          'Barangay Referral Letter',
          'Community Tax Certificate (Cedula)',
          'Valid Government-issued ID',
          'Proof of Income (if applicable)',
        ];
    }
  }
}

class DocumentItem {
  final String id;
  final String name;
  final bool isRequired;
  bool isUploaded;
  bool isVerifiedByStaff;
  String? remarks;

  DocumentItem({
    required this.id,
    required this.name,
    this.isRequired = true,
    this.isUploaded = false,
    this.isVerifiedByStaff = false,
    this.remarks,
  });

  DocumentItem copyWith({
    String? id,
    String? name,
    bool? isRequired,
    bool? isUploaded,
    bool? isVerifiedByStaff,
    String? remarks,
  }) {
    return DocumentItem(
      id: id ?? this.id,
      name: name ?? this.name,
      isRequired: isRequired ?? this.isRequired,
      isUploaded: isUploaded ?? this.isUploaded,
      isVerifiedByStaff: isVerifiedByStaff ?? this.isVerifiedByStaff,
      remarks: remarks ?? this.remarks,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'isRequired': isRequired,
        'isUploaded': isUploaded,
        'isVerifiedByStaff': isVerifiedByStaff,
        'remarks': remarks,
      };

  factory DocumentItem.fromJson(Map<String, dynamic> json) => DocumentItem(
        id: json['id'] as String,
        name: json['name'] as String,
        isRequired: json['isRequired'] as bool? ?? true,
        isUploaded: json['isUploaded'] as bool? ?? false,
        isVerifiedByStaff: json['isVerifiedByStaff'] as bool? ?? false,
        remarks: json['remarks'] as String?,
      );
}

class CheckpointLog {
  final String statusName;
  final String recordedBy;
  final String office;
  final DateTime timestamp;
  final String note;

  CheckpointLog({
    required this.statusName,
    required this.recordedBy,
    required this.office,
    required this.timestamp,
    required this.note,
  });

  Map<String, dynamic> toJson() => {
        'statusName': statusName,
        'recordedBy': recordedBy,
        'office': office,
        'timestamp': timestamp.toIso8601String(),
        'note': note,
      };

  factory CheckpointLog.fromJson(Map<String, dynamic> json) => CheckpointLog(
        statusName: json['statusName'] as String,
        recordedBy: json['recordedBy'] as String,
        office: json['office'] as String,
        timestamp: DateTime.parse(json['timestamp'] as String),
        note: json['note'] as String,
      );
}

class AssistanceApplication {
  final String referenceNumber;
  final String applicantName;
  final String mobileNumber;
  final String barangay;
  final String municipality;
  final AssistanceType assistanceType;
  ApplicationStatus status;
  final double requestedAmount;
  final DateTime dateSubmitted;
  final List<DocumentItem> documents;
  final List<CheckpointLog> checkpointLogs;
  String? staffNotes;

  AssistanceApplication({
    required this.referenceNumber,
    required this.applicantName,
    required this.mobileNumber,
    required this.barangay,
    this.municipality = 'Quezon, Bukidnon',
    required this.assistanceType,
    required this.status,
    required this.requestedAmount,
    required this.dateSubmitted,
    required this.documents,
    required this.checkpointLogs,
    this.staffNotes,
  });

  int get verifiedDocumentCount =>
      documents.where((d) => d.isVerifiedByStaff).length;

  int get totalRequiredDocumentCount =>
      documents.where((d) => d.isRequired).length;

  bool get isCompletenessConfirmed =>
      totalRequiredDocumentCount > 0 &&
      verifiedDocumentCount >= totalRequiredDocumentCount;

  Map<String, dynamic> toJson() => {
        'referenceNumber': referenceNumber,
        'applicantName': applicantName,
        'mobileNumber': mobileNumber,
        'barangay': barangay,
        'municipality': municipality,
        'assistanceType': assistanceType.id,
        'status': status.id,
        'requestedAmount': requestedAmount,
        'dateSubmitted': dateSubmitted.toIso8601String(),
        'documents': documents.map((d) => d.toJson()).toList(),
        'checkpointLogs': checkpointLogs.map((c) => c.toJson()).toList(),
        'staffNotes': staffNotes,
      };

  factory AssistanceApplication.fromJson(Map<String, dynamic> json) =>
      AssistanceApplication(
        referenceNumber: json['referenceNumber'] as String,
        applicantName: json['applicantName'] as String,
        mobileNumber: json['mobileNumber'] as String,
        barangay: json['barangay'] as String,
        municipality: json['municipality'] as String? ?? 'Quezon, Bukidnon',
        assistanceType:
            AssistanceTypeExtension.fromId(json['assistanceType'] as String?),
        status: ApplicationStatusExtension.fromId(json['status'] as String?),
        requestedAmount: (json['requestedAmount'] as num).toDouble(),
        dateSubmitted: DateTime.parse(json['dateSubmitted'] as String),
        documents: (json['documents'] as List<dynamic>)
            .map((e) => DocumentItem.fromJson(e as Map<String, dynamic>))
            .toList(),
        checkpointLogs: (json['checkpointLogs'] as List<dynamic>)
            .map((e) => CheckpointLog.fromJson(e as Map<String, dynamic>))
            .toList(),
        staffNotes: json['staffNotes'] as String?,
      );
}
