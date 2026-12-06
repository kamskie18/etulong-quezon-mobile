class FaqItem {
  final String id;
  final String category;
  final Map<String, String> question;
  final Map<String, String> answer;

  FaqItem({
    required this.id,
    required this.category,
    required this.question,
    required this.answer,
  });

  String getQuestion(String langCode) {
    return question[langCode] ?? question['en'] ?? '';
  }

  String getAnswer(String langCode) {
    return answer[langCode] ?? answer['en'] ?? '';
  }
}

class FaqRepository {
  static List<FaqItem> getDefaultFaqs() {
    return [
      FaqItem(
        id: 'faq_1',
        category: 'Status & Tracking',
        question: {
          'en': 'How do I check my application status?',
          'ceb': 'Unsaon nako pagsusi sa kahimtang sa akong aplikasyon?',
          'fil': 'Paano ko masusuri ang estado ng aking aplikasyon?',
        },
        answer: {
          'en':
              'Open the eTulong-Quezon app and enter your Application Reference Number (e.g. TQ-2026-0812) on the Application Status screen to view real-time checkpoint updates.',
          'ceb':
              'Ablihi ang eTulong-Quezon app ug isulod ang imong Reference Number (sama sa TQ-2026-0812) sa Application Status aron makita ang live updates.',
          'fil':
              'Buksan ang eTulong-Quezon app at ilagay ang iyong Reference Number (hal. TQ-2026-0812) sa Application Status para makita ang real-time updates.',
        },
      ),
      FaqItem(
        id: 'faq_2',
        category: 'Requirements',
        question: {
          'en': 'What documents are required for cash assistance?',
          'ceb': 'Unsa ang mga gikinahanglan nga dokumento alang sa ayuda?',
          'fil': 'Ano-anong dokumento ang kailangan para sa tulong pinansyal?',
        },
        answer: {
          'en':
              'Standard requirements include a Barangay Certificate of Indigency, Valid Government ID, and Cedula. For Medical Assistance, include Doctor\'s Prescription and Hospital Bill. For Burial, include Funeral Contract and Registered Death Certificate.',
          'ceb':
              'Kinahanglan ang Certificate of Indigency gikan sa Barangay, Balidong ID, ug Cedula. Alang sa Medikal, iapil ang reseta ug hospital billing. Alang sa Lubong, death certificate ug funeral contract.',
          'fil':
              'Pangunahing kailangan ang Certificate of Indigency mula sa Barangay, Valid ID, at Cedula. Para sa Medikal, isama ang reseta at hospital billing. Sa Pagpapalibing, death certificate at kontrata sa punerarya.',
        },
      ),
      FaqItem(
        id: 'faq_3',
        category: 'Office Location',
        question: {
          'en': 'Where is the Office of Barangay Affairs located?',
          'ceb': 'Asa dapit ang Office of Barangay Affairs sa Quezon, Bukidnon?',
          'fil': 'Saan matatagpuan ang Office of Barangay Affairs sa Quezon, Bukidnon?',
        },
        answer: {
          'en':
              'The Office of Barangay Affairs is located at the Municipal Hall of Quezon, Bukidnon, Poblacion, open Monday to Friday, 8:00 AM to 5:00 PM.',
          'ceb':
              'Nahimutang kini sa Munisipyo sa Quezon, Bukidnon, Poblacion. Abli Lunes hangtod Biyernes, alas 8:00 sa buntag hangtod alas 5:00 sa hapon.',
          'fil':
              'Matatagpuan ito sa Munisipyo ng Quezon, Bukidnon, Poblacion. Bukas Lunes hanggang Biyernes, 8:00 AM hanggang 5:00 PM.',
        },
      ),
      FaqItem(
        id: 'faq_4',
        category: 'Notifications',
        question: {
          'en': 'How will I be notified when my assistance is ready?',
          'ceb': 'Unsaon nako pagkahibalo kon andam na ipagawas ang ayuda?',
          'fil': 'Paano ko malalaman kung handa nang i-release ang ayuda?',
        },
        answer: {
          'en':
              'You will receive an in-app notification and an SMS text message to your registered mobile phone as soon as staff marks your status as "Ready for Release".',
          'ceb':
              'Makadawat ka og in-app notification ug SMS text message sa imong cellphone dayon human mamarkahan sa kawani nga "Andam Na Ipagawas".',
          'fil':
              'Makakatanggap ka ng in-app notification at SMS text message sa iyong rehistradong numero kapag namarkahan ng staff na "Handa Nang I-release".',
        },
      ),
      FaqItem(
        id: 'faq_5',
        category: 'Disbursement',
        question: {
          'en': 'What should I bring when claiming my cash assistance?',
          'ceb': 'Unsay angay nako dad-on inig kuha sa ayuda sa munisipyo?',
          'fil': 'Ano ang dapat kong dalhin kapag kukunin na ang ayuda?',
        },
        answer: {
          'en':
              'Bring the original copy of your Valid Government ID, your Cedula, and show your eTulong-Quezon Application Reference Number or SMS notification.',
          'ceb':
              'Dad-a ang orihinal nga Valid ID, Cedula, ug ipakita ang imong Reference Number o ang SMS notification gikan sa munisipyo.',
          'fil':
              'Dalhin ang orihinal na Valid ID, Cedula, at ipakita ang iyong Reference Number o ang SMS notification mula sa munisipyo.',
        },
      ),
    ];
  }
}
