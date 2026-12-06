import 'package:flutter/material.dart';
import '../../../core/providers/language_provider.dart';
import '../../../core/providers/theme_provider.dart';

class DisbursementScheduleScreen extends StatelessWidget {
  final LanguageProvider lang;
  final ThemeProvider theme;

  const DisbursementScheduleScreen({
    super.key,
    required this.lang,
    required this.theme,
  });

  @override
  Widget build(BuildContext context) {
    final schedules = [
      {
        'barangay': 'Poblacion & Libertad',
        'date': 'Friday, Nov 28, 2026',
        'time': '8:00 AM - 12:00 PM',
        'venue': 'Quezon Municipal Gymnasium',
        'status': 'Upcoming',
        'category': 'General Cash & Medical Aid',
      },
      {
        'barangay': 'Butong & Salawagan',
        'date': 'Monday, Dec 1, 2026',
        'time': '1:00 PM - 5:00 PM',
        'venue': 'Barangay Salawagan Covered Court',
        'status': 'Upcoming',
        'category': 'Educational & Burial Assistance',
      },
      {
        'barangay': 'Minsalsagan & Pinukpukan',
        'date': 'Wednesday, Dec 3, 2026',
        'time': '9:00 AM - 3:00 PM',
        'venue': 'Barangay Minsalsagan Hall',
        'status': 'Scheduled',
        'category': 'All Assistance Categories',
      },
      {
        'barangay': 'Kiburiao & C-Handumanan',
        'date': 'Friday, Dec 5, 2026',
        'time': '8:30 AM - 2:00 PM',
        'venue': 'Kiburiao Multi-Purpose Center',
        'status': 'Scheduled',
        'category': 'General Cash & Emergency Aid',
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Disbursement Schedule'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Municipal Notice Header
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF0D5C75).withOpacity(0.08),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                    color: const Color(0xFF0D5C75).withOpacity(0.2)),
              ),
              child: Row(
                children: [
                  const Icon(Icons.calendar_month,
                      color: Color(0xFF0D5C75), size: 28),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          'Office of Barangay Affairs Official Payout Dates',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF0D5C75),
                          ),
                        ),
                        SizedBox(height: 2),
                        Text(
                          'Municipality of Quezon, Bukidnon • Bringing aid directly to your barangay centers.',
                          style: TextStyle(fontSize: 11, color: Color(0xFF475569)),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            const Text(
              'Scheduled Payouts by Cluster:',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            ...schedules.map((item) {
              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.location_on,
                              size: 18, color: Color(0xFF0D5C75)),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              'Brgy. ${item['barangay']}',
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 3),
                            decoration: BoxDecoration(
                              color: const Color(0xFFDCFCE7),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              item['status']!,
                              style: const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF15803D),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Category: ${item['category']}',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: Colors.grey[700],
                        ),
                      ),
                      const Divider(height: 18),
                      Wrap(
                        spacing: 14,
                        runSpacing: 6,
                        children: [
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(Icons.event,
                                  size: 15, color: Colors.grey),
                              const SizedBox(width: 6),
                              Text(
                                item['date']!,
                                style: const TextStyle(
                                    fontSize: 13, fontWeight: FontWeight.w600),
                              ),
                            ],
                          ),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(Icons.access_time,
                                  size: 15, color: Colors.grey),
                              const SizedBox(width: 6),
                              Text(
                                item['time']!,
                                style: const TextStyle(fontSize: 13),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          const Icon(Icons.stadium_outlined,
                              size: 15, color: Colors.grey),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              'Venue: ${item['venue']}',
                              style: TextStyle(
                                  fontSize: 12, color: Colors.grey[700]),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            }),
            const SizedBox(height: 16),

            // Requirements Reminder
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFFFEF3C7),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFFF59E0B)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'Pahinumdom sa Pagkuha (Requirements to Bring):',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFB45309),
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    '1. Orihinal nga Balidong Government ID\n2. Bag-ong Cedula (Community Tax Certificate)\n3. eTulong Reference Number o Digital Claim Stub\n4. Kon representasyon, authorization letter ug ID sa representante.',
                    style: TextStyle(
                      fontSize: 11,
                      color: Color(0xFF78350F),
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
