import 'package:flutter/material.dart';

enum AppLanguage { cebuano, filipino, english }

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

  String get nativeSubtitle {
    switch (this) {
      case AppLanguage.cebuano:
        return 'Pinulongan sa Quezon, Bukidnon';
      case AppLanguage.filipino:
        return 'Wikang Pambansa';
      case AppLanguage.english:
        return 'Standard English';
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
  AppLanguage _currentLanguage = AppLanguage.english;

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
      'municipalityHeader': 'Munisipyo sa Quezon, Bukidnon',
      'officeHeader': 'Office of Barangay Affairs',
      'welcomeTagline': 'Tabang ug Giya sa Imong Kamot',
      'welcomeSubtitle': 'Mas sayon nga pagsubay sa imong aplikasyon sa ayuda, pagtan-aw sa mga rekisitos, ug pagdawat og pahibalo gikan sa munisipyo.',
      'welcomeGetStarted': 'Pagsugod',
      'chooseLanguageTitle': 'Pilia ang Imong Pinulongan',
      'chooseLanguageSubtitle': 'Pilia kon unsang pinulongan ang labing sayon para kanimo. Mahimo kini ilisan bisan kanus-a sa Settings.',
      'continueButton': 'Padayon',
      'loginTitle': 'Sulod sa Account',
      'loginSubtitle':
          'Isulod ang imong email o numero sa cellphone ug password aron magpadayon.',
      'mobileNumber': 'Numero sa Cellphone',
      'loginIdentifier': 'Email o numero sa cellphone',
      'createAccount': 'Maghimo og account',
      'signUpTitle': 'Maghimo og Resident Account',
      'signUpSubtitle': 'Paghimo og account aron makasulod sa eTulong-Quezon.',
      'fullName': 'Tibuok Ngalan',
      'emailAddress': 'Email Address',
      'confirmPassword': 'Kumpirmaha ang Password',
      'registerButton': 'Paghimo og Account',
      'accountPrivacyNotice': 'Ang imong ngalan, email, numero sa cellphone, ug barangay itipig aron magamit ang imong account. Walay dokumento nga i-upload.',
      'signUpSuccess': 'Nahimo na ang imong account.',
      'accountCreationFailed': 'Wala nahimo ang account. Susiha ang imong impormasyon ug internet connection.',
      'signInFailed': 'Dili makasulod karon. Susiha ang imong internet connection ug sulayi pag-usab.',
      'password': 'Password',
      'loginButton': 'Sulod',
      'invalidCredentials':
          'Sayop nga numero sa cellphone o password. Palihug susiha pag-usab.',
      'quickFillTitle': 'Mga Demo Account',
      'quickFillSubtitle':
          'Pindota ang papel (role) aron awtomatikong mapuno ang login:',
      'roleConstituent': 'Lumulupyo',
      'roleStaff': 'Kawani',
      'roleAdmin': 'Admin',
      'termsNotice': 'Pinaagi sa pagpadayon, miuyon ka sa lagda ug Data Privacy Act (RA 10173).',
      'home': 'Balay',
      'applications': 'Aplikasyon',
      'updates': 'Pahibalo',
      'settings': 'Settings',
      'staffQueue': 'Linya',
      'scanner': 'Scanner',
      'adminOverview': 'Talaan',
      'auditLogs': 'Audit Logs',
      'hello': 'Maayong adlaw',
      'applicationOverview': 'Kahimtang sa Imong mga Aplikasyon',
      'received': 'Nadawat na',
      'underReview': 'Ginasusi ang Dokumento',
      'forVerification': 'Gipamatud-an sa Opisina',
      'readyForRelease': 'Andam na Ipagawas',
      'released': 'Nahatag na',
      'quickServices': 'Mga Serbisyo',
      'applyNow': 'Mag-apply og Ayuda',
      'trackStatus': 'Subaya ang Status',
      'requirementsTitle': 'Mga Rekisitos ug Giya',
      'faqsTitle': 'Tabang ug FAQs',
      'payoutSchedule': 'Iskedyul sa Pagkuha',
      'recentApplications': 'Bag-ong mga Aplikasyon',
      'viewAll': 'Tan-awa Tanan',
      'enterRefPrompt':
          'Isulod ang Reference Number (Pananglitan: TQ-2026-0812):',
      'trackButton': 'Pangitaa',
      'selectCategory': 'Pilia ang Klase sa Ayuda',
      'chooseCategorySubtitle':
          'Unsang matang sa tabang pinansyal ang imong gikinahanglan?',
      'darkMode': 'Ngitngit nga Tema (Dark Mode)',
      'lightMode': 'Hayag nga Tema (Light Mode)',
      'language': 'Pinulongan',
      'seniorFriendly': 'Dako nga Letra (Sayon Basahon)',
      'seniorFriendlyDesc': 'Gipadako ang mga letra alang sa edad 40 pataas.',
      'signOut': 'Gawas sa Account',
      'noApplicationsFound': 'Walay nakit-an nga aplikasyon.',
      'staffQueueTitle': 'Mga Aplikasyon sa Opisina',
      'confirmDocuments': 'Kumpirmaha ang mga Dokumento',
      'updateStatus': 'Bag-oha ang Status',
      'usabilitySurvey': 'Survey sa Kasayon sa Paggamit (SUS)',
      'usabilitySurveyDesc':
          'Opsyonal nga pangutana alang sa mga partisipante sa pagtuon.',
      'submitApplication': 'Isumite ang Aplikasyon',
      'paperChecklistReminder': 'Pahinumdom: Walay online upload dinhi. Palihug dad-a ang 3 ka kopya sa mga papeles sa Office of Barangay Affairs para susihon sa kawani.',
      'fixedGrantLabel': 'Tino nga Kantidad sa Ayuda (Fixed Grant)',
      'fixedGrantNote': 'Ang kantidad gi-fix sa munisipyo sumala sa klase sa ayuda ug dili mausab sa aplikante.',
      'tapNotificationHint':
          'Pindota ang mensahe aron makita ang tibuok detalye.',
      'guidanceSectionTitle': 'Mahinungdanong Giya sa Pag-andam',
      'guidanceHighlightText': '1. Andama ang 3 ka kopya (three copies) sa tanang gikinahanglang dokumento.\n2. Siguroha nga klaro ug mabasa ang mga papeles ug may pirma gikan sa Barangay.\n3. Ihatod kini sa Office of Barangay Affairs (Munisipyo sa Quezon, Bukidnon).',
      'stepLabel': 'Lakang',
      'ofSteps': 'sa',
      'advanceNextStage': 'Ipadayon sa Sunod nga Lakang',
      'completedAllStages': 'Kompleto na ang Tanan nga Lakang (Nahatag na)',
      'verifyDocsFirstWarning': 'Palihug susiha ug kumpirmaha una ang tanang gikinahanglang dokumento sa dili pa mopadayon sa sunod nga lakang.',
    },
    'fil': {
      'appName': 'eTulong-Quezon',
      'municipalityHeader': 'Munisipalidad ng Quezon, Bukidnon',
      'officeHeader': 'Office of Barangay Affairs',
      'welcomeTagline': 'Tulong at Gabay na Abot-Kamay',
      'welcomeSubtitle': 'Mas madaling pagsubaybay sa iyong aplikasyon ng tulong pinansyal, pagtingin sa mga dokumento, at pagtanggap ng abiso mula sa munisipyo.',
      'welcomeGetStarted': 'Magsimula',
      'chooseLanguageTitle': 'Piliin ang Iyong Wika',
      'chooseLanguageSubtitle': 'Piliin kung anong wika ang pinakamadali para sa iyo. Maaari itong palitan anumang oras sa Settings.',
      'continueButton': 'Magpatuloy',
      'loginTitle': 'Pumasok sa Account',
      'loginSubtitle':
          'Ilagay ang iyong email o numero ng mobile at password upang magpatuloy.',
      'mobileNumber': 'Numero ng Mobile',
      'loginIdentifier': 'Email o numero ng mobile',
      'createAccount': 'Gumawa ng account',
      'signUpTitle': 'Gumawa ng Resident Account',
      'signUpSubtitle': 'Gumawa ng account para magamit ang eTulong-Quezon.',
      'fullName': 'Buong Pangalan',
      'emailAddress': 'Email Address',
      'confirmPassword': 'Kumpirmahin ang Password',
      'registerButton': 'Gumawa ng Account',
      'accountPrivacyNotice': 'Itatago ang iyong pangalan, email, mobile number, at barangay para magamit ang account. Walang dokumentong ia-upload.',
      'signUpSuccess': 'Nagawa na ang iyong account.',
      'accountCreationFailed': 'Hindi nagawa ang account. Suriin ang impormasyon at internet connection.',
      'signInFailed': 'Hindi makapasok sa ngayon. Suriin ang internet connection at subukang muli.',
      'password': 'Password',
      'loginButton': 'Pumasok',
      'invalidCredentials':
          'Maling numero ng mobile o password. Pakisuri muli.',
      'quickFillTitle': 'Mga Demo Account',
      'quickFillSubtitle':
          'Pindutin ang role upang awtomatikong punan ang login:',
      'roleConstituent': 'Mamamayan',
      'roleStaff': 'Kawani',
      'roleAdmin': 'Admin',
      'termsNotice': 'Sa pagpapatuloy, sumasang-ayon ka sa mga tuntunin at Data Privacy Act (RA 10173).',
      'home': 'Home',
      'applications': 'Aplikasyon',
      'updates': 'Mga Abiso',
      'settings': 'Settings',
      'staffQueue': 'Pila',
      'scanner': 'Scanner',
      'adminOverview': 'Buod',
      'auditLogs': 'Audit Logs',
      'hello': 'Magandang araw',
      'applicationOverview': 'Estado ng Iyong mga Aplikasyon',
      'received': 'Natanggap na',
      'underReview': 'Sinusuri ang Dokumento',
      'forVerification': 'Pinatutunayan ng Opisina',
      'readyForRelease': 'Handa nang I-release',
      'released': 'Naibigay na',
      'quickServices': 'Mga Serbisyo',
      'applyNow': 'Mag-apply ng Ayuda',
      'trackStatus': 'Subaybayan ang Estado',
      'requirementsTitle': 'Mga Dokumento at Gabay',
      'faqsTitle': 'Tulong at FAQs',
      'payoutSchedule': 'Iskedyul ng Pagkuha',
      'recentApplications': 'Mga Kamakailang Aplikasyon',
      'viewAll': 'Tingnan Lahat',
      'enterRefPrompt':
          'Ilagay ang Reference Number (Halimbawa: TQ-2026-0812):',
      'trackButton': 'Hanapin',
      'selectCategory': 'Pumili ng Uri ng Ayuda',
      'chooseCategorySubtitle':
          'Anong uri ng tulong pinansyal ang kailangan mo?',
      'darkMode': 'Madilim na Tema (Dark Mode)',
      'lightMode': 'Maliwanag na Tema (Light Mode)',
      'language': 'Wika',
      'seniorFriendly': 'Malaking Titik (Madaling Basahin)',
      'seniorFriendlyDesc':
          'Pinapalaki ang teksto para sa mas malinaw na pagbasa.',
      'signOut': 'Lumabas sa Account',
      'noApplicationsFound': 'Walang nahanap na aplikasyon.',
      'staffQueueTitle': 'Mga Aplikasyon sa Opisina',
      'confirmDocuments': 'Kumpirmahin ang mga Dokumento',
      'updateStatus': 'I-update ang Estado',
      'usabilitySurvey': 'Survey sa Kadalian ng Paggamit (SUS)',
      'usabilitySurveyDesc':
          'Opsyonal na talatanungan para sa mga kalahok sa pag-aaral.',
      'submitApplication': 'Isumite ang Aplikasyon',
      'paperChecklistReminder': 'Paalala: Walang online upload sa bahaging ito. Mangyaring dalhin ang 3 kopya ng mga dokumento sa Office of Barangay Affairs upang masuri ng kawani.',
      'fixedGrantLabel': 'Nakatakdang Halaga ng Ayuda (Fixed Grant)',
      'fixedGrantNote': 'Ang halagang ito ay itinakda ng munisipyo para sa napiling uri ng tulong at hindi maaaring baguhin.',
      'tapNotificationHint':
          'Pindutin ang abiso upang makita ang buong detalye.',
      'guidanceSectionTitle': 'Mahalagang Gabay sa Paghahanda',
      'guidanceHighlightText': '1. Maghanda ng 3 kopya (three copies) ng bawat kailangang dokumento.\n2. Tiyaking malinaw at nababasa ang mga papeles at may pirma ng Barangay.\n3. Dalhin ang mga ito sa Office of Barangay Affairs sa Munisipyo ng Quezon.',
      'stepLabel': 'Hakbang',
      'ofSteps': 'ng',
      'advanceNextStage': 'Ilipat sa Susunod na Hakbang',
      'completedAllStages': 'Kumpleto na ang Lahat ng Hakbang (Naibigay na)',
      'verifyDocsFirstWarning': 'Mangyaring suriin at kumpirmahin muna ang lahat ng dokumento bago umusad sa susunod na hakbang.',
    },
    'en': {
      'appName': 'eTulong-Quezon',
      'municipalityHeader': 'Municipality of Quezon, Bukidnon',
      'officeHeader': 'Office of Barangay Affairs',
      'welcomeTagline': 'Assistance at Your Fingertips',
      'welcomeSubtitle': 'Easily track your cash assistance application, check required documents, and receive official updates from the municipality.',
      'welcomeGetStarted': 'Get Started',
      'chooseLanguageTitle': 'Choose Your Language',
      'chooseLanguageSubtitle': 'Select the language you are most comfortable reading. You can change this anytime in Settings.',
      'continueButton': 'Continue',
      'loginTitle': 'Sign In',
      'loginSubtitle':
          'Enter your email or mobile number and password to sign in.',
      'mobileNumber': 'Mobile Number',
      'loginIdentifier': 'Email or mobile number',
      'createAccount': 'Create account',
      'signUpTitle': 'Create a Resident Account',
      'signUpSubtitle': 'Create an account to use eTulong-Quezon.',
      'fullName': 'Full name',
      'emailAddress': 'Email address',
      'confirmPassword': 'Confirm password',
      'registerButton': 'Create account',
      'accountPrivacyNotice': 'Your name, email, mobile number, and barangay will be stored for your account. Documents are not uploaded.',
      'signUpSuccess': 'Your account is ready.',
      'accountCreationFailed': 'Could not create the account. Check your details and internet connection.',
      'signInFailed': 'Could not sign in right now. Check your internet connection and try again.',
      'password': 'Password',
      'loginButton': 'Sign In',
      'invalidCredentials':
          'Incorrect mobile number or password. Please try again.',
      'quickFillTitle': 'Demo Accounts',
      'quickFillSubtitle': 'Tap a role below to fill in test credentials:',
      'roleConstituent': 'Resident',
      'roleStaff': 'Staff',
      'roleAdmin': 'Admin',
      'termsNotice': 'By continuing, you agree to the municipal terms and Data Privacy Act (RA 10173).',
      'home': 'Home',
      'applications': 'Applications',
      'updates': 'Updates',
      'settings': 'Settings',
      'staffQueue': 'Queue',
      'scanner': 'Scanner',
      'adminOverview': 'Overview',
      'auditLogs': 'Audit Logs',
      'hello': 'Hello',
      'applicationOverview': 'Your Application Overview',
      'received': 'Received',
      'underReview': 'Under Review',
      'forVerification': 'For Verification',
      'readyForRelease': 'Ready for Release',
      'released': 'Released',
      'quickServices': 'Services',
      'applyNow': 'Apply for Aid',
      'trackStatus': 'Track Status',
      'requirementsTitle': 'Requirements Guide',
      'faqsTitle': 'Help & FAQs',
      'payoutSchedule': 'Payout Schedule',
      'recentApplications': 'Recent Applications',
      'viewAll': 'View All',
      'enterRefPrompt':
          'Enter Application Reference Number (e.g. TQ-2026-0812):',
      'trackButton': 'Track',
      'selectCategory': 'Select Assistance Category',
      'chooseCategorySubtitle':
          'Choose the type of financial assistance you need.',
      'darkMode': 'Dark Mode',
      'lightMode': 'Light Mode',
      'language': 'Language',
      'seniorFriendly': 'Large Text Mode (40+ Friendly)',
      'seniorFriendlyDesc':
          'Increases text size across all screens for easier reading.',
      'signOut': 'Sign Out',
      'noApplicationsFound': 'No applications found.',
      'staffQueueTitle': 'Municipal Application Queue',
      'confirmDocuments': 'Confirm Document Completeness',
      'updateStatus': 'Update Status Checkpoint',
      'usabilitySurvey': 'Research Usability Survey (SUS)',
      'usabilitySurveyDesc': 'Optional study questionnaire for research participants; not an admin task.',
      'submitApplication': 'Submit Application',
      'paperChecklistReminder': 'Note: No online file upload is required here. Please bring 3 physical copies of these documents to the Office of Barangay Affairs for staff checking.',
      'fixedGrantLabel': 'Fixed Assistance Amount',
      'fixedGrantNote': 'Standard grant amount set by the municipality for this assistance category (not editable).',
      'tapNotificationHint': 'Tap any update below to view the full details.',
      'guidanceSectionTitle': 'Important Preparation Guide',
      'guidanceHighlightText': '1. Prepare 3 physical copies of each required document.\n2. Make sure certificates are clear, readable, and signed by your Barangay.\n3. Submit your folder at the Office of Barangay Affairs counter, Quezon Municipal Hall.',
      'stepLabel': 'Step',
      'ofSteps': 'of',
      'advanceNextStage': 'Advance to Next Stage',
      'completedAllStages': 'All Stages Completed (Released)',
      'verifyDocsFirstWarning': 'Please verify all required documents before advancing to the next stage.',
    },
  };
}
