class SusQuestion {
  final int number;
  final String english;
  final String cebuano;
  final String filipino;

  const SusQuestion({
    required this.number,
    required this.english,
    required this.cebuano,
    required this.filipino,
  });

  String getQuestion(String langCode) {
    switch (langCode) {
      case 'ceb':
        return cebuano;
      case 'fil':
        return filipino;
      case 'en':
      default:
        return english;
    }
  }
}

class SusQuestionsRepository {
  // Official 10-item SUS instrument (Brooke, 1996) with Cebuano & Filipino translations per Thesis Appendix E
  static const List<SusQuestion> questions = [
    SusQuestion(
      number: 1,
      english: 'I think that I would like to use this system frequently.',
      cebuano: 'Sa akong tan-aw, gusto nako gamiton kini nga sistema kanunay.',
      filipino: 'Sa palagay ko ay nais kong gamitin ang sistemang ito nang madalas.',
    ),
    SusQuestion(
      number: 2,
      english: 'I found the system unnecessarily complex.',
      cebuano: 'Nakit-an nako nga dili kinahanglan nga komplikado ang sistema.',
      filipino: 'Nalaman kong hindi kinakailangang kumplikado ang sistema.',
    ),
    SusQuestion(
      number: 3,
      english: 'I thought the system was easy to use.',
      cebuano: 'Naghunahuna ko nga sayon ra gamiton ang sistema.',
      filipino: 'Naisip kong madaling gamitin ang sistema.',
    ),
    SusQuestion(
      number: 4,
      english:
          'I think that I would need the support of a technical person to be able to use this system.',
      cebuano:
          'Sa akong tan-aw, magkinahanglan ko og tabang sa usa ka eksperto sa teknolohiya aron magamit kini.',
      filipino:
          'Sa palagay ko ay kakailanganin ko ng tulong ng isang taong teknikal upang magamit ito.',
    ),
    SusQuestion(
      number: 5,
      english: 'I found the various functions in this system were well integrated.',
      cebuano:
          'Nakit-an nako nga ang lainlaing mga gimbuhaton sa sistema maayong pagkasumpay.',
      filipino:
          'Nakita kong ang iba\'t ibang function sa sistemang ito ay maayos na pinagsama-sama.',
    ),
    SusQuestion(
      number: 6,
      english: 'I thought there was too much inconsistency in this system.',
      cebuano: 'Naghunahuna ko nga duna ray daghang panagsumpaki sa kini nga sistema.',
      filipino: 'Naisip kong may labis na hindi pagkakatugma sa sistemang ito.',
    ),
    SusQuestion(
      number: 7,
      english:
          'I would imagine that most people would learn to use this system very quickly.',
      cebuano:
          'Makahunahuna ko nga kadaghanan sa mga tawo makakat-on sa paggamit niini sa madali.',
      filipino:
          'Naiisip kong karamihan sa mga tao ay mabilis na matututong gumamit nito.',
    ),
    SusQuestion(
      number: 8,
      english: 'I found the system very cumbersome to use.',
      cebuano: 'Nakit-an nako nga hasol kaayo gamiton ang sistema.',
      filipino: 'Nalaman kong napakahirap gamitin ng sistema.',
    ),
    SusQuestion(
      number: 9,
      english: 'I felt very confident using the system.',
      cebuano: 'Mibati ko og dakong pagsalig sa paggamit sa sistema.',
      filipino: 'Nakarandam ako ng labis na tiwala sa paggamit ng sistema.',
    ),
    SusQuestion(
      number: 10,
      english:
          'I needed to learn a lot of things before I could get going with this system.',
      cebuano:
          'Kinahanglan pa nako makat-on og daghang butang una nako kini magamit.',
      filipino:
          'Kailangan ko munang matutunan ang maraming bagay bago ako makapagsimula.',
    ),
  ];
}

class SusSubmission {
  final String participantCode;
  final String role; // 'Applicant' or 'Staff'
  final DateTime timestamp;
  final Map<int, int> responses; // Item 1-10 -> Score (1-5)

  SusSubmission({
    required this.participantCode,
    required this.role,
    required this.timestamp,
    required this.responses,
  });

  // Calculate official SUS score 0-100 (Brooke, 1996)
  double get score {
    double total = 0.0;
    for (int i = 1; i <= 10; i++) {
      final val = responses[i] ?? 3;
      if (i % 2 != 0) {
        // Odd numbers: val - 1
        total += (val - 1);
      } else {
        // Even numbers: 5 - val
        total += (5 - val);
      }
    }
    return total * 2.5;
  }

  // Adjective Rating per Bangor, Kortum, & Miller (2009)
  String get adjectiveRating {
    final s = score;
    if (s >= 85.0) return 'Excellent (Grade A)';
    if (s >= 70.0) return 'Good / Acceptable (Grade B)';
    if (s >= 50.0) return 'Marginal / OK (Grade C)';
    return 'Poor / Not Acceptable (Grade F)';
  }

  Map<String, dynamic> toJson() => {
        'participantCode': participantCode,
        'role': role,
        'timestamp': timestamp.toIso8601String(),
        'responses': responses.map((k, v) => MapEntry(k.toString(), v)),
      };

  factory SusSubmission.fromJson(Map<String, dynamic> json) => SusSubmission(
        participantCode: json['participantCode'] as String,
        role: json['role'] as String,
        timestamp: DateTime.parse(json['timestamp'] as String),
        responses: (json['responses'] as Map<String, dynamic>)
            .map((k, v) => MapEntry(int.parse(k), (v as num).toInt())),
      );
}
