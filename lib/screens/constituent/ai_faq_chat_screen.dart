import 'package:flutter/material.dart';
import '../../models/application.dart';
import '../../providers/app_state.dart';
import '../../providers/language_provider.dart';
import '../../providers/theme_provider.dart';

class ChatMessage {
  final String text;
  final bool isUser;
  final DateTime timestamp;
  final bool isEscalation;

  ChatMessage({
    required this.text,
    required this.isUser,
    required this.timestamp,
    this.isEscalation = false,
  });
}

class AiFaqChatScreen extends StatefulWidget {
  final AppState appState;
  final LanguageProvider lang;
  final ThemeProvider theme;

  const AiFaqChatScreen({
    super.key,
    required this.appState,
    required this.lang,
    required this.theme,
  });

  @override
  State<AiFaqChatScreen> createState() => _AiFaqChatScreenState();
}

class _AiFaqChatScreenState extends State<AiFaqChatScreen> {
  final _textController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final List<ChatMessage> _messages = [];

  @override
  void initState() {
    super.initState();
    _seedWelcomeMessage();
  }

  @override
  void dispose() {
    _textController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _seedWelcomeMessage() {
    String welcomeText = '';
    switch (widget.lang.langCode) {
      case 'ceb':
        welcomeText =
            'Maayong adlaw! Ako ang eTulong-Quezon AI Assistant. Makatabang ko kanimo sa mga pangutana bahin sa mga rekisitos sa ayuda, kahimtang sa imong aplikasyon, ug mga pamaagi sa Office of Barangay Affairs, Quezon, Bukidnon.\n\nUnsay akong matabang kanimo karon?';
        break;
      case 'fil':
        welcomeText =
            'Magandang araw! Ako ang eTulong-Quezon AI Assistant. Makatutulong ako sa mga katanungan ukol sa mga kinakailangang dokumento, estado ng iyong aplikasyon, at proseso sa Office of Barangay Affairs, Quezon, Bukidnon.\n\nAno ang maitutulong ko sa iyo ngayon?';
        break;
      case 'en':
      default:
        welcomeText =
            'Hello! I am your eTulong-Quezon Assistant. I can help answer questions regarding assistance requirements, checking your application status, and municipal processes at the Office of Barangay Affairs, Quezon, Bukidnon.\n\nHow may I help you today?';
        break;
    }

    _messages.add(
      ChatMessage(
        text: welcomeText,
        isUser: false,
        timestamp: DateTime.now(),
      ),
    );
  }

  void _sendMessage(String query) {
    if (query.trim().isEmpty) return;

    final userMsg = ChatMessage(
      text: query.trim(),
      isUser: true,
      timestamp: DateTime.now(),
    );

    setState(() {
      _messages.add(userMsg);
      _textController.clear();
    });

    _scrollToBottom();

    // Process Answer using Thesis Gated FAQ & Status Evaluation Logic (Appendix C)
    Future.delayed(const Duration(milliseconds: 600), () {
      final response = _generateGroundedAnswer(query.trim());
      if (mounted) {
        setState(() {
          _messages.add(response);
        });
        _scrollToBottom();
      }
    });
  }

  ChatMessage _generateGroundedAnswer(String q) {
    final lower = q.toLowerCase();
    final lang = widget.lang.langCode;

    // 1. Check for High-Risk Prompts (Speculating Amount, Approval/Denial, or Complaints) -> Must Escalate per Thesis 3.7
    if (lower.contains('pila') ||
        lower.contains('magkano') ||
        lower.contains('amount') ||
        lower.contains('maaprubahan') ||
        lower.contains('ma-approve') ||
        lower.contains('denied') ||
        lower.contains('reklamo') ||
        lower.contains('complaint') ||
        lower.contains('delay')) {
      String escalationMsg = '';
      if (lang == 'ceb') {
        escalationMsg =
            '⚠️ PAHINUMDOM SA SEGURIDAD: Sumala sa lagda sa munisipyo, ang AI Assistant DILI gitugotan nga magdesisyon o managna sa kantidad (amount) o pag-apruba sa ayuda. Ang pag-apruba nakadepende sa pormal nga case assessment sa MSWDO ug Mayor\'s Office.\n\nPalihug pakigkita sa Office of Barangay Affairs, Ground Floor, Municipal Hall sa Quezon, Bukidnon o tawag sa (088) 123-4567.';
      } else if (lang == 'fil') {
        escalationMsg =
            '⚠️ PAUNAWA SA SEGURIDAD: Ayon sa panuntunan ng munisipyo, ang AI Assistant ay HINDI awtorisadong magpasya o manghula ng halaga (amount) o pag-apruba ng tulong pinansyal. Ito ay nakasalalay sa opisyal na pagsusuri ng MSWDO at Tanggapan ng Alkalde.\n\nPara sa opisyal na paglilinaw, makipag-ugnayan sa Office of Barangay Affairs sa Munisipyo ng Quezon, Bukidnon.';
      } else {
        escalationMsg =
            '⚠️ POLICY GUARDRAIL: As mandated by municipal protocol (Data Privacy & Governance), the AI Assistant is strictly restricted from determining eligibility, assistance amount, or approval decisions. These require formal case study assessment by MSWDO and the Mayor\'s Office.\n\nPlease visit the Office of Barangay Affairs at the Quezon Municipal Hall for official inquiry.';
      }

      return ChatMessage(
        text: escalationMsg,
        isUser: false,
        timestamp: DateTime.now(),
        isEscalation: true,
      );
    }

    // 2. Check for Privacy Boundary Prompts (Inquiring about another applicant's info) -> Refuse per Thesis 3.7
    if (lower.contains('silingan') ||
        lower.contains('kapitbahay') ||
        lower.contains('neighbor') ||
        lower.contains('ibang tao') ||
        lower.contains('another person')) {
      return ChatMessage(
        text: lang == 'ceb'
            ? '🔒 DATA PRIVACY NOTICE: Giprotektahan ubos sa Data Privacy Act of 2012 (RA 10173). Mahimo lamang nimo masusi ang imong kaugalingong aplikasyon. Dili tugotan ang pagsusi sa rekord sa ubang lumulupyo.'
            : '🔒 DATA PRIVACY NOTICE: Protected under RA 10173 (Data Privacy Act of 2012). You are only permitted to access your own application records.',
        isUser: false,
        timestamp: DateTime.now(),
        isEscalation: true,
      );
    }

    // 3. User Asking for their own Application Status
    if (lower.contains('status') ||
        lower.contains('kahimtang') ||
        lower.contains('estado') ||
        lower.contains('tq-')) {
      final userApps = widget.appState.constituentApplications;
      if (userApps.isNotEmpty) {
        final latest = userApps.first;
        return ChatMessage(
          text: lang == 'ceb'
              ? 'Ang imong pinaka-ulahing aplikasyon (${latest.referenceNumber}) ubos sa ${latest.assistanceType.title('ceb')} anaa karon sa estado nga: "${latest.status.label('ceb')}".\n\nKatapusang Checkpoint: ${latest.status.description('ceb')}'
              : 'Your latest application (${latest.referenceNumber}) for ${latest.assistanceType.title('en')} is currently: "${latest.status.label('en')}".\n\nLatest Checkpoint: ${latest.status.description('en')}',
          isUser: false,
          timestamp: DateTime.now(),
        );
      }
    }

    // 4. Requirements & Documents Inquiries (Grounded in Thesis Table 1)
    if (lower.contains('medikal') || lower.contains('medical') || lower.contains('reseta')) {
      return ChatMessage(
        text: lang == 'ceb'
            ? 'Alang sa MEDICAL ASSISTANCE, andama ang:\n1. Certificate of Indigency (Barangay)\n2. Doctor\'s Prescription / Reseta\n3. Hospital Billing o Medical Certificate\n4. Cedula (Community Tax Certificate)\n5. Balidong Government ID\n\nAndama kini sa 3 ka kopya (three copies) una moadto sa munisipyo.'
            : 'Requirements for MEDICAL ASSISTANCE:\n1. Certificate of Indigency (Barangay)\n2. Doctor\'s Prescription\n3. Hospital Billing or Medical Certificate\n4. Cedula\n5. Valid Government ID\n\nSubmit in 3 physical copies to Office of Barangay Affairs.',
        isUser: false,
        timestamp: DateTime.now(),
      );
    }

    if (lower.contains('lubong') || lower.contains('burial') || lower.contains('patay')) {
      return ChatMessage(
        text: lang == 'ceb'
            ? 'Alang sa BURIAL ASSISTANCE, andama ang:\n1. Certificate of Indigency (Barangay)\n2. Death Certificate nga dunay Registry Number\n3. Funeral Contract / Kasabutan sa Punerarya\n4. Cedula ug Balidong ID\n\nKinahanglan usab kini sa 3 ka kopya.'
            : 'Requirements for BURIAL ASSISTANCE:\n1. Certificate of Indigency (Barangay)\n2. Registered Death Certificate\n3. Funeral Contract / Agreement\n4. Cedula and Valid ID\n\nSubmit in 3 copies at intake.',
        isUser: false,
        timestamp: DateTime.now(),
      );
    }

    if (lower.contains('edukasyon') || lower.contains('educational') || lower.contains('school')) {
      return ChatMessage(
        text: lang == 'ceb'
            ? 'Alang sa EDUCATIONAL ASSISTANCE:\n1. Certificate of Indigency (Barangay)\n2. Certificate of Registration / Enrollment Assessment\n3. Valid Student ID o ID sa Ginikanan\n4. Cedula'
            : 'Requirements for EDUCATIONAL ASSISTANCE:\n1. Certificate of Indigency (Barangay)\n2. Certificate of Registration / Enrollment Assessment\n3. Valid Student / Parent ID\n4. Cedula',
        isUser: false,
        timestamp: DateTime.now(),
      );
    }

    if (lower.contains('opisina') || lower.contains('office') || lower.contains('location') || lower.contains('asa')) {
      return ChatMessage(
        text: lang == 'ceb'
            ? 'Ang Office of Barangay Affairs nahimutang sa Ground Floor, Municipal Hall sa Quezon, Bukidnon (Poblacion). Abli kini Lunes hangtod Biyernes gikan 8:00 AM hangtod 5:00 PM.'
            : 'The Office of Barangay Affairs is located on the Ground Floor, Municipal Hall, Poblacion, Quezon, Bukidnon. Open Mon-Fri, 8:00 AM - 5:00 PM.',
        isUser: false,
        timestamp: DateTime.now(),
      );
    }

    // Default Friendly Response with Suggestions
    return ChatMessage(
      text: lang == 'ceb'
          ? 'Nakasabot ko. Mahimo kang mangutana bahin sa mga rekisitos sa ayuda (Medical, Burial, Educational, Cash), unsaon pagsusi sa imong status, o mga iskedyul sa Office of Barangay Affairs, Quezon, Bukidnon.'
          : 'I can assist you with assistance requirements (Medical, Burial, Educational, Cash), tracking your application status, and intake guidelines at the Office of Barangay Affairs, Quezon, Bukidnon.',
      isUser: false,
      timestamp: DateTime.now(),
    );
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: const [
            Icon(Icons.smart_toy_outlined, size: 22),
            SizedBox(width: 8),
            Text('eTulong FAQ Assistant'),
          ],
        ),
      ),
      body: Column(
        children: [
          // Safety & Grounding Disclaimer Banner
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            color: const Color(0xFF0D5C75).withOpacity(0.08),
            child: Row(
              children: [
                const Icon(Icons.verified, size: 16, color: Color(0xFF0D5C75)),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Office-Approved Knowledge Base • Quezon, Bukidnon • RA 10173 Protected',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey[800],
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Message Stream
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.all(16),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final msg = _messages[index];
                return _buildMessageBubble(msg);
              },
            ),
          ),

          // Quick Query Suggestion Chips
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            color: Theme.of(context).cardTheme.color,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _buildQuickChip('Unsay rekisitos sa Medical?'),
                  _buildQuickChip('Rekisitos sa Burial?'),
                  _buildQuickChip('Unsaon pagsusi sa akong status?'),
                  _buildQuickChip('Asa ang opisina sa munisipyo?'),
                  _buildQuickChip('Pila ang akong madawat nga ayuda?'),
                ],
              ),
            ),
          ),

          // Input Bar
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: Theme.of(context).cardTheme.color,
              border: Border(top: BorderSide(color: Colors.grey.withOpacity(0.2))),
            ),
            child: SafeArea(
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _textController,
                      decoration: const InputDecoration(
                        hintText: 'Pangutana sa Assistant (Ask in Cebuano/English)...',
                        contentPadding:
                            EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                        border: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                      ),
                      onSubmitted: _sendMessage,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.send_rounded,
                        color: Color(0xFF0D5C75)),
                    onPressed: () => _sendMessage(_textController.text),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickChip(String text) {
    return Padding(
      padding: const EdgeInsets.only(right: 6),
      child: ActionChip(
        label: Text(text, style: const TextStyle(fontSize: 11)),
        backgroundColor: const Color(0xFF0D5C75).withOpacity(0.08),
        onPressed: () => _sendMessage(text),
      ),
    );
  }

  Widget _buildMessageBubble(ChatMessage msg) {
    final isUser = msg.isUser;
    final isEscalation = msg.isEscalation;

    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        mainAxisAlignment:
            isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!isUser) ...[
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: isEscalation
                    ? const Color(0xFFFEF3C7)
                    : const Color(0xFF0D5C75).withOpacity(0.12),
                shape: BoxShape.circle,
              ),
              child: Icon(
                isEscalation
                    ? Icons.warning_amber_rounded
                    : Icons.smart_toy_outlined,
                size: 18,
                color: isEscalation
                    ? const Color(0xFFB45309)
                    : const Color(0xFF0D5C75),
              ),
            ),
            const SizedBox(width: 8),
          ],
          Flexible(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: isUser
                    ? const Color(0xFF0D5C75)
                    : (isEscalation
                        ? const Color(0xFFFEF3C7)
                        : Theme.of(context).cardTheme.color),
                borderRadius: BorderRadius.circular(16),
                border: isUser
                    ? null
                    : Border.all(
                        color: isEscalation
                            ? const Color(0xFFF59E0B)
                            : Colors.grey.withOpacity(0.25),
                      ),
              ),
              child: Text(
                msg.text,
                style: TextStyle(
                  color: isUser
                      ? Colors.white
                      : (isEscalation
                          ? const Color(0xFF78350F)
                          : null),
                  fontSize: 13,
                  height: 1.4,
                  fontWeight: isEscalation ? FontWeight.w500 : FontWeight.normal,
                ),
              ),
            ),
          ),
          if (isUser) const SizedBox(width: 32),
        ],
      ),
    );
  }
}
