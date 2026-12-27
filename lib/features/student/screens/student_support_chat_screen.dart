import 'dart:async';
import 'dart:io';
import 'dart:convert';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';
import '../../../core/services/language_service.dart';
import '../../../core/services/gemini_ai_service.dart';
import '../../../core/services/cloudflare_storage_service.dart';
import '../../../core/utils/app_media_picker.dart';

class SupportMessage {
  final String id;
  final String? senderId;
  final String messageText;
  final String? attachmentUrl;
  final String createdAt;

  SupportMessage({
    required this.id,
    this.senderId,
    required this.messageText,
    this.attachmentUrl,
    required this.createdAt,
  });

  factory SupportMessage.fromJson(Map<String, dynamic> json) {
    return SupportMessage(
      id: json['id'].toString(),
      senderId: json['sender_id']?.toString(),
      messageText: json['message_text'] ?? '',
      attachmentUrl: json['attachment_url'],
      createdAt: json['created_at'] ?? DateTime.now().toIso8601String(),
    );
  }
}

class StudentSupportChatScreen extends StatefulWidget {
  final String ticketId;
  final String ticketSubject;
  final String initialStatus;
  final String requesterRole;

  const StudentSupportChatScreen({
    super.key,
    required this.ticketId,
    required this.ticketSubject,
    required this.initialStatus,
    this.requesterRole = 'student',
  });

  @override
  State<StudentSupportChatScreen> createState() =>
      _StudentSupportChatScreenState();
}

class _StudentSupportChatScreenState extends State<StudentSupportChatScreen> {
  final supabase = Supabase.instance.client;
  final GeminiAiService _aiService = GeminiAiService();

  List<SupportMessage> messages = [];
  bool isLoading = true;
  bool isTyping = false;
  bool isUploading = false;
  String currentStatus = "open";
  Timer? _pollingTimer;
  String myUserId = "";

  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  final String telegramBotToken =
      dotenv.env['NEXT_PUBLIC_TELEGRAM_BOT_TOKEN2'] ??
      "8994358206:AAHUpoHpMpqdnTxA_J30-xMipDg4l0vhBV8";
  final String telegramChatId =
      dotenv.env['NEXT_PUBLIC_TELEGRAM_CHAT_ID2'] ?? "5195615040";

  // پالت رنگی مرجع Coursee Figma
  static const Color brandPrimary = Color(0xFF6C5CE7);
  static const Color deepPink = Color(0xFF6C5CE7);
  static const Color backgroundLight = Color(0xFFF8F9FE);
  static const Color surfaceWhite = Color(0xFFFFFFFF);
  static const Color textDark = Color(0xFF1E293B);
  static const Color textGrey = Color(0xFF64748B);
  static const Color cardBorder = Color(0xFFE2E8F0);

  // استایل پیام کاربر
  static const Color userBubbleBorder = Color(0xFF5A4BD1);
  static const Color userBubbleBg = Color(0xFF6C5CE7);

  // استایل پیام هوش مصنوعی / پشتیبان
  static const Color aiBubbleBg = Color(0xFFFFFFFF);
  static const Color aiBubbleBorder = Color(0xFFE2E8F0);
  static const Color aiTextDark = Color(0xFF1E293B);

  // استایل پیام پشتیبان انسانی
  static const Color adminBubbleBg = Color(0xFFF1F5F9);
  static const Color adminBubbleBorder = Color(0xFFCBD5E1);
  static const Color adminTextDark = Color(0xFF1E293B);

  @override
  void initState() {
    super.initState();
    currentStatus = widget.initialStatus;
    myUserId = supabase.auth.currentUser?.id ?? '';
    _fetchMessages();
    _startPolling();
  }

