import 'package:flutter/material.dart';

enum AppLanguage {
  cebuano,
  filipino,
  english,
}

extension AppLanguageExtension on AppLanguage {
  String get code {
    switch (this) {
      case AppLanguage.cebuano:
        return 'ceb';
      case AppLanguage.filipino:
        return 'fil';
      case AppLanguage.english:
        return 'en';
    }
  }

  String get displayName {
    switch (this) {
      case AppLanguage.cebuano:
        return 'Cebuano / Binisaya';
      case AppLanguage.filipino:
        return 'Filipino / Tagalog';
      case AppLanguage.english:
        return 'English';
    }
  }

  String get shortName {
    switch (this) {
      case AppLanguage.cebuano:
        return 'Cebuano';
      case AppLanguage.filipino:
        return 'Filipino';
      case AppLanguage.english:
        return 'English';
    }
  }
}

class LanguageProvider extends ChangeNotifier {
  AppLanguage _currentLanguage = AppLanguage.cebuano; // Default to Cebuano for Quezon, Bukidnon

  AppLanguage get currentLanguage => _currentLanguage;
  String get langCode => _currentLanguage.code;

  void setLanguage(AppLanguage language) {
    if (_currentLanguage != language) {
      _currentLanguage = language;
      notifyListeners();
    }
  }

  String t(String key) {
    final lang = _currentLanguage.code;
    return _translations[lang]?[key] ?? _translations['en']?[key] ?? key;
  }

