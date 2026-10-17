import 'dart:convert';
import 'dart:ui';
import 'package:permission_handler/permission_handler.dart';
import 'dart:io';
import 'dart:math' as math;
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:path_provider/path_provider.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:speech_to_text/speech_to_text.dart';
import '../../../core/services/gemini_ai_service.dart';
import '../../../core/services/language_service.dart';

class Message {
  final String id;
  final String role; // "user" | "ai"
  final String content;
  final String createdAt;

  Message({
    required this.id,
    required this.role,
    required this.content,
    required this.createdAt,
  });
}

class AiCharacter {
  final String key;
  final String nameFa;
  final String nameEn;
  final String gender; // 'female' | 'male'
  final String voice; // Gemini TTS voice name (هر کاراکتر صدای مشخص خودش را دارد)
  final String tagline;
  final IconData icon;
  final List<Color> avatarGradient;

  const AiCharacter({
    required this.key,
    required this.nameFa,
    required this.nameEn,
    required this.gender,
    required this.voice,
    required this.tagline,
    required this.icon,
    required this.avatarGradient,
  });

  String get displayName {
    final code = LanguageService.instance.currentLocale.languageCode;
    if (code == 'fa' || code == 'ps') {
      return nameFa.isNotEmpty ? nameFa : nameEn;
    }
    return nameEn.isNotEmpty ? nameEn : nameFa;
  }
  bool get isFemale => gender == 'female';
  Color get accentColor => avatarGradient.first;
}

class StudentAiAssistantScreen extends StatefulWidget {
  final bool isFullScreen;
  final VoidCallback? onBack;

  const StudentAiAssistantScreen({
    super.key,
    this.isFullScreen = false,
    this.onBack,
  });

  @override
  State<StudentAiAssistantScreen> createState() =>
      _StudentAiAssistantScreenState();
}

class _StudentAiAssistantScreenState extends State<StudentAiAssistantScreen> {
  final supabase = Supabase.instance.client;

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
                    isError ? Icons.error_outline_rounded : Icons.check_circle_outline_rounded,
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
  final GeminiAiService _aiService = GeminiAiService();
  bool isLoadingHistory = true;
  bool isTyping = false;
  List<Message> messages = [];
  final TextEditingController _textController = TextEditingController();
  String studentName = "";
  List<String> studentCourses = [];
  bool showEmojiPanel = false;

  final ScrollController _scrollController = ScrollController();

  // Voice/Audio States
  final AudioPlayer _audioPlayer = AudioPlayer();
  final FlutterTts _flutterTts = FlutterTts();
  final SpeechToText _speechToText = SpeechToText();
  // زبان ورودی به صورت خودکار از زبان دستگاه تشخیص داده می‌شود (دکمه دستی حذف شد)
  String _speechLocale = "fa_IR";
  AiCharacter _selectedCharacter = kDefaultCharacter;
  String get _selectedVoice => _selectedCharacter.voice;
  bool _isMuted = false;
  bool _isVoiceMode = false;
  bool _isListening = false;
  bool _isSpeaking = false;
  String _voiceUserInputSim = "";
  String _voiceAiOutputSim = "";

  final List<String> suggestedPrompts = [
    "Ask about my enrolled courses",
    "What new courses are offered in the academy?",
    "How can I join live classes?",
    "Help with my assignment structure",
  ];

  final List<String> emojis = [
    "🔥",
    "🚀",
    "💻",
    "📈",
    "📊",
    "🎯",
    "💰",
    "💎",
    "💡",
    "🧠",
    "👍",
    "🙌",
    "🎉",
    "👑",
  ];

  // ================= انتخاب شخصیت صوتی (کاراکتر زن / مرد) =================
  // هر کاراکتر به یک صدای اختصاصی Gemini TTS متصل است (طبق مستندات صداها).
  // زبان به صورت خودکار تشخیص داده می‌شود (فارسی / انگلیسی).
  static final AiCharacter kDefaultCharacter = _femaleCharactersList.first;

  static const List<AiCharacter> _femaleCharactersList = [
    AiCharacter(
      key: 'kore',
      nameFa: 'کورا',
      nameEn: 'Kore',
      gender: 'female',
      voice: 'Kore',
      tagline: 'محکم، باوقار و دلسوز',
      icon: Icons.face_retouching_natural_rounded,
      avatarGradient: [Color(0xFF6366F1), Color(0xFFF9A8C5)],
    ),
    AiCharacter(
      key: 'leda',
      nameFa: 'لِدا',
      nameEn: 'Leda',
      gender: 'female',
      voice: 'Leda',
      tagline: 'جوان، شاداب و پرانرژی',
      icon: Icons.face_rounded,
      avatarGradient: [Color(0xFFA78BFA), Color(0xFFF0ABFC)],
    ),
    AiCharacter(
      key: 'aoede',
      nameFa: 'آئود',
      nameEn: 'Aoede',
      gender: 'female',
      voice: 'Aoede',
      tagline: 'ملایم، راحت و صمیمی',
      icon: Icons.sentiment_satisfied_alt_rounded,
      avatarGradient: [Color(0xFF34D399), Color(0xFFA7F3D0)],
    ),
    AiCharacter(
      key: 'callirrhoe',
      nameFa: 'کالیروئه',
      nameEn: 'Callirrhoe',
      gender: 'female',
      voice: 'Callirrhoe',
      tagline: 'آرام، صمیمی و مهربان',
      icon: Icons.spa_rounded,
      avatarGradient: [Color(0xFF60A5FA), Color(0xFFBFDBFE)],
    ),
    AiCharacter(
      key: 'algieba',
      nameFa: 'الجیبا',
      nameEn: 'Algieba',
      gender: 'female',
      voice: 'Algieba',
      tagline: 'لطیف، نرم و آرام‌بخش',
      icon: Icons.auto_awesome_rounded,
      avatarGradient: [Color(0xFFFBBF24), Color(0xFFFDE68A)],
    ),
    AiCharacter(
      key: 'vindemiatrix',
      nameFa: 'ويندمیاتریکس',
      nameEn: 'Vindemiatrix',
      gender: 'female',
      voice: 'Vindemiatrix',
      tagline: 'ملایم، مهربان و موقر',
      icon: Icons.emoji_emotions_rounded,
      avatarGradient: [Color(0xFFF472B6), Color(0xFFFBCFE8)],
    ),
  ];

