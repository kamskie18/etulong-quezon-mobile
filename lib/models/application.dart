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

  String label(String langCode) {
    switch (langCode) {
      case 'ceb': // Cebuano / Binisaya
        switch (this) {
          case ApplicationStatus.received:
            return 'Nadawat';
          case ApplicationStatus.underReview:
            return 'Gisusi';
          case ApplicationStatus.forVerification:
            return 'Gipamatud-an';
          case ApplicationStatus.readyForRelease:
            return 'Andam Na Ipagawas';
          case ApplicationStatus.released:
            return 'Nahatag Na';
        }
      case 'fil': // Filipino / Tagalog
        switch (this) {
          case ApplicationStatus.received:
            return 'Natanggap';
          case ApplicationStatus.underReview:
            return 'Sinusuri';
          case ApplicationStatus.forVerification:
            return 'Pinatutunayan';
          case ApplicationStatus.readyForRelease:
            return 'Handa Nang I-release';
          case ApplicationStatus.released:
            return 'Na-release Na';
        }
      case 'en': // English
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
            return 'Ang aplikasyon nadawat na sa Office of Barangay Affairs.';
          case ApplicationStatus.underReview:
            return 'Ang mga dokumento ginasusi sa mga kawani kon kompleto.';
          case ApplicationStatus.forVerification:
            return 'Ginapamatud-an ang mga papeles sa MSWDO ug Mayor\'s Office.';
          case ApplicationStatus.readyForRelease:
            return 'Andam na ang ayuda! Mahimong moadto sa munisipyo para sa pagkuha.';
          case ApplicationStatus.released:
            return 'Ang cash assistance malampusong nahatag na sa benepisyaryo.';
        }
      case 'fil':
        switch (this) {
          case ApplicationStatus.received:
            return 'Natanggap na ang aplikasyon sa Office of Barangay Affairs.';
          case ApplicationStatus.underReview:
            return 'Kasalukuyang sinusuri ng kawani ang mga isinumiteng dokumento.';
          case ApplicationStatus.forVerification:
            return 'Kasalukuyang pinatutunayan sa MSWDO at Tanggapan ng Alkalde.';
          case ApplicationStatus.readyForRelease:
            return 'Handa nang i-release ang tulong pinansyal sa munisipyo.';
          case ApplicationStatus.released:
            return 'Matagumpay nang naibigay ang ayuda sa benepisyaryo.';
        }
      case 'en':
      default:
        switch (this) {
          case ApplicationStatus.received:
            return 'Application officially received by Office of Barangay Affairs.';
          case ApplicationStatus.underReview:
            return 'Submitted documents are undergoing completeness check by staff.';
          case ApplicationStatus.forVerification:
            return 'Application is being verified with MSWDO and administrative records.';
          case ApplicationStatus.readyForRelease:
            return 'Assistance grant is ready for disbursement at the municipal office.';
          case ApplicationStatus.released:
            return 'Cash assistance successfully disbursed to the beneficiary.';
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
  String title(String langCode) {
    switch (langCode) {
      case 'ceb':
        switch (this) {
          case AssistanceType.cashAssistance:
            return 'Tabang Pinansyal (General Cash)';
          case AssistanceType.medicalAssistance:
            return 'Tabang Medikal';
          case AssistanceType.educationalAssistance:
            return 'Tabang Pang-Edukasyon';
          case AssistanceType.burialAssistance:
            return 'Tabang sa Lubong (Burial)';
          case AssistanceType.otherAssistance:
            return 'Ubang Klase sa Ayuda';
        }
      case 'fil':
        switch (this) {
          case AssistanceType.cashAssistance:
            return 'Tulong Pinansyal (General Cash)';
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
            return 'Pinansyal nga suporta alang sa inadlaw-adlaw nga panginahanglan';
          case AssistanceType.medicalAssistance:
            return 'Suporta alang sa reseta, tambal, ug bayrunon sa ospital';
          case AssistanceType.educationalAssistance:
            return 'Tabang alang sa matrikula, gamit sa eskwela, ug tuition';
          case AssistanceType.burialAssistance:
            return 'Suporta alang sa kontrata sa punerarya ug sertipiko sa kamatayon';
          case AssistanceType.otherAssistance:
            return 'Dinalian nga suporta sa pagbiyahe o emerhensiya';
        }
      case 'fil':
        switch (this) {
          case AssistanceType.cashAssistance:
            return 'Pinansyal na suporta para sa pang-araw-araw na pangangailangan';
          case AssistanceType.medicalAssistance:
            return 'Suporta para sa reseta, gamot, at bayarin sa ospital';
          case AssistanceType.educationalAssistance:
            return 'Tulong para sa matrikula at kagamitan sa paaralan';
          case AssistanceType.burialAssistance:
            return 'Tulong para sa bayarin sa punerarya at gastusin';
          case AssistanceType.otherAssistance:
            return 'Agarang suporta para sa transportasyon o kalamidad';
        }
      case 'en':
      default:
        switch (this) {
          case AssistanceType.cashAssistance:
            return 'Financial support for emergency expenses and living needs';
          case AssistanceType.medicalAssistance:
            return 'Support for doctor prescriptions, medicines, and hospital bill';
          case AssistanceType.educationalAssistance:
            return 'Aid for tuition fees, school supplies, and student needs';
          case AssistanceType.burialAssistance:
            return 'Financial grant for funeral contracts and burial costs';
          case AssistanceType.otherAssistance:
            return 'Emergency transportation or calamity crisis assistance';
        }
    }
  }

  List<String> requiredDocuments(String langCode) {
    switch (this) {
      case AssistanceType.medicalAssistance:
        return [
          'Certificate of Indigency (Barangay)',
          'Doctor\'s Prescription / Reseta',
          'Hospital Billing / Medical Certificate',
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
          'Certificate of Registration / Enrollment Assessment',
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
          'Proof of Income / Declaration (if applicable)',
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
}