  @override
  void dispose() {
    _pollingTimer?.cancel();
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _startPolling() {
    _pollingTimer = Timer.periodic(const Duration(seconds: 3), (timer) {
      _fetchMessages(isSilent: true);
    });
  }

  void _scrollToBottom() {
    if (_scrollController.hasClients) {
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
  }

  Future<void> _fetchMessages({bool isSilent = false}) async {
    if (!isSilent) setState(() => isLoading = true);

    try {
      final messagesData = await supabase
          .from("ticket_messages")
          .select("*")
          .eq("ticket_id", widget.ticketId)
          .order("created_at", ascending: true);

      final List<SupportMessage> fetched = (messagesData as List)
          .map((m) => SupportMessage.fromJson(m))
          .toList();

      final ticketData = await supabase
          .from("tickets")
          .select("status")
          .eq("id", widget.ticketId)
          .maybeSingle();

      if (mounted) {
        setState(() {
          if (messages.length != fetched.length && isSilent) {
            messages = fetched;
            Future.delayed(const Duration(milliseconds: 100), _scrollToBottom);
          } else if (!isSilent) {
            messages = fetched;
          }

          if (ticketData != null && ticketData['status'] != null) {
            if (currentStatus != 'escalated' ||
                ticketData['status'] == 'closed') {
              currentStatus = ticketData['status'];
            }
          }
          isLoading = false;
        });
        if (!isSilent) {
          Future.delayed(const Duration(milliseconds: 100), _scrollToBottom);
        }
      }
    } catch (e) {
      debugPrint("Error fetching messages: $e");
      if (mounted) setState(() => isLoading = false);
    }
  }

  Future<void> _handleAttachFile() async {
    try {
      final file = await AppMediaPicker.instance.pickDocumentOrMedia(
        allowedExtensions: ['jpg', 'jpeg', 'png', 'pdf', 'doc', 'docx'],
      );

      if (file == null) return;

      setState(() => isUploading = true);

      final fileName =
          '${DateTime.now().millisecondsSinceEpoch}_${file.path.split(Platform.pathSeparator).last}';
      final filePath = 'tickets/${widget.ticketId}/$fileName';

      final publicUrl = await CloudflareStorageService.instance.upload(
        bucket: 'support',
        path: filePath,
        file: file,
      );

      await supabase.from("ticket_messages").insert({
        'ticket_id': widget.ticketId,
        'sender_id': myUserId,
        'message_text': '📎 File attached',
        'attachment_url': publicUrl,
      });

      await _fetchMessages(isSilent: true);
    } catch (e) {
      debugPrint('Upload error: $e');
      _showPremiumNotification(
        'Failed to upload file. Please try again.',
        isError: true,
      );
    } finally {
      if (mounted) setState(() => isUploading = false);
      _scrollToBottom();
    }
  }

  Future<void> _sendEscalationAlertToTelegram(
    String userMsg,
    String aiResponse,
  ) async {
    final user = supabase.auth.currentUser;
    final userId = user?.id ?? 'Unknown';
    final userEmail = user?.email ?? 'Unknown';

    final bool isTeacher = widget.requesterRole == 'teacher';
    final String roleLabel = isTeacher ? 'Teacher (استاد)' : 'Student (دانشجو)';

    final telegramText =
        '''
⚠️ <b>RED SUPPORT ALERT: Human Handoff Requested</b>

👤 <b>User Info:</b>
👉 <b>Role:</b> $roleLabel
👉 <b>Email:</b> ${userEmail.replaceAll('<', '&lt;').replaceAll('>', '&gt;')}
👉 <b>User ID:</b> <code>$userId</code>
📌 <b>Ticket Subject:</b> ${widget.ticketSubject.replaceAll('<', '&lt;').replaceAll('>', '&gt;')}
🔗 <b>Ticket ID:</b> <code>${widget.ticketId}</code>

💬 <b>Last Query:</b>
"${userMsg.replaceAll('<', '&lt;').replaceAll('>', '&gt;')}"

🤖 <b>System Message:</b>
"${aiResponse.replaceAll('<', '&lt;').replaceAll('>', '&gt;')}"

<i>Please open the Admin Support Terminal to reply immediately.</i>
''';

    try {
      await http.post(
        Uri.parse("https://api.telegram.org/bot$telegramBotToken/sendMessage"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "chat_id": telegramChatId,
          "text": telegramText,
          "parse_mode": "HTML",
        }),
      );
    } catch (err) {
      debugPrint("Telegram Escalation alert delivery failed: $err");
    }
  }

  Future<void> _startNewRequest() async {
    final user = supabase.auth.currentUser;
    if (user == null) return;
    try {
      final newTicket = await supabase
          .from("tickets")
          .insert({
            'student_id': user.id,
            'subject': 'General Live Support',
            'department': 'Technical',
            'status': 'open',
          })
          .select()
          .single();

      await supabase.from("ticket_messages").insert({
        'ticket_id': newTicket['id'],
        'sender_id': null,
        'message_text':
            'Hello! Welcome to Safi Academy Support. How can I help you today?',
      });

      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => StudentSupportChatScreen(
            ticketId: newTicket['id'].toString(),
            ticketSubject: newTicket['subject'].toString(),
            initialStatus: 'open',
            requesterRole: widget.requesterRole,
          ),
        ),
      );
    } catch (e) {
      debugPrint("Error starting new request: $e");
    }
  }

  bool get _isHumanAgentJoined => messages.any(
        (m) =>
            m.senderId != null &&
            m.senderId!.isNotEmpty &&
            m.senderId != myUserId &&
            m.senderId != 'ai',
      );

  bool get _isAiPaused =>
      currentStatus == 'escalated' ||
      currentStatus == 'in_progress' ||
      currentStatus == 'closed' ||
      _isHumanAgentJoined;

  Future<void> _requestHumanAgent({String? reason}) async {
    if (_isAiPaused) return;
    setState(() => currentStatus = 'escalated');
    try {
      await supabase
          .from("tickets")
          .update({'status': 'escalated'})
          .eq("id", widget.ticketId);

      await _sendEscalationAlertToTelegram(
        reason ?? "Student tapped 'Talk to Human Agent'",
        "Human support agent requested. Safi AI paused.",
      );

      await supabase.from("ticket_messages").insert({
        'ticket_id': widget.ticketId,
        'sender_id': null,
        'message_text':
            'Your request has been forwarded to a human support agent. Safi AI is now paused and an agent will join shortly.',
      });

      await _fetchMessages(isSilent: true);
    } catch (e) {
      debugPrint("Escalation error: $e");
    }
  }

  Future<void> _handleSendMessage() async {
    final text = _messageController.text.trim();
    if (text.isEmpty || isTyping || isUploading) return;

    _messageController.clear();

    final tempMsgId = "temp-${DateTime.now().millisecondsSinceEpoch}";
    setState(() {
      messages.add(
        SupportMessage(
          id: tempMsgId,
          senderId: myUserId,
          messageText: text,
          createdAt: DateTime.now().toIso8601String(),
        ),
      );
      isTyping = true;
    });
    Future.delayed(const Duration(milliseconds: 50), _scrollToBottom);

    try {
      await supabase.from("ticket_messages").insert({
        'ticket_id': widget.ticketId,
        'sender_id': myUserId,
        'message_text': text,
      });

      await _fetchMessages(isSilent: true);

      if (!_isAiPaused) {
        final lowerText = text.toLowerCase();
        final bool isEscalationRequested =
            lowerText.contains("refund") ||
            lowerText.contains("money") ||
            lowerText.contains("payment") ||
            lowerText.contains("stripe") ||
            lowerText.contains("support") ||
            lowerText.contains("پشتیبان") ||
            lowerText.contains("پول") ||
            lowerText.contains("پرداخت") ||
            lowerText.contains("انسان") ||
            lowerText.contains("اپراتور") ||
            lowerText.contains("مشاور") ||
            lowerText.contains("ادمین") ||
            lowerText.contains("مدیر") ||
            lowerText.contains("رئیس") ||
            lowerText.contains("advisor") ||
            lowerText.contains("admin") ||
            lowerText.contains("agent") ||
            lowerText.contains("human") ||
            lowerText.contains("وصل کو") ||
            lowerText.contains("وصل کن");

        if (isEscalationRequested) {
          await _requestHumanAgent(reason: text);
          return;
        }

        final List<Map<String, String>> history = messages
            .map(
              (m) => {
                "role": m.senderId == myUserId ? "user" : "model",
                "content": m.messageText,
              },
            )
            .toList();

        final String supportSystemPrompt = """
You are the Official AI Support Assistant for Safi Academy. Be polite, friendly, and brief.
Answer in the exact language the user prompts. Strictly answer queries related to Safi Academy support.
""";

        final contextData = await _aiService.fetchStudentContext(myUserId);
        final finalPrompt =
            "$supportSystemPrompt\n\nStudent Name: ${contextData.studentName}\nEnrolled Courses: ${contextData.enrolledCourses.join(", ")}\n\nQuery: $text";

        String aiResponse = await _aiService.generateResponse(
          studentId: myUserId,
          userPrompt: finalPrompt,
          conversationHistory: history,
        );

        final lowerAi = aiResponse.toLowerCase();
        if (lowerAi.contains("human support") ||
            lowerAi.contains("representative") ||
            lowerAi.contains("advisors") ||
            lowerAi.contains("پشتیبان انسانی") ||
            lowerAi.contains("مشاوران") ||
            lowerAi.contains("ادمین") ||
            lowerAi.contains("اپراتور")) {
          await _requestHumanAgent(reason: text);
          return;
        }

        await supabase.from("ticket_messages").insert({
          'ticket_id': widget.ticketId,
          'sender_id': null,
          'message_text': aiResponse,
        });

        await _fetchMessages(isSilent: true);
      }
    } catch (e) {
      debugPrint("Error sending support message: $e");
      if (mounted) {
        _showPremiumNotification(
          "Connection issue. Unable to send message.",
          isError: true,
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          messages.removeWhere((m) => m.id == tempMsgId);
          isTyping = false;
        });
        _scrollToBottom();
      }
    }
  }

  void _showPremiumNotification(String message, {bool isError = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.only(bottom: 20, left: 16, right: 16),
        content: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: isError
                    ? Colors.redAccent.withOpacity(0.85)
                    : Colors.green.withOpacity(0.85),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: (isError ? Colors.red : Colors.green).withOpacity(0.3),
                  width: 1.5,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Icon(
                    isError
                        ? Icons.error_outline_rounded
                        : Icons.check_circle_outline_rounded,
                    color: Colors.white,
                    size: 24,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      message,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAttachmentPreview(String url, bool isMe) {
    final lowerUrl = url.toLowerCase();
    final isImage =
        lowerUrl.endsWith('.jpg') ||
        lowerUrl.endsWith('.jpeg') ||
        lowerUrl.endsWith('.png') ||
        lowerUrl.endsWith('.gif') ||
        lowerUrl.endsWith('.webp');

    if (isImage) {
      return Container(
        margin: const EdgeInsets.only(top: 8),
        constraints: const BoxConstraints(maxHeight: 200),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isMe ? userBubbleBorder : aiBubbleBorder,
            width: 1,
          ),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.network(url, fit: BoxFit.cover),
        ),
      );
    } else {
      return Container(
        margin: const EdgeInsets.only(top: 8),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: isMe
              ? brandPrimary.withOpacity(0.15)
              : Colors.purple.shade50.withOpacity(0.5),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isMe ? userBubbleBorder : aiBubbleBorder,
            width: 1,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.insert_drive_file_rounded,
              color: isMe ? brandPrimary : aiTextDark,
              size: 24,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                context.l10n.documentAttached,
                style: TextStyle(
                  color: isMe ? textDark : aiTextDark,
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(width: 8),
            Icon(
              Icons.download_rounded,
              color: textGrey.withOpacity(0.6),
              size: 18,
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isTablet = screenWidth >= 750;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(color: backgroundLight),
        child: SafeArea(
          bottom: false,
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1000),
              child: Column(
                children: [
                  // ================= Header (Glassmorphism) =================
              ClipRRect(
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      color: surfaceWhite.withOpacity(0.85),
                      border: Border(
                        bottom: BorderSide(
                          color: Colors.grey.withOpacity(0.15),
                          width: 1,
                        ),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.03),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        IconButton(
                          icon: const Icon(
                            Icons.arrow_back_ios_new_rounded,
                            color: textDark,
                            size: 18,
                          ),
                          onPressed: () => Navigator.pop(context),
                        ),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                widget.ticketSubject,
                                style: const TextStyle(
                                  color: textDark,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w900,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 2),
                              Row(
                                children: [
                                  Container(
                                    width: 8,
                                    height: 8,
                                    decoration: BoxDecoration(
                                      color: _isHumanAgentJoined
                                          ? const Color(0xFF10B981)
                                          : currentStatus == 'escalated'
                                          ? Colors.orange
                                          : currentStatus == 'closed'
                                          ? Colors.red
                                          : const Color(0xFF10B981),
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                  const SizedBox(width: 6),
                                  Text(
                                    _isHumanAgentJoined
                                        ? 'Human Agent Active'
                                        : currentStatus == 'escalated'
                                        ? 'Waiting for Human Agent'
                                        : currentStatus == 'closed'
                                        ? 'Ticket Closed'
                                        : 'Safi AI Active',
                                    style: TextStyle(
                                      color: _isHumanAgentJoined
                                          ? const Color(0xFF059669)
                                          : currentStatus == 'escalated'
                                          ? Colors.orange.shade700
                                          : currentStatus == 'closed'
                                          ? Colors.red.shade700
                                          : const Color(0xFF059669),
                                      fontSize: 11,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        if (!_isAiPaused)
                          GestureDetector(
                            onTap: () => _requestHumanAgent(),
                            child: Container(
                              margin: const EdgeInsets.only(right: 6),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 8,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xFFEEF2FF),
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                  color: brandPrimary.withValues(alpha: 0.3),
                                ),
                              ),
                              child: const Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    Icons.support_agent_rounded,
                                    color: brandPrimary,
                                    size: 14,
                                  ),
                                  SizedBox(width: 4),
                                  Text(
                                    'Human',
                                    style: TextStyle(
                                      color: brandPrimary,
                                      fontSize: 10,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        // ================= New Chat Button =================
                        GestureDetector(
                          onTap: _startNewRequest,
                          child: Container(
                            margin: const EdgeInsets.only(right: 12),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [brandPrimary, deepPink],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              borderRadius: BorderRadius.circular(20),
                              boxShadow: [
                                BoxShadow(
                                  color: deepPink.withOpacity(0.3),
                                  blurRadius: 10,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: Row(
                              children: [
                                const Icon(
                                  Icons.flash_on_rounded,
                                  color: Colors.white,
                                  size: 14,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  context.l10n.newChat,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 10,
                                    fontWeight: FontWeight.w900,
                                    letterSpacing: 0.5,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // ================= Chat Body =================
              Expanded(
                child: isLoading
                    ? const Center(
                        child: CircularProgressIndicator(
                          color: brandPrimary,
                          strokeWidth: 2.5,
                        ),
                      )
                    : messages.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(24),
                              decoration: BoxDecoration(
                                color: brandPrimary.withOpacity(0.1),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.forum_rounded,
                                color: brandPrimary,
                                size: 40,
                              ),
                            ),
                            const SizedBox(height: 16),
                            const Text(
                              "Live Support Initiated",
                              style: TextStyle(
                                color: textDark,
                                fontWeight: FontWeight.w900,
                                fontSize: 16,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              "Feel free to ask about \"${widget.ticketSubject}\"",
                              style: const TextStyle(
                                color: textGrey,
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      )
                    : ListView.builder(
                        controller: _scrollController,
                        padding: const EdgeInsets.only(
                          left: 16,
                          right: 16,
                          top: 16,
                          bottom: 40,
                        ),
                        physics: const BouncingScrollPhysics(),
                        itemCount: messages.length,
                        itemBuilder: (context, index) {
                          final msg = messages[index];

                          final bool isMe = msg.senderId == myUserId;
                          final bool isAi =
                              msg.senderId == null ||
                              msg.senderId!.isEmpty ||
                              msg.senderId == 'ai';

                          Color bubbleBgColor;
                          Color bubbleBorderColor;
                          Color textColor;
                          Widget? senderHeader;

                          if (isMe) {
                            bubbleBgColor = userBubbleBg;
                            bubbleBorderColor = userBubbleBorder;
                            textColor = Colors.white;
                            senderHeader = Padding(
                              padding: const EdgeInsets.only(bottom: 6),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(
                                    Icons.person_rounded,
                                    size: 14,
                                    color: Colors.white70,
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    widget.requesterRole == 'teacher'
                                        ? "You (Teacher)"
                                        : "You",
                                    style: const TextStyle(
                                      color: Colors.white70,
                                      fontSize: 10,
                                      fontWeight: FontWeight.w900,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          } else if (isAi) {
                            bubbleBgColor = aiBubbleBg;
                            bubbleBorderColor = aiBubbleBorder;
                            textColor = aiTextDark;
                            senderHeader = Padding(
                              padding: const EdgeInsets.only(bottom: 6),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: const [
                                  Icon(
                                    Icons.smart_toy_rounded,
                                    size: 14,
                                    color: aiTextDark,
                                  ),
                                  SizedBox(width: 4),
                                  Text(
                                    "Safi AI 🤖",
                                    style: TextStyle(
                                      color: aiTextDark,
                                      fontSize: 10,
                                      fontWeight: FontWeight.w900,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          } else {
                            bubbleBgColor = adminBubbleBg;
                            bubbleBorderColor = adminBubbleBorder;
                            textColor = adminTextDark;
                            senderHeader = Padding(
                              padding: const EdgeInsets.only(bottom: 6),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: const [
                                  Icon(
                                    Icons.support_agent_rounded,
                                    size: 14,
                                    color: adminTextDark,
                                  ),
                                  SizedBox(width: 4),
                                  Text(
                                    "Support Agent 🧑‍💻",
                                    style: TextStyle(
                                      color: adminTextDark,
                                      fontSize: 10,
                                      fontWeight: FontWeight.w900,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }

                          final bool isRtlMsg = msg.messageText.contains(
                            RegExp(r'[\u0600-\u06FF]'),
                          );

                          return Align(
                            alignment: isMe
                                ? Alignment.centerRight
                                : Alignment.centerLeft,
                            child: Container(
                              margin: const EdgeInsets.symmetric(vertical: 6),
                              padding: const EdgeInsets.all(14),
                              constraints: BoxConstraints(
                                maxWidth:
                                    isTablet ? 650 : screenWidth * 0.78,
                              ),
                              decoration: BoxDecoration(
                                color: bubbleBgColor,
                                borderRadius: BorderRadius.circular(20)
                                    .copyWith(
                                      bottomRight: isMe
                                          ? const Radius.circular(4)
                                          : const Radius.circular(20),
                                      bottomLeft: !isMe
                                          ? const Radius.circular(4)
                                          : const Radius.circular(20),
                                    ),
                                border: Border.all(
                                  color: bubbleBorderColor,
                                  width: 1.5,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withValues(alpha: 0.02),
                                    blurRadius: 5,
                                    offset: const Offset(0, 2),
                                  ),
                                ],
                              ),
                              child: Column(
                                crossAxisAlignment: isRtlMsg
                                    ? CrossAxisAlignment.end
                                    : CrossAxisAlignment.start,
                                children: [
                                  senderHeader,
                                  Text(
                                    msg.messageText,
                                    textDirection: isRtlMsg
                                        ? TextDirection.rtl
                                        : TextDirection.ltr,
                                    textAlign: isRtlMsg
                                        ? TextAlign.right
                                        : TextAlign.left,
                                    style: TextStyle(
                                      color: textColor,
                                      fontSize: 13.5,
                                      fontWeight: FontWeight.w600,
                                      height: 1.45,
                                    ),
                                  ),
                                  if (msg.attachmentUrl != null &&
                                      msg.attachmentUrl!.isNotEmpty)
                                    _buildAttachmentPreview(
                                      msg.attachmentUrl!,
                                      isMe,
                                    ),
                                  const SizedBox(height: 6),
                                  Align(
                                    alignment: isRtlMsg
                                        ? Alignment.bottomLeft
                                        : Alignment.bottomRight,
                                    child: Text(
                                      _formatTime(msg.createdAt),
                                      style: TextStyle(
                                        color: isMe
                                            ? Colors.white.withValues(alpha: 0.78)
                                            : (isAi
                                                  ? aiTextDark.withValues(alpha: 0.6)
                                                  : adminTextDark.withValues(
                                                      alpha: 0.6,
                                                    )),
                                        fontSize: 9.5,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
              ),

              // ================= Typing Indicator =================
              if (isTyping || isUploading)
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: surfaceWhite,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: cardBorder, width: 1.5),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.02),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const SizedBox(
                            width: 12,
                            height: 12,
                            child: CircularProgressIndicator(
                              color: brandPrimary,
                              strokeWidth: 2,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Text(
                            isUploading
                                ? context.l10n.uploading
                                : currentStatus == 'escalated'
                                ? context.l10n.waitingForAdmin
                                : context.l10n.aiTyping,
                            style: const TextStyle(
                              color: textGrey,
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

              // ================= Floating Input Capsule =================
              // ================= Floating Input Capsule =================
              if (currentStatus != 'closed')
                SafeArea(
                  top: false,
                  child: Container(
                    margin: const EdgeInsets.only(
                      left: 16,
                      right: 16,
                      bottom: 16,
                      top: 4,
                    ),
                    decoration: BoxDecoration(
                      color: surfaceWhite,
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(
                        color: Colors.grey.withOpacity(0.2),
                        width: 1,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 20,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        IconButton(
                          icon: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: Colors.grey.shade100,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.attach_file_rounded,
                              color: textGrey,
                              size: 18,
                            ),
                          ),
                          onPressed: isUploading ? null : _handleAttachFile,
                        ),
                        Expanded(
                          child: TextField(
                            controller: _messageController,
                            style: const TextStyle(
                              color: textDark,
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                            ),
                            textDirection: TextDirection.ltr,
                            decoration: InputDecoration(
                              hintText: currentStatus == 'escalated'
                                  ? context.l10n.messageAdmin
                                  : context.l10n.askSafiAi,
                              hintStyle: const TextStyle(
                                color: Colors.black38,
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                              ),
                              border: InputBorder.none,
                              contentPadding: const EdgeInsets.symmetric(
                                vertical: 14,
                              ),
                            ),
                            onSubmitted: (_) => _handleSendMessage(),
                          ),
                        ),
                        GestureDetector(
                          onTap: _handleSendMessage,
                          child: Container(
                            margin: const EdgeInsets.all(6),
                            padding: const EdgeInsets.all(12),
                            decoration: const BoxDecoration(
                              gradient: LinearGradient(
                                colors: [brandPrimary, deepPink],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.send_rounded,
                              color: Colors.white,
                              size: 18,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ], // Column children
          ),
            ),
          ),
        ),
      ), // Container
    ); // Scaffold
  }

  String _formatTime(String dateStr) {
    try {
      final dt = DateTime.parse(dateStr).toLocal();
      return "${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')}";
    } catch (_) {
      return "";
    }
  }
}