  static const List<AiCharacter> _maleCharactersList = [
    AiCharacter(
      key: 'zephyr',
      nameFa: 'زفیر',
      nameEn: 'Zephyr',
      gender: 'male',
      voice: 'Zephyr',
      tagline: 'درخشان، پرانرژی و شاد',
      icon: Icons.face_outlined,
      avatarGradient: [Color(0xFF38BDF8), Color(0xFF818CF8)],
    ),
    AiCharacter(
      key: 'puck',
      nameFa: 'پاک',
      nameEn: 'Puck',
      gender: 'male',
      voice: 'Puck',
      tagline: 'گرم، پرطراوت و صمیمی',
      icon: Icons.sentiment_very_satisfied_rounded,
      avatarGradient: [Color(0xFFFB923C), Color(0xFFFDBA74)],
    ),
    AiCharacter(
      key: 'fenrir',
      nameFa: 'فنریر',
      nameEn: 'Fenrir',
      gender: 'male',
      voice: 'Fenrir',
      tagline: 'عمیق، هیجانی و قدرتمند',
      icon: Icons.graphic_eq_rounded,
      avatarGradient: [Color(0xFF475569), Color(0xFF94A3B8)],
    ),
    AiCharacter(
      key: 'charon',
      nameFa: 'شارون',
      nameEn: 'Charon',
      gender: 'male',
      voice: 'Charon',
      tagline: 'رسمی، آموزشی و دقیق',
      icon: Icons.menu_book_rounded,
      avatarGradient: [Color(0xFF0EA5E9), Color(0xFF67E8F9)],
    ),
    AiCharacter(
      key: 'orus',
      nameFa: 'اوروس',
      nameEn: 'Orus',
      gender: 'male',
      voice: 'Orus',
      tagline: 'محکم، جدی و مطمئن',
      icon: Icons.shield_rounded,
      avatarGradient: [Color(0xFF7C3AED), Color(0xFFC4B5FD)],
    ),
    AiCharacter(
      key: 'algenib',
      nameFa: 'الجنیب',
      nameEn: 'Algenib',
      gender: 'male',
      voice: 'Algenib',
      tagline: 'گرفته، قدرتمند و با‌صلابت',
      icon: Icons.record_voice_over_rounded,
      avatarGradient: [Color(0xFFEF4444), Color(0xFFFCA5A5)],
    ),
  ];


  // تم مرجع Coursee Figma
  static const Color brandPrimary = Color(0xFF6C5CE7);
  static const Color cardSurface = Color(0xFFFFFFFF);
  static const Color surfaceWhite = Color(0xFFF8F9FE);
  static const Color textDark = Color(0xFF1E293B);
  static const Color textGrey = Color(0xFF64748B);
  static const Color cardBorder = Color(0xFFE2E8F0);
  static const Color darkSpaceBg = Color(0xFFF8F9FE);

  @override
  void initState() {
    super.initState();
    // تشخیص خودکار زبان ورودی از زبان دستگاه (بدون دکمه دستی)
    try {
      final deviceLocale = Platform.localeName.toLowerCase();
      _speechLocale = deviceLocale.contains('fa') || deviceLocale.contains('persian')
          ? 'fa_IR'
          : 'en_US';
    } catch (_) {
      _speechLocale = 'fa_IR';
    }
    _fetchChatHistory();
    _initSpeech();

    // Listen to player state to dynamically show speaking visualizer
    _audioPlayer.onPlayerStateChanged.listen((state) {
      if (mounted) {
        setState(() {
          _isSpeaking = (state == PlayerState.playing);
        });
      }
    });

    _flutterTts.setStartHandler(() {
      if (mounted) {
        setState(() {
          _isSpeaking = true;
        });
      }
    });

    _flutterTts.setCompletionHandler(() {
      if (mounted) {
        setState(() {
          _isSpeaking = false;
        });
      }
    });

    _flutterTts.setCancelHandler(() {
      if (mounted) {
        setState(() {
          _isSpeaking = false;
        });
      }
    });

    _flutterTts.setErrorHandler((_) {
      if (mounted) {
        setState(() {
          _isSpeaking = false;
        });
      }
    });
  }

  void _initSpeech() async {
    try {
      await _speechToText.initialize(
        onStatus: (status) {
          debugPrint('Speech status: $status');
          if (status == 'done' || status == 'notListening') {
            if (mounted && _isListening) {
              setState(() {
                _isListening = false;
              });
            }
          }
        },
        onError: (errorVal) {
          debugPrint('Speech error: $errorVal');
          if (mounted) {
            setState(() {
              _isListening = false;
            });
          }
        },
      );
      if (mounted) {
        setState(() {});
      }
    } catch (e) {
      debugPrint("SpeechToText init exception: $e");
    }
  }

  void _startListening() async {
    await _audioPlayer.stop();
    await _flutterTts.stop();

    // Request microphone permission explicitly via permission_handler
    try {
      var status = await Permission.microphone.status;
      if (!status.isGranted) {
        status = await Permission.microphone.request();
      }
      if (!status.isGranted) {
        if (mounted) {
          _showPremiumNotification(
            "Microphone permission is required to speak. Please allow microphone access in settings.",
            isError: true,
          );
        }
        return;
      }
    } catch (e) {
      debugPrint("Error requesting microphone permission: $e");
    }

    if (!_speechToText.isAvailable) {
      bool initialized = false;
      try {
        initialized = await _speechToText.initialize(
          onStatus: (status) {
            debugPrint('Speech status: $status');
            if (status == 'done' || status == 'notListening') {
              if (mounted && _isListening) {
                setState(() {
                  _isListening = false;
                });
              }
            }
          },
          onError: (errorVal) {
            debugPrint('Speech error: $errorVal');
            if (mounted) {
              setState(() {
                _isListening = false;
              });
            }
          },
        );
      } catch (e) {
        debugPrint("SpeechToText init exception inside _startListening: $e");
      }

      if (!initialized) {
        if (mounted) {
          _showPremiumNotification(
            "Microphone access or speech recognition is not available. Please check your settings.",
            isError: true,
          );
        }
        return;
      }
    }

    if (mounted) {
      setState(() {
        _isSpeaking = false;
        _isListening = true;
        _voiceUserInputSim = "";
        _voiceAiOutputSim = "Listening...";
      });
    }

    try {
      await _speechToText.listen(
        onResult: (result) {
          if (mounted) {
            setState(() {
              _voiceUserInputSim = result.recognizedWords;
              if (result.finalResult) {
                _isListening = false;
                if (_voiceUserInputSim.trim().isNotEmpty) {
                  _handleSendMessage(promptText: _voiceUserInputSim.trim());
                }
              }
            });
          }
        },
        listenFor: const Duration(seconds: 30),
        pauseFor: const Duration(seconds: 5),
        localeId: _speechLocale,
      );
    } catch (e) {
      debugPrint("Error starting speech recognition: $e");
      if (mounted) {
        setState(() {
          _isListening = false;
        });
      }
    }
  }