  static const Map<String, Map<String, String>> _translations = {
    'ceb': {
      'appName': 'eTulong-Quezon',
      'appSubtitle': 'Sistema sa Pagsusi sa Ayuda ug Pagsubay sa Aplikasyon',
      'municipalityHeader': 'Munisipyo sa Quezon, Bukidnon',
      'officeHeader': 'Office of Barangay Affairs',
      'welcomeTagline': 'Ang ayuda ug suporta anaa na sa imong mga kamot.',
      'welcomeGetStarted': 'Pagsugod',
      'welcomeSubtitle':
          'Usa ka aplikasyon alang sa mga lumulupyo sa Quezon, Bukidnon aron masubay ang status sa ayuda ug makuha ang mga pahibalo.',
      'roleConstituent': 'Lumulupyo / Aplikante',
      'roleStaff': 'Kawani (Staff)',
      'roleAdmin': 'Tigdumala (Admin)',
      'demoLoginTitle': 'Demo Login',
      'demoLoginSubtitle': 'Pilia ang imong papel (role) aron masulayan ang app:',
      'mobileNumber': 'Numero sa Cellphone',
      'password': 'Password',
      'loginButton': 'Sulod (Log In)',
      'termsNotice': 'Pinaagi sa pagpadayon, miuyon ka sa Terms ug Data Privacy.',
      'dashboard': 'Dashboard',
      'applications': 'Aplikasyon',
      'notifications': 'Mga Pahibalo',
      'profile': 'Profile / Settings',
      'hello': 'Maayong adlaw',
      'applicationOverview': 'Kinatibuk-ang Kahimtang sa Aplikasyon',
      'underReview': 'Gisusi',
      'forVerification': 'Gipamatud-an',
      'approved': 'Naaprobahan',
      'released': 'Nahatag Na',
      'recentApplications': 'Bag-ong mga Aplikasyon',
      'trackStatus': 'Subaya ang Aplikasyon',
      'enterRefPrompt': 'Isulod ang Reference Number (Pananglitan: TQ-2026-0812):',
      'trackButton': 'Pangitaa ang Status',
      'selectCategory': 'Pilia ang Klase sa Ayuda',
      'chooseCategorySubtitle': 'Pilia kon unsa nga tabang ang imong gikinahanglan karon.',
      'requirementsTitle': 'Mga Rekisitos ug Giya',
      'requirementsSubtitle':
          'Palihug basaha ug andama ang mga papeles sa dili pa moadto sa munisipyo.',
      'applyNow': 'Isumite ang Aplikasyon',
      'faqsTitle': 'Mga Kasagarang Pangutana (FAQ)',
      'faqsSubtitle': 'Predefined nga mga tubag sa mga pangutana sa Office of Barangay Affairs.',
      'darkMode': 'Dark Mode (Ngitngit nga Tema)',
      'lightMode': 'Light Mode (Hayag nga Tema)',
      'language': 'Pinulongan (Language)',
      'textSize': 'Gidak-on sa Letra (Text Size)',
      'seniorFriendly': 'Dako nga Letra (Sayon Basahon)',
      'switchRole': 'Ilisi ang Role / Gamit',
      'signOut': 'Gawas (Sign Out)',
      'ocrSkeletonTitle': 'OCR Document Scanner (Phase 2 Skeleton)',
      'ocrSkeletonNote':
          'Pahinumdom: Ang automatic scanning feature naa pa sa sunod nga yugto sumala sa scope sa research. Manual staff confirmation ang gigamit karon.',
      'staffQueueTitle': 'Linya sa mga Aplikasyon (Office of Barangay Affairs)',
      'confirmDocuments': 'Kumpirmaha ang mga Dokumento',
      'verified': 'Nasusi Na',
      'pending': 'Naghulat',
      'updateStatus': 'Bag-oha ang Status',
      'checkpointLogs': 'Talaan sa Checkpoint (Logs)',
      'sendSmsNotice': 'Ipadala ang Generic SMS Notification',
      'barangayListTitle': 'Mga Barangay sa Quezon, Bukidnon',
      'noApplicationsFound': 'Walay nakit-an nga aplikasyon.',
      'simulatedSmsTag': 'Simulated SMS sa Cellphone',
    },
    'fil': {
      'appName': 'eTulong-Quezon',
      'appSubtitle': 'Sistemang Pagsusuri ng Ayuda at Pagsubaybay sa Aplikasyon',
      'municipalityHeader': 'Munisipalidad ng Quezon, Bukidnon',
      'officeHeader': 'Office of Barangay Affairs',
      'welcomeTagline': 'Ang tulong at suporta ay abot-kamay na.',
      'welcomeGetStarted': 'Magsimula',
      'welcomeSubtitle':
          'Isang mobile application para sa mamamayan ng Quezon, Bukidnon upang masubaybayan ang estado ng ayuda at makatanggap ng abiso.',
      'roleConstituent': 'Mamamayan / Aplikante',
      'roleStaff': 'Kawani (Staff)',
      'roleAdmin': 'Tagapamahala (Admin)',
      'demoLoginTitle': 'Demo Login',
      'demoLoginSubtitle': 'Piliin ang iyong tungkulin (role) upang masubukan ang app:',
      'mobileNumber': 'Numero ng Mobile',
      'password': 'Password',
      'loginButton': 'Pumasok (Log In)',
      'termsNotice': 'Sa pagpapatuloy, sumasang-ayon ka sa Terms at Data Privacy.',
      'dashboard': 'Dashboard',
      'applications': 'Mga Aplikasyon',
      'notifications': 'Mga Abiso',
      'profile': 'Profile / Settings',
      'hello': 'Magandang araw',
      'applicationOverview': 'Pangkalahatang Estado ng Aplikasyon',
      'underReview': 'Sinusuri',
      'forVerification': 'Pinatutunayan',
      'approved': 'Naaprubahan',
      'released': 'Na-release Na',
      'recentApplications': 'Mga Kamakailang Aplikasyon',
      'trackStatus': 'Subaybayan ang Aplikasyon',
      'enterRefPrompt': 'Ilagay ang Reference Number (Halimbawa: TQ-2026-0812):',
      'trackButton': 'Hanapin ang Estado',
      'selectCategory': 'Pumili ng Uri ng Ayuda',
      'chooseCategorySubtitle': 'Piliin kung anong tulong ang kailangan mo ngayon.',
      'requirementsTitle': 'Mga Dokumento at Gabay',
      'requirementsSubtitle':
          'Mangyaring basahin at ihanda ang mga dokumento bago pumunta sa munisipyo.',
      'applyNow': 'Magsumite ng Aplikasyon',
      'faqsTitle': 'Mga Madalas Itanong (FAQ)',
      'faqsSubtitle': 'Predefined na mga sagot mula sa Office of Barangay Affairs.',
      'darkMode': 'Dark Mode (Madilim na Tema)',
      'lightMode': 'Light Mode (Maliwanag na Tema)',
      'language': 'Wika (Language)',
      'textSize': 'Laki ng Titik (Text Size)',
      'seniorFriendly': 'Malaking Titik (Madaling Basahin)',
      'switchRole': 'Magpalit ng Tungkulin',
      'signOut': 'Lumabas (Sign Out)',
      'ocrSkeletonTitle': 'OCR Document Scanner (Phase 2 Skeleton)',
      'ocrSkeletonNote':
          'Paunawa: Ang automatic scanner ay nakatakda para sa susunod na yugto ayon sa saklaw ng pananaliksik. Kasalukuyang manual staff confirmation ang gamit.',
      'staffQueueTitle': 'Pila ng mga Aplikasyon (Office of Barangay Affairs)',
      'confirmDocuments': 'Kumpirmahin ang mga Dokumento',
      'verified': 'Naberipika',
      'pending': 'Nakabinbin',
      'updateStatus': 'I-update ang Estado',
      'checkpointLogs': 'Talaan ng Checkpoint (Logs)',
      'sendSmsNotice': 'Magpadala ng Generic SMS Notification',
      'barangayListTitle': 'Mga Barangay sa Quezon, Bukidnon',
      'noApplicationsFound': 'Walang nahanap na aplikasyon.',
      'simulatedSmsTag': 'Simulated SMS sa Telepono',
    },
    'en': {
      'appName': 'eTulong-Quezon',
      'appSubtitle': 'Cash Assistance Information & Tracking System',
      'municipalityHeader': 'Municipality of Quezon, Bukidnon',
      'officeHeader': 'Office of Barangay Affairs',
      'welcomeTagline': 'Assistance at your fingertips.',
      'welcomeGetStarted': 'Get Started',
      'welcomeSubtitle':
          'A constituent-facing mobile application for residents of Quezon, Bukidnon to track application status, access requirements guidance, and receive updates.',
      'roleConstituent': 'Constituent / Applicant',
      'roleStaff': 'Staff (Barangay Affairs)',
      'roleAdmin': 'Administrator',
      'demoLoginTitle': 'Demo Login',
      'demoLoginSubtitle': 'Select your role to explore the eTulong-Quezon prototype:',
      'mobileNumber': 'Mobile Number',
      'password': 'Password',
      'loginButton': 'Log In',
      'termsNotice': 'By continuing, you agree to the Terms and Data Privacy Act (RA 10173).',
      'dashboard': 'Dashboard',
      'applications': 'Applications',
      'notifications': 'Notifications',
      'profile': 'Profile / Settings',
      'hello': 'Hello',
      'applicationOverview': 'Application Overview',
      'underReview': 'Under Review',
      'forVerification': 'For Verification',
      'approved': 'Approved',
      'released': 'Released',
      'recentApplications': 'Recent Applications',
      'trackStatus': 'Track Application Status',
      'enterRefPrompt': 'Enter Application Reference Number (e.g. TQ-2026-0812):',
      'trackButton': 'Track Application',
      'selectCategory': 'Select Assistance Category',
      'chooseCategorySubtitle': 'Choose the type of financial assistance you need.',
      'requirementsTitle': 'Requirements & Guidance',
      'requirementsSubtitle':
          'Review the requirements and prepare your documents before visiting the municipal hall.',
      'applyNow': 'Submit New Application',
      'faqsTitle': 'Frequently Asked Questions (FAQ)',
      'faqsSubtitle': 'Predefined official answers from the Office of Barangay Affairs.',
      'darkMode': 'Dark Mode',
      'lightMode': 'Light Mode',
      'language': 'Language',
      'textSize': 'Text Size / Legibility',
      'seniorFriendly': 'Senior-Friendly Large Text',
      'switchRole': 'Switch User Role',
      'signOut': 'Sign Out',
      'ocrSkeletonTitle': 'OCR Document Scanner (Phase 2 Skeleton)',
      'ocrSkeletonNote':
          'Note: Automatic scanner feature is a future phase per research scope. Manual staff verification is active for this prototype.',
      'staffQueueTitle': 'Staff Queue (Office of Barangay Affairs)',
      'confirmDocuments': 'Confirm Document Completeness',
      'verified': 'Verified',
      'pending': 'Pending',
      'updateStatus': 'Update Status Checkpoint',
      'checkpointLogs': 'Checkpoint Logs & Audit Trail',
      'sendSmsNotice': 'Trigger Generic SMS Notification',
      'barangayListTitle': 'Barangays of Quezon, Bukidnon',
      'noApplicationsFound': 'No applications found.',
      'simulatedSmsTag': 'Simulated SMS on Mobile Phone',
    },
  };
}
