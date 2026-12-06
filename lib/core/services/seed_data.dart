import '../models/application.dart';
import '../models/evaluation_models.dart';
import '../models/notification_item.dart';

/// Initial Quezon, Bukidnon seed records separated from repository logic.
class SeedData {
  SeedData._();

  static List<AssistanceApplication> buildApplications(DateTime now) {
    return [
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
    ];
  }

  static List<NotificationItem> buildNotifications(DateTime now) {
    return [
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
    ];
  }

  static List<SusSubmission> buildSusSubmissions(DateTime now) {
    return [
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
    ];
  }
}