  void _stopListening() async {
    try {
      await _speechToText.stop();
      if (mounted) {
        setState(() {
          _isListening = false;
        });
      }
    } catch (e) {
      debugPrint("Error stopping speech recognition: $e");
    }
  }

  void _handleMicTap() {
    if (_isListening) {
      _stopListening();
    } else {
      _startListening();
    }
  }

  @override
  void dispose() {
    _textController.dispose();
    _scrollController.dispose();
    _audioPlayer.dispose();
    _flutterTts.stop();
    _speechToText.stop();
    super.dispose();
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

  Future<void> _fetchChatHistory() async {
    if (!mounted) return;
    setState(() => isLoadingHistory = true);
    try {
      final user = supabase.auth.currentUser;
      if (user == null) return;
      final userId = user.id;

      // دریافت اطلاعات متنی دانشجو
      final studentCtx = await _aiService.fetchStudentContext(userId);
      studentName = studentCtx.studentName;
      studentCourses = studentCtx.enrolledCourses;

      // دریافت تاریخچه چت از جدول ai_chat_history
      final history = await supabase
          .from("ai_chat_history")
          .select("*")
          .eq("student_id", userId)
          .order("created_at", ascending: true);

      List<Message> formattedMessages = [];
      for (var chat in (history as List)) {
        formattedMessages.add(
          Message(
            id: "user-${chat['id']}",
            role: "user",
            content: chat['user_prompt'] ?? '',
            createdAt: chat['created_at'] ?? DateTime.now().toIso8601String(),
          ),
        );
        if (chat['ai_response'] != null) {
          formattedMessages.add(
            Message(
              id: "ai-${chat['id']}",
              role: "ai",
              content: chat['ai_response'],
              createdAt: chat['created_at'] ?? DateTime.now().toIso8601String(),
            ),
          );
        }
      }

      if (mounted) {
        setState(() {
          messages = formattedMessages;
          isLoadingHistory = false;
        });
        Future.delayed(const Duration(milliseconds: 100), _scrollToBottom);
      }
    } catch (e) {
      debugPrint("Error fetching chat history: $e");
      if (mounted) setState(() => isLoadingHistory = false);
    }
  }

  /// Detects whether the input text is predominantly English
  bool _isEnglish(String text) {
    int engChars = 0;
    int nonEngChars = 0;
    for (int i = 0; i < text.length; i++) {
      final codeUnit = text.codeUnitAt(i);
      if ((codeUnit >= 65 && codeUnit <= 90) || (codeUnit >= 97 && codeUnit <= 122)) {
        engChars++;
      } else if (codeUnit > 128) {
        nonEngChars++;
      }
    }
    return engChars > nonEngChars;
  }

  /// Synthesize multilingual speech natively using the device's default TTS engine
  Future<void> _speakNativeTts(String text, {bool forceEnglish = false}) async {
    try {
      if (mounted) setState(() => _isSpeaking = true);
      String langCode = "fa-IR"; // Default to Persian
      if (forceEnglish) {
        langCode = "en-US";
      } else if (text.contains(RegExp(r'[\u0600-\u06FF]'))) {
        langCode = "fa-IR";
      } else {
        langCode = "en-US";
      }

      await _flutterTts.setLanguage(langCode);
      await _flutterTts.setSpeechRate(0.5);
      await _flutterTts.setVolume(1.0);
      await _flutterTts.setPitch(1.0);
      await _flutterTts.speak(text);
    } catch (e) {
      debugPrint("Native TTS Error: $e");
      if (mounted) setState(() => _isSpeaking = false);
    }
  }

  bool _isPersian(String text) {
    return text.contains(RegExp(r'[\u0600-\u06FF]'));
  }

  Future<List<int>?> _getGoogleTtsBytes(String text, String lang) async {
    try {
      final cleanText = text
          .replaceAll(RegExp(r'\*\*?'), '')
          .replaceAll(RegExp(r'#+'), '')
          .replaceAll(RegExp(r'`'), '')
          .replaceAll(RegExp(r'\[.*?\]\(.*?\)'), '')
          .trim();

      if (cleanText.isEmpty) return null;

      List<String> chunks = [];
      int start = 0;
      while (start < cleanText.length) {
        int end = start + 180;
        if (end >= cleanText.length) {
          chunks.add(cleanText.substring(start));
          break;
        }
        int lastSpace = cleanText.lastIndexOf(' ', end);
        if (lastSpace > start) {
          chunks.add(cleanText.substring(start, lastSpace));
          start = lastSpace + 1;
        } else {
          chunks.add(cleanText.substring(start, end));
          start = end;
        }
      }

      List<int> allBytes = [];
      for (final chunk in chunks) {
        if (chunk.trim().isEmpty) continue;
        final url = "https://translate.google.com/translate_tts?ie=UTF-8&tl=$lang&client=tw-ob&q=${Uri.encodeComponent(chunk.trim())}";
        final response = await http.get(Uri.parse(url), headers: {
          "User-Agent": "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/100.0.0.0 Safari/537.36"
        });
        if (response.statusCode == 200) {
          allBytes.addAll(response.bodyBytes);
        }
      }
      return allBytes.isNotEmpty ? allBytes : null;
    } catch (e) {
      debugPrint("Error fetching Google TTS: $e");
      return null;
    }
  }

  /// تولید گفتار با صدای کاراکتر انتخاب‌شده (Gemini TTS) - زبان به صورت خودکار تشخیص داده می‌شود
  Future<void> _speakText(String text) async {
    if (_isMuted) return;
    try {
      // Stop all active voice engines
      await _audioPlayer.stop();
      await _flutterTts.stop();

      if (mounted) setState(() => _isSpeaking = true);

      // اولویت اول: صدای اختصاصی کاراکتر از طریق Gemini TTS (فارسی و انگلیسی)
      final audioBase64 = await _aiService.generateSpeech(
        text,
        voice: _selectedVoice,
      );
      if (audioBase64 != null) {
        final bytes = base64Decode(audioBase64);

        // Prepend WAV header if it doesn't already have one (checking RIFF signature)
        List<int> finalBytes;
        if (bytes.length > 4 &&
            bytes[0] == 0x52 &&
            bytes[1] == 0x49 &&
            bytes[2] == 0x46 &&
            bytes[3] == 0x46) {
          finalBytes = bytes;
        } else {
          finalBytes = _addWavHeader(bytes, 24000);
        }

        final tempDir = await getTemporaryDirectory();
        final file = File('${tempDir.path}/gemini_tts.wav');
        await file.writeAsBytes(finalBytes);

        await _audioPlayer.play(DeviceFileSource(file.path));
        return;
      }

      // بک‌آپ: Google Translate TTS متناسب با زبان متن (تشخیص خودکار)
      final bool isFa = _isPersian(text);
      final audioBytes = await _getGoogleTtsBytes(text, isFa ? "fa" : "en");
      if (audioBytes != null) {
        final tempDir = await getTemporaryDirectory();
        final file = File('${tempDir.path}/${isFa ? "fa" : "en"}_tts.mp3');
        await file.writeAsBytes(audioBytes);
        await _audioPlayer.play(DeviceFileSource(file.path));
      } else {
        // Native fallback if network fails
        await _speakNativeTts(text);
      }
    } catch (e) {
      debugPrint("TTS Audio Playback Error: $e");
      if (mounted) setState(() => _isSpeaking = false);
    }
  }

  /// Appends a standard 44-byte WAV header for 24kHz 16-bit mono raw PCM audio
  List<int> _addWavHeader(List<int> pcmBytes, int sampleRate) {
    final int totalDataLen = pcmBytes.length;
    final int totalAudioLen = totalDataLen + 36;
    final int byteRate = sampleRate * 2;

    final header = List<int>.filled(44, 0);
    header[0] = 0x52; // R
    header[1] = 0x49; // I
    header[2] = 0x46; // F
    header[3] = 0x46; // F
    header[4] = (totalAudioLen & 0xff);
    header[5] = ((totalAudioLen >> 8) & 0xff);
    header[6] = ((totalAudioLen >> 16) & 0xff);
    header[7] = ((totalAudioLen >> 24) & 0xff);
    header[8] = 0x57; // W
    header[9] = 0x41; // A
    header[10] = 0x56; // V
    header[11] = 0x45; // E
    header[12] = 0x66; // f
    header[13] = 0x6d; // m
    header[14] = 0x74; // t
    header[15] = 0x20; // ' '
    header[16] = 16;
    header[17] = 0;
    header[18] = 0;
    header[19] = 0;
    header[20] = 1; // PCM
    header[21] = 0;
    header[22] = 1; // Mono
    header[23] = 0;
    header[24] = (sampleRate & 0xff);
    header[25] = ((sampleRate >> 8) & 0xff);
    header[26] = ((sampleRate >> 16) & 0xff);
    header[27] = ((sampleRate >> 24) & 0xff);
    header[28] = (byteRate & 0xff);
    header[29] = ((byteRate >> 8) & 0xff);
    header[30] = ((byteRate >> 16) & 0xff);
    header[31] = ((byteRate >> 24) & 0xff);
    header[32] = 2; // Block align
    header[33] = 0;
    header[34] = 16; // 16-bit
    header[35] = 0;
    header[36] = 0x64; // d
    header[37] = 0x61; // a
    header[38] = 0x74; // t
    header[39] = 0x61; // a
    header[40] = (totalDataLen & 0xff);
    header[41] = ((totalDataLen >> 8) & 0xff);
    header[42] = ((totalDataLen >> 16) & 0xff);
    header[43] = ((totalDataLen >> 24) & 0xff);

    return [...header, ...pcmBytes];
  }

  Future<void> _handleSendMessage({String? promptText}) async {
    final text = promptText ?? _textController.text.trim();
    if (text.isEmpty || isTyping) return;

    _textController.clear();
    setState(() {
      showEmojiPanel = false;
      messages.add(
        Message(
          id: "temp-${DateTime.now().millisecondsSinceEpoch}",
          role: "user",
          content: text,
          createdAt: DateTime.now().toIso8601String(),
        ),
      );
      isTyping = true;
      if (_isVoiceMode) {
        _voiceUserInputSim = text;
        _voiceAiOutputSim = "...";
      }
    });
    Future.delayed(const Duration(milliseconds: 50), _scrollToBottom);

    try {
      final user = supabase.auth.currentUser;
      if (user == null) {
        throw Exception("Please sign in first.");
      }
      final userId = user.id;

      final List<Map<String, String>> conversationHistory = messages
          .where((m) => !m.id.startsWith("temp-"))
          .map((m) => {"role": m.role, "content": m.content})
          .toList();

      final realAIResponse = await _aiService.generateResponse(
        studentId: userId,
        userPrompt: text,
        conversationHistory: conversationHistory,
      );

      // Perform Supabase insert in the background (asynchronously) without awaiting it
      supabase.from("ai_chat_history").insert({
        'student_id': userId,
        'user_prompt': text,
        'ai_response': realAIResponse,
      }).then((value) {
        debugPrint("Background Supabase save success.");
      }).catchError((err) {
        debugPrint("Background Supabase save failed: $err");
      });

      if (mounted) {
        setState(() {
          messages.removeWhere((m) => m.id.startsWith("temp-"));
          messages.add(
            Message(
              id: "user-msg-${DateTime.now().millisecondsSinceEpoch}",
              role: "user",
              content: text,
              createdAt: DateTime.now().toIso8601String(),
            ),
          );
          messages.add(
            Message(
              id: "ai-response-${DateTime.now().millisecondsSinceEpoch}",
              role: "ai",
              content: realAIResponse,
              createdAt: DateTime.now().toIso8601String(),
            ),
          );
          if (_isVoiceMode) {
            _voiceUserInputSim = text;
            _voiceAiOutputSim = realAIResponse;
          }
        });
        _scrollToBottom();

        // Speak the response instantly!
        if (_isVoiceMode) {
          _speakText(realAIResponse);
        }
      }
    } catch (e) {
      debugPrint("Error sending message: $e");
      if (mounted) {
        setState(() {
          messages.removeWhere((m) => m.id.startsWith("temp-"));
          messages.add(
            Message(
              id: "error-${DateTime.now().millisecondsSinceEpoch}",
              role: "ai",
              content: "⚠️ Safe System Alert: Offline/Unable to connect",
              createdAt: DateTime.now().toIso8601String(),
            ),
          );
        });
      }
    } finally {
      if (mounted) setState(() => isTyping = false);
    }
  }

  Future<void> _handleClearChat() async {
    bool? confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: surfaceWhite,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: cardBorder, width: 1.5),
        ),
        title: const Text(
          "Clear History",
          style: TextStyle(
            color: textDark,
            fontSize: 14,
            fontWeight: FontWeight.w900,
          ),
        ),
        content: const Text(
          "Are you sure you want to clear your AI chat history?",
          style: TextStyle(color: textGrey, fontSize: 11),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text(
              "Cancel",
              style: TextStyle(color: textGrey, fontWeight: FontWeight.bold),
            ),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text(
              "Clear",
              style: TextStyle(
                color: Colors.redAccent,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );

    if (confirm != true) return;

    try {
      final user = supabase.auth.currentUser;
      if (user == null) return;

      await supabase.from("ai_chat_history").delete().eq("student_id", user.id);
      setState(() => messages.clear());
    } catch (e) {
      debugPrint("Error clearing chat: $e");
    }
  }

  String _formatTime(String dateStr) {
    try {
      final dt = DateTime.parse(dateStr);
      return "${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')}";
    } catch (_) {
      return "";
    }
  }

  /// کارت انتخاب کاراکتر صوتی (جایگاه برجسته و مقبول در نمای صوتی)
  Widget _buildCharacterSelectorCard() {
    final AiCharacter c = _selectedCharacter;
    return GestureDetector(
      onTap: _showCharacterSelector,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              c.accentColor.withOpacity(0.18),
              Colors.white.withOpacity(0.04),
            ],
            begin: Alignment.topRight,
            end: Alignment.bottomLeft,
          ),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: c.accentColor.withOpacity(0.4), width: 1.5),
        ),
        child: Row(
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(colors: c.avatarGradient),
                boxShadow: [
                  BoxShadow(
                    color: c.accentColor.withOpacity(0.4),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Icon(c.icon, color: Colors.white, size: 26),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        c.displayName,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: c.isFemale
                              ? brandPrimary.withOpacity(0.18)
                              : Colors.lightBlue.withOpacity(0.18),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              c.isFemale
                                  ? Icons.female_rounded
                                  : Icons.male_rounded,
                              color: c.isFemale ? brandPrimary : Colors.lightBlue,
                              size: 12,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              c.isFemale ? context.l10n.femaleVoice : context.l10n.maleVoice,
                              style: TextStyle(
                                color: c.isFemale ? brandPrimary : Colors.lightBlue,
                                fontSize: 9,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    c.tagline,
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.7),
                      fontSize: 11,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: c.accentColor.withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: c.accentColor.withOpacity(0.5)),
              ),
              child: Row(
                children: [
                  const Icon(Icons.swap_horiz_rounded, color: Colors.white, size: 14),
                  const SizedBox(width: 4),
                  Text(
                    context.l10n.change,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.w900,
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

  /// شیت انتخاب حرفه‌ای کاراکتر صوتی با تب جنسیت (زن / مرد)
  void _showCharacterSelector() {
    String activeGender = _selectedCharacter.gender;
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setModal) {
            final list =
                activeGender == 'female' ? _femaleCharactersList : _maleCharactersList;
            return Container(
              height: MediaQuery.of(context).size.height * 0.8,
              decoration: BoxDecoration(
                color: darkSpaceBg,
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(28)),
                border: Border.all(color: Colors.white10),
              ),
              child: Column(
                children: [
                  const SizedBox(height: 10),
                  Container(
                    width: 44,
                    height: 4,
                    decoration: BoxDecoration(
                      color: Colors.white24,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    context.l10n.selectVoiceCharacter,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    context.l10n.selectVoiceCharacterDesc,
                    style: const TextStyle(color: Colors.white54, fontSize: 10),
                  ),
                  const SizedBox(height: 14),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _genderTab("female", context.l10n.femalePartner, Icons.female_rounded,
                          brandPrimary, activeGender, setModal),
                      const SizedBox(width: 12),
                      _genderTab("male", context.l10n.malePartner, Icons.male_rounded,
                          Colors.lightBlue, activeGender, setModal),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Expanded(
                    child: GridView.builder(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 4,
                      ),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        childAspectRatio: 1.15,
                      ),
                      itemCount: list.length,
                      itemBuilder: (context, index) {
                        final AiCharacter c = list[index];
                        final bool selected = c.key == _selectedCharacter.key;
                        return GestureDetector(
                          onTap: () {
                            setState(() => _selectedCharacter = c);
                            Navigator.pop(context);
                          },
                          child: Container(
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: selected
                                  ? c.accentColor.withOpacity(0.18)
                                  : Colors.white.withOpacity(0.05),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: selected ? c.accentColor : Colors.white10,
                                width: selected ? 2 : 1,
                              ),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  width: 56,
                                  height: 56,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    gradient:
                                        LinearGradient(colors: c.avatarGradient),
                                  ),
                                  child:
                                      Icon(c.icon, color: Colors.white, size: 28),
                                ),
                                const SizedBox(height: 10),
                                Text(
                                  c.displayName,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  c.tagline,
                                  style: TextStyle(
                                    color: Colors.white.withOpacity(0.6),
                                    fontSize: 9,
                                  ),
                                  textAlign: TextAlign.center,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget _genderTab(
    String gender,
    String label,
    IconData icon,
    Color color,
    String activeGender,
    void Function(void Function()) setModal,
  ) {
    final bool active = activeGender == gender;
    return GestureDetector(
      onTap: () => setModal(() => activeGender = gender),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: active ? color.withOpacity(0.2) : Colors.white.withOpacity(0.05),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: active ? color : Colors.white10,
            width: active ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Icon(icon, color: active ? color : Colors.white54, size: 18),
            const SizedBox(width: 8),
            Text(
              label,
              style: TextStyle(
                color: active ? color : Colors.white70,
                fontSize: 12,
                fontWeight: FontWeight.w900,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // ================= هدر اختصاصی صفحه هوش مصنوعی =================
    Widget header = Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: _isVoiceMode ? darkSpaceBg : surfaceWhite,
        border: Border(
          bottom: BorderSide(
            color: _isVoiceMode ? Colors.white10 : cardBorder,
            width: 1.5,
          ),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              if (widget.isFullScreen) ...[
                IconButton(
                  icon: Icon(
                    Icons.arrow_back_ios_new_rounded,
                    color: _isVoiceMode ? Colors.white : textDark,
                    size: 18,
                  ),
                  onPressed: () {
                    if (widget.onBack != null) {
                      widget.onBack!();
                    } else if (Navigator.of(context).canPop()) {
                      Navigator.of(context).pop();
                    }
                  },
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
                const SizedBox(width: 12),
              ],
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: _isVoiceMode ? brandPrimary.withOpacity(0.2) : cardSurface,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: brandPrimary.withOpacity(0.3),
                    width: 1.5,
                  ),
                ),
                alignment: Alignment.center,
                child: const Icon(
                  Icons.smart_toy_rounded,
                  color: brandPrimary,
                  size: 20,
                ),
              ),
              const SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Safi AI Assistant",
                    style: TextStyle(
                      color: _isVoiceMode ? Colors.white : textDark,
                      fontWeight: FontWeight.w900,
                      fontSize: 13,
                    ),
                  ),
                  Row(
                    children: [
                      Container(
                        width: 6,
                        height: 6,
                        decoration: const BoxDecoration(
                          color: brandPrimary,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 4),
                      const Text(
                        "Quantum Voice Live",
                        style: TextStyle(
                          color: brandPrimary,
                          fontSize: 8,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
          Row(
            children: [
              // Switch Toggle between Chat Mode and Voice Mode
              IconButton(
                icon: Icon(
                  _isVoiceMode
                      ? Icons.chat_bubble_outline_rounded
                      : Icons.headset_mic_rounded,
                  color: _isVoiceMode ? brandPrimary : textGrey,
                ),
                onPressed: () {
                  setState(() {
                    _isVoiceMode = !_isVoiceMode;
                    if (!_isVoiceMode) {
                      _audioPlayer.stop();
                    }
                  });
                },
                tooltip: _isVoiceMode ? "Switch to Chat Mode" : "Switch to Voice Mode",
              ),
              const SizedBox(width: 6),
              IconButton(
                icon: const Icon(Icons.delete_sweep_rounded, color: Colors.redAccent, size: 20),
                onPressed: _handleClearChat,
                tooltip: "Clear History",
              ),
            ],
          ),
        ],
      ),
    );

    // ================= چیدمان نمای صوتی (Voice Mode UI) =================
    Widget voiceContent = Expanded(
      child: Container(
        color: darkSpaceBg,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
        child: Column(
          children: [
            // Top Status Indicators (بدون دکمه زبان - تشخیص خودکار)
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                // Mute / Unmute Button
                IconButton(
                  icon: Icon(
                    _isMuted ? Icons.volume_off_rounded : Icons.volume_up_rounded,
                    color: _isMuted ? Colors.white38 : brandPrimary,
                  ),
                  onPressed: () {
                    setState(() {
                      _isMuted = !_isMuted;
                      if (_isMuted) {
                        _audioPlayer.stop();
                        _flutterTts.stop();
                      }
                    });
                  },
                ),
              ],
            ),

            // کارت انتخاب کاراکتر صوتی (جایگاه برجسته و مقبول - جایگزین دکمه قدیمی)
            _buildCharacterSelectorCard(),

            const Spacer(),

            // Large pulsing visualizer orb in the center
            GlowingVoiceOrb(
              isListening: _isListening,
              isSpeaking: _isSpeaking,
              characterColor: _selectedCharacter.accentColor,
              onTap: () {
                if (_isSpeaking) {
                  _audioPlayer.stop();
                  _flutterTts.stop();
                  setState(() => _isSpeaking = false);
                } else {
                  _handleMicTap();
                }
              },
            ),

            const SizedBox(height: 24),
            // Sound Wave Indicator
            AnimatedSoundWave(isActive: _isListening || _isSpeaking),

            const SizedBox(height: 16),
            // Current audio state label
            Text(
              _isListening
                  ? "Listening..."
                  : _isSpeaking
                      ? "Speaking..."
                      : isTyping
                          ? "Thinking..."
                          : "Tap orb to speak",
              style: TextStyle(
                color: _isListening
                    ? Colors.cyanAccent
                    : _isSpeaking
                        ? const Color(0xFFE040FB)
                        : Colors.white70,
                fontSize: 14,
                fontWeight: SystemMouseCursors.click == MouseCursor.defer ? FontWeight.bold : FontWeight.w700,
                letterSpacing: 1.2,
              ),
            ),
            const Spacer(),

            // Voice command helper prompt selector / input simulator
            if (_isListening) ...[
              Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.06),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.white10),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      "You can speak now, or tap a quick prompt below:",
                      style: TextStyle(color: Colors.white70, fontSize: 10, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    SizedBox(
                      height: 38,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: suggestedPrompts.length,
                        itemBuilder: (context, index) {
                          final prompt = suggestedPrompts[index];
                          return GestureDetector(
                            onTap: () {
                              setState(() => _isListening = false);
                              _handleSendMessage(promptText: prompt);
                            },
                            child: Container(
                              margin: const EdgeInsets.only(right: 8),
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                              decoration: BoxDecoration(
                                color: brandPrimary.withOpacity(0.15),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: brandPrimary.withOpacity(0.3)),
                              ),
                              child: Center(
                                child: Text(
                                  prompt,
                                  style: const TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.bold),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 8),
                    // Standard text input inside voice mode for fully flexible dictation fallback
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _textController,
                            style: const TextStyle(color: Colors.white, fontSize: 12),
                            decoration: InputDecoration(
                              hintText: "Or type your voice message here...",
                              hintStyle: const TextStyle(color: Colors.white38, fontSize: 11),
                              contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                              filled: true,
                              fillColor: Colors.white.withOpacity(0.05),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide.none,
                              ),
                            ),
                            onSubmitted: (val) {
                              setState(() => _isListening = false);
                              _handleSendMessage();
                            },
                          ),
                        ),
                        const SizedBox(width: 8),
                        IconButton(
                          icon: const Icon(Icons.send_rounded, color: brandPrimary),
                          onPressed: () {
                            setState(() => _isListening = false);
                            _handleSendMessage();
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],

            // Real-time transcript monitor
            if (_voiceUserInputSim.isNotEmpty)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.04),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.white12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "You: $_voiceUserInputSim",
                      textDirection: _voiceUserInputSim.contains(RegExp(r'[\u0600-\u06FF]'))
                          ? TextDirection.rtl
                          : TextDirection.ltr,
                      style: const TextStyle(color: brandPrimary, fontSize: 10, fontWeight: FontWeight.bold),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "AI: $_voiceAiOutputSim",
                      textDirection: _voiceAiOutputSim.contains(RegExp(r'[\u0600-\u06FF]'))
                          ? TextDirection.rtl
                          : TextDirection.ltr,
                      style: const TextStyle(color: Colors.white70, fontSize: 10),
                      maxLines: 4,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );

    // ================= چیدمان نمای متنی (Chat Mode UI) =================
    Widget chatContent = Expanded(
      child: isLoadingHistory
          ? const Center(
              child: CircularProgressIndicator(
                color: brandPrimary,
                strokeWidth: 2.5,
              ),
            )
          : messages.isEmpty
              ? Center(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: cardSurface,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.bolt_rounded,
                            size: 36,
                            color: brandPrimary,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          "How can I assist you, ${studentName.isNotEmpty ? studentName : "Trader"}?",
                          style: const TextStyle(
                            color: textDark,
                            fontSize: 16,
                            fontWeight: FontWeight.w900,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 6),
                        const Text(
                          "Ask anything about financial markets, smart contracts, or full-stack systems.",
                          style: TextStyle(color: textGrey, fontSize: 11),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 20),
                        GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 10,
                            mainAxisSpacing: 10,
                            childAspectRatio: 2.3,
                          ),
                          itemCount: suggestedPrompts.length,
                          itemBuilder: (context, index) {
                            final prompt = suggestedPrompts[index];
                            return GestureDetector(
                              onTap: () =>
                                  _handleSendMessage(promptText: prompt),
                              child: Container(
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: surfaceWhite,
                                  borderRadius: BorderRadius.circular(16),
                                  border: Border.all(
                                    color: cardBorder,
                                    width: 1.5,
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.02),
                                      blurRadius: 6,
                                      offset: const Offset(0, 2),
                                    ),
                                  ],
                                ),
                                child: Row(
                                  children: [
                                    const Icon(
                                      Icons.arrow_forward_ios_rounded,
                                      size: 10,
                                      color: brandPrimary,
                                    ),
                                    const SizedBox(width: 6),
                                    Expanded(
                                      child: Text(
                                        prompt,
                                        style: const TextStyle(
                                          color: textDark,
                                          fontSize: 10,
                                          fontWeight: FontWeight.bold,
                                        ),
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                )
              : ListView.builder(
                  controller: _scrollController,
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.all(16),
                  itemCount: messages.length + (isTyping ? 1 : 0),
                  itemBuilder: (context, index) {
                    if (index == messages.length && isTyping) {
                      return Align(
                        alignment: Alignment.centerLeft,
                        child: Container(
                          margin: const EdgeInsets.symmetric(vertical: 6),
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: surfaceWhite,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: cardBorder, width: 1.5),
                          ),
                          child: const BouncingThinkingIndicator(),
                        ),
                      );
                    }

                    final msg = messages[index];
                    bool isMe = msg.role == "user";

                    return Align(
                      alignment: isMe
                          ? Alignment.centerRight
                          : Alignment.centerLeft,
                      child: Container(
                        margin: const EdgeInsets.symmetric(vertical: 6),
                        padding: const EdgeInsets.all(14),
                        constraints: BoxConstraints(
                          maxWidth: MediaQuery.of(context).size.width * 0.78,
                        ),
                        decoration: BoxDecoration(
                          color: isMe ? cardSurface : surfaceWhite,
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(
                            color: isMe
                                ? brandPrimary.withOpacity(0.2)
                                : cardBorder,
                            width: 1.5,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.02),
                              blurRadius: 6,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Text(
                                    msg.content,
                                    textDirection: msg.content.contains(RegExp(r'[\u0600-\u06FF]'))
                                        ? TextDirection.rtl
                                        : TextDirection.ltr,
                                    style: const TextStyle(
                                      color: textDark,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                                // Speak icon next to AI message
                                if (!isMe) ...[
                                  const SizedBox(width: 8),
                                  GestureDetector(
                                    onTap: () => _speakText(msg.content),
                                    child: const Icon(
                                      Icons.volume_up_rounded,
                                      color: brandPrimary,
                                      size: 16,
                                    ),
                                  ),
                                ],
                              ],
                            ),
                            const SizedBox(height: 4),
                            Align(
                              alignment: Alignment.bottomRight,
                              child: Text(
                                _formatTime(msg.createdAt),
                                style: const TextStyle(
                                  color: textGrey,
                                  fontSize: 8,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
    );

    // ================= باکس ارسال پیام متنی (Chat Mode Input) =================
    Widget chatInput = Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: surfaceWhite,
        border: Border(top: BorderSide(color: cardBorder, width: 1.5)),
      ),
      child: Row(
        children: [
          IconButton(
            icon: Icon(
              showEmojiPanel
                  ? Icons.keyboard_rounded
                  : Icons.emoji_emotions_outlined,
              color: textGrey,
              size: 20,
            ),
            onPressed: () =>
                setState(() => showEmojiPanel = !showEmojiPanel),
          ),
          Expanded(
            child: TextField(
              controller: _textController,
              style: const TextStyle(
                color: textDark,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
              decoration: InputDecoration(
                hintText: "Ask anything from Safi AI...",
                hintStyle: const TextStyle(color: textGrey, fontSize: 11),
                filled: true,
                fillColor: cardBorder.withOpacity(0.5),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 14,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: const BorderSide(color: cardBorder),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: const BorderSide(color: cardBorder),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: const BorderSide(
                    color: brandPrimary,
                    width: 1.5,
                  ),
                ),
              ),
              onSubmitted: (_) => _handleSendMessage(),
            ),
          ),
          const SizedBox(width: 10),
          SizedBox(
            height: 50,
            width: 50,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: brandPrimary,
                foregroundColor: Colors.white,
                elevation: 0,
                padding: EdgeInsets.zero,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              onPressed: isTyping ? null : () => _handleSendMessage(),
              child: isTyping
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 2,
                      ),
                    )
                  : const Icon(Icons.send_rounded, size: 18),
            ),
          ),
        ],
      ),
    );

    // ================= چیدمان اصلی صفحه براساس حالت فعال =================
    Widget mainBody = Column(
      children: [
        header,
        if (_isVoiceMode) voiceContent else chatContent,
        if (!_isVoiceMode) ...[
          if (showEmojiPanel)
            Container(
              padding: const EdgeInsets.all(12),
              color: cardBorder,
              child: Wrap(
                spacing: 10,
                runSpacing: 10,
                children: emojis.map((emoji) {
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        _textController.text += emoji;
                        showEmojiPanel = false;
                      });
                    },
                    child: Text(emoji, style: const TextStyle(fontSize: 22)),
                  );
                }).toList(),
              ),
            ),
          chatInput,
        ],
      ],
    );

    return Scaffold(
      backgroundColor: _isVoiceMode ? darkSpaceBg : surfaceWhite,
      body: widget.isFullScreen ? SafeArea(child: mainBody) : mainBody,
    );
  }
}

/// A glowing pulsing orb designed specifically for the Bubblegum Theme Voice Mode.
class GlowingVoiceOrb extends StatefulWidget {
  final bool isListening;
  final bool isSpeaking;
  final Color? characterColor;
  final VoidCallback onTap;

  const GlowingVoiceOrb({
    super.key,
    required this.isListening,
    required this.isSpeaking,
    this.characterColor,
    required this.onTap,
  });

  @override
  State<GlowingVoiceOrb> createState() => _GlowingVoiceOrbState();
}

class _GlowingVoiceOrbState extends State<GlowingVoiceOrb>
    with SingleTickerProviderStateMixin {
  late AnimationController _pulseController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.15).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
    _pulseController.repeat(reverse: true);
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Color orbColor = widget.characterColor ?? const Color(0xFF6366F1); // Bubblegum Pink
    if (widget.isListening) {
      orbColor = Colors.cyanAccent;
    } else if (widget.isSpeaking) {
      orbColor = const Color(0xFFE040FB);
    }

    return ScaleTransition(
      scale: _scaleAnimation,
      child: GestureDetector(
        onTap: widget.onTap,
        child: Container(
          width: 140,
          height: 140,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: orbColor.withOpacity(0.12),
            border: Border.all(color: orbColor.withOpacity(0.4), width: 2),
            boxShadow: [
              BoxShadow(
                color: orbColor.withOpacity(0.3),
                blurRadius: 35,
                spreadRadius: 8,
              ),
            ],
          ),
          child: Center(
            child: Container(
              width: 90,
              height: 90,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    orbColor,
                    orbColor.withOpacity(0.6),
                  ],
                ),
              ),
              child: Icon(
                widget.isListening
                    ? Icons.mic_rounded
                    : widget.isSpeaking
                        ? Icons.volume_up_rounded
                        : Icons.headset_mic_rounded,
                color: Colors.white,
                size: 36,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Animated sound waves for speaking and listening mode feedback.
class AnimatedSoundWave extends StatefulWidget {
  final bool isActive;
  const AnimatedSoundWave({super.key, required this.isActive});

  @override
  State<AnimatedSoundWave> createState() => _AnimatedSoundWaveState();
}

class _AnimatedSoundWaveState extends State<AnimatedSoundWave>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    if (widget.isActive) {
      _controller.repeat();
    }
  }

  @override
  void didUpdateWidget(covariant AnimatedSoundWave oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isActive) {
      _controller.repeat();
    } else {
      _controller.stop();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(6, (index) {
        return AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            double value = 1.0;
            if (widget.isActive) {
              final phase = (index * 0.15);
              value = (0.3 +
                  0.7 *
                      (0.5 +
                          0.5 *
                              (math.sin(_controller.value * 2 * math.pi +
                                  phase * 10))));
            } else {
              value = 0.2;
            }
            return Container(
              margin: const EdgeInsets.symmetric(horizontal: 3),
              width: 4,
              height: 35 * value,
              decoration: BoxDecoration(
                color: const Color(0xFF6366F1),
                borderRadius: BorderRadius.circular(2),
              ),
            );
          },
        );
      }),
    );
  }
}

class BouncingThinkingIndicator extends StatefulWidget {
  const BouncingThinkingIndicator({super.key});

  @override
  State<BouncingThinkingIndicator> createState() =>
      _BouncingThinkingIndicatorState();
}

class _BouncingThinkingIndicatorState extends State<BouncingThinkingIndicator>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(3, (index) {
        return AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            final delay = index * 0.2;
            double progress = (_controller.value - delay) % 1.0;
            if (progress < 0) progress += 1.0;

            double bounce = 0.0;
            if (progress < 0.5) {
              bounce = -8.0 * (progress * 2) * (1.0 - progress * 2);
            }

            return Container(
              margin: const EdgeInsets.symmetric(horizontal: 2.5),
              transform: Matrix4.translationValues(0.0, bounce, 0.0),
              width: 7,
              height: 7,
              decoration: const BoxDecoration(
                color: Color(0xFF6366F1),
                shape: BoxShape.circle,
              ),
            );
          },
        );
      }),
    );
  }
}
