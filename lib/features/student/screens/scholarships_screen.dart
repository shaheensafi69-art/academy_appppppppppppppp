import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../core/services/google_translate_service.dart';
import '../../../core/services/language_service.dart';
import '../../../core/widgets/fast_cached_image.dart';
import '../../../core/widgets/unity_ad_banner_widget.dart';

/// 19-Language dictionary for scholarship UI and translation features
class _ScholarshipStrings {
  static String get(String key, String langCode, {Map<String, String>? params}) {
    final Map<String, Map<String, String>> dict = {
      'en': {
        'scholarshipDetails': 'Scholarship Details',
        'deadline': 'Application Deadline',
        'overview': 'Overview & Objectives',
        'eligibilityCriteria': 'Eligibility Criteria',
        'requiredDocuments': 'Required Documents',
        'applyNow': 'Apply Now',
        'translateTo': 'Translate to {lang}',
        'showOriginal': 'Show Original',
        'translatedByGoogle': 'Translated by Google',
        'translating': 'Translating scholarship...',
        'verifiedOpportunity': 'Verified International Grant',
        'openDeadline': 'Open Deadline',
        'copyLink': 'Copy Link',
        'linkCopied': 'Scholarship link copied to clipboard',
        'share': 'Share',
        'searchPlaceholder': 'Search scholarship, university, country...',
        'allRegions': 'All Regions',
        'globalScholarships': 'Global Scholarships',
        'globalScholarshipsDesc': 'Explore funded international education opportunities',
        'availableOpportunities': 'Available Opportunities',
        'noScholarshipsFound': 'No scholarships found matching your criteria.',
        'degreeLevel': 'Degree Level',
        'institution': 'Institution / Host',
        'location': 'Location',
      },
      'fa': {
        'scholarshipDetails': 'جزئیات بورسیه',
        'deadline': 'مهلت ثبت‌نام',
        'overview': 'معرفی و مشخصات بورسیه',
        'eligibilityCriteria': 'شرایط پذیرش و شایستگی',
        'requiredDocuments': 'اسناد و مدارک مورد نیاز',
        'applyNow': 'ثبت‌نام و اقدام آنلاین',
        'translateTo': 'ترجمه به {lang}',
        'showOriginal': 'نمایش متن اصلی',
        'translatedByGoogle': 'ترجمه‌شده با مترجم گوگل',
        'translating': 'در حال ترجمه بورسیه...',
        'verifiedOpportunity': 'فرصت تحصیلی معتبر بین‌المللی',
        'openDeadline': 'مهلت باز',
        'copyLink': 'کپی لینک',
        'linkCopied': 'لینک بورسیه با موفقیت کپی شد',
        'share': 'اشتراک‌گذاری',
        'searchPlaceholder': 'جستجوی بورسیه، دانشگاه، کشور...',
        'allRegions': 'تمام مناطق',
        'globalScholarships': 'بورسیه‌های بین‌المللی',
        'globalScholarshipsDesc': 'فرصت‌های بورسیه تحصیلی رایگان و فول‌فاند جهانی',
        'availableOpportunities': 'فرصت‌های در دسترس',
        'noScholarshipsFound': 'هیچ بورسیه‌ای مطابق با جستجوی شما یافت نشد.',
        'degreeLevel': 'مقطع تحصیلی',
        'institution': 'دانشگاه / موسسه',
        'location': 'موقعیت مکانی',
      },
      'ps': {
        'scholarshipDetails': 'د بورس تفصیلات',
        'deadline': 'د نوم لیکنې وروستۍ نېټه',
        'overview': 'د بورس لنډیز او اهداف',
        'eligibilityCriteria': 'د منلو شرایط او معیارونه',
        'requiredDocuments': 'اړین اسناد او مدارک',
        'applyNow': 'آنلاین غوښتنه وسپارئ',
        'translateTo': '{lang} ته ژباړه',
        'showOriginal': 'اصلي متن ښودل',
        'translatedByGoogle': 'د ګوګل لخوا ژباړل شوی',
        'translating': 'د بورس د ژباړلو په حال کې...',
        'verifiedOpportunity': 'باوري نړیوال تحصیلي بورس',
        'openDeadline': 'پرانیستې نېټه',
        'copyLink': 'لینک کاپي کول',
        'linkCopied': 'د بورس لینک کاپي شو',
        'share': 'شریکول',
        'searchPlaceholder': 'د بورس، پوهنتون یا هیواد لټون...',
        'allRegions': 'ټولې سیمې',
        'globalScholarships': 'نړیوال بورسونه',
        'globalScholarshipsDesc': 'په بهر کې د زده کړې غوره او وړیا فرصتونه',
        'availableOpportunities': 'موجود فرصتونه',
        'noScholarshipsFound': 'ستاسو د لټون مطابق هیڅ بورس ونه موندل شو.',
        'degreeLevel': 'تحصیلي مقطع',
        'institution': 'پوهنتون / مرجع',
        'location': 'ځای',
      },
      'ar': {
        'scholarshipDetails': 'تفاصيل المنحة',
        'deadline': 'الموعد النهائي للتقديم',
        'overview': 'نظرة عامة على المنحة',
        'eligibilityCriteria': 'معايير الأهلية والشروط',
        'requiredDocuments': 'المستندات المطلوبة',
        'applyNow': 'التقديم الآن',
        'translateTo': 'ترجمة إلى {lang}',
        'showOriginal': 'عرض النص الأصلي',
        'translatedByGoogle': 'مترجم بواسطة جوجل',
        'translating': 'جارٍ ترجمة المنحة...',
        'verifiedOpportunity': 'منحة دراسية دولية موثقة',
        'openDeadline': 'موعد مفتوح',
        'copyLink': 'نسخ الرابط',
        'linkCopied': 'تم نسخ رابط المنحة بنجاح',
        'share': 'مشاركة',
        'searchPlaceholder': 'ابحث عن منحة، جامعة، دولة...',
        'allRegions': 'كل المناطق',
        'globalScholarships': 'المنح الدراسية العالمية',
        'globalScholarshipsDesc': 'استكشف الفرص التعليمية الممولة دولياً',
        'availableOpportunities': 'الفرص المتاحة',
        'noScholarshipsFound': 'لم يتم العثور على منح تطابق معاييرك.',
        'degreeLevel': 'المرحلة الدراسية',
        'institution': 'الجامعة / المؤسسة',
        'location': 'الموقع',
      },
      'tr': {
        'scholarshipDetails': 'Burs Detayları',
        'deadline': 'Son Başvuru Tarihi',
        'overview': 'Burs Özeti ve Amaçlar',
        'eligibilityCriteria': 'Başvuru Şartları ve Kriterler',
        'requiredDocuments': 'Gerekli Belgeler',
        'applyNow': 'Şimdi Başvur',
        'translateTo': "{lang}'e Çevir",
        'showOriginal': 'Orijinali Göster',
        'translatedByGoogle': 'Google ile Çevrildi',
        'translating': 'Burs çevriliyor...',
        'verifiedOpportunity': 'Onaylanmış Uluslararası Burs',
        'openDeadline': 'Açık Tarih',
        'copyLink': 'Bağlantıyı Kopyala',
        'linkCopied': 'Burs bağlantısı kopyalandı',
        'share': 'Paylaş',
        'searchPlaceholder': 'Burs, üniversite veya ülke ara...',
        'allRegions': 'Tüm Bölgeler',
        'globalScholarships': 'Küresel Burslar',
        'globalScholarshipsDesc': 'Dünya çapında finanse edilen eğitim fırsatlarını keşfedin',
        'availableOpportunities': 'Mevcut Fırsatlar',
        'noScholarshipsFound': 'Kriterlerinize uygun burs bulunamadı.',
        'degreeLevel': 'Eğitim Seviyesi',
        'institution': 'Üniversite / Kurum',
        'location': 'Konum',
      },
      'ru': {
        'scholarshipDetails': 'Информация о стипендии',
        'deadline': 'Крайний срок подачи',
        'overview': 'Обзор и цели программы',
        'eligibilityCriteria': 'Требования и критерии',
        'requiredDocuments': 'Необходимые документы',
        'applyNow': 'Подать заявку',
        'translateTo': 'Перевести на {lang}',
        'showOriginal': 'Показать оригинал',
        'translatedByGoogle': 'Переведено с помощью Google',
        'translating': 'Перевод стипендии...',
        'verifiedOpportunity': 'Проверенный международный грант',
        'openDeadline': 'Открытый дедлайн',
        'copyLink': 'Копировать ссылку',
        'linkCopied': 'Ссылка скопирована в буфер обмена',
        'share': 'Поделиться',
        'searchPlaceholder': 'Поиск стипендий, университетов, стран...',
        'allRegions': 'Все регионы',
        'globalScholarships': 'Международные стипендии',
        'globalScholarshipsDesc': 'Глобальные возможности для обучения за рубежом',
        'availableOpportunities': 'Доступные стипендии',
        'noScholarshipsFound': 'Стипендии по вашему запросу не найдены.',
        'degreeLevel': 'Уровень образования',
        'institution': 'Университет / Институт',
        'location': 'Локация',
      },
      'de': {
        'scholarshipDetails': 'Stipendien-Details',
        'deadline': 'Bewerbungsfrist',
        'overview': 'Überblick & Ziele',
        'eligibilityCriteria': 'Zulassungsvoraussetzungen',
        'requiredDocuments': 'Erforderliche Dokumente',
        'applyNow': 'Jetzt bewerben',
        'translateTo': 'Auf {lang} übersetzen',
        'showOriginal': 'Original anzeigen',
        'translatedByGoogle': 'Übersetzt mit Google',
        'translating': 'Stipendium wird übersetzt...',
        'verifiedOpportunity': 'Geprüftes internationales Stipendium',
        'openDeadline': 'Offene Frist',
        'copyLink': 'Link kopieren',
        'linkCopied': 'Stipendien-Link in die Zwischenablage kopiert',
        'share': 'Teilen',
        'searchPlaceholder': 'Stipendium, Universität oder Land suchen...',
        'allRegions': 'Alle Regionen',
        'globalScholarships': 'Globale Stipendien',
        'globalScholarshipsDesc': 'Entdecken Sie internationale Studienförderungen',
        'availableOpportunities': 'Verfügbare Möglichkeiten',
        'noScholarshipsFound': 'Keine passenden Stipendien gefunden.',
        'degreeLevel': 'Abschlussstufe',
        'institution': 'Universität / Institution',
        'location': 'Standort',
      },
      'fr': {
        'scholarshipDetails': 'Détails de la bourse',
        'deadline': 'Date limite de candidature',
        'overview': 'Aperçu et objectifs',
        'eligibilityCriteria': "Critères d'éligibilité",
        'requiredDocuments': 'Documents requis',
        'applyNow': 'Postuler maintenant',
        'translateTo': 'Traduire en {lang}',
        'showOriginal': "Afficher l'original",
        'translatedByGoogle': 'Traduit par Google',
        'translating': 'Traduction de la bourse...',
        'verifiedOpportunity': 'Bourse internationale vérifiée',
        'openDeadline': 'Date limite ouverte',
        'copyLink': 'Copier le lien',
        'linkCopied': 'Lien de la bourse copié dans le presse-papiers',
        'share': 'Partager',
        'searchPlaceholder': 'Rechercher une bourse, université, pays...',
        'allRegions': 'Toutes les régions',
        'globalScholarships': 'Bourses mondiales',
        'globalScholarshipsDesc': "Découvrez des opportunités d'études internationales",
        'availableOpportunities': 'Opportunités disponibles',
        'noScholarshipsFound': 'Aucune bourse ne correspond à vos critères.',
        'degreeLevel': 'Niveau détudes',
        'institution': 'Université / Établissement',
        'location': 'Lieu',
      },
      'ur': {
        'scholarshipDetails': 'وظیفے کی تفصیلات',
        'deadline': 'درخواست کی آخری تاریخ',
        'overview': 'وظیفے کا جائزہ اور تفصیلات',
        'eligibilityCriteria': 'اہلیت کے شرائط اور معیار',
        'requiredDocuments': 'مطلوبہ دستاویزات',
        'applyNow': 'ابھی درخواست دیں',
        'translateTo': '{lang} میں ترجمہ کریں',
        'showOriginal': 'اصل دکھائیں',
        'translatedByGoogle': 'گوگل کی طرف سے ترجمہ کردہ',
        'translating': 'وظیفہ ترجمہ کیا جا رہا ہے...',
        'verifiedOpportunity': 'تصدیق شدہ بین الاقوامی گرانٹ',
        'openDeadline': 'کھلی ڈیڈ لائن',
        'copyLink': 'لنک کاپی کریں',
        'linkCopied': 'لنک کاپی ہو گیا',
        'share': 'شیئر کریں',
        'searchPlaceholder': 'اسکالرشپ، یونیورسٹی یا ملک تلاش کریں...',
        'allRegions': 'تمام خطے',
        'globalScholarships': 'عالمی وظائف',
        'globalScholarshipsDesc': 'بین الاقوامی سطح پر فنڈڈ تعلیمی مواقع تلاش کریں',
        'availableOpportunities': 'دستیاب مواقع',
        'noScholarshipsFound': 'کوئی اسکالرشپ نہیں ملی۔',
        'degreeLevel': 'تعلیمی درجہ',
        'institution': 'یونیورسٹی / ادارہ',
        'location': 'مقام',
      },
    };

    final lang = dict.containsKey(langCode) ? langCode : 'en';
    String str = dict[lang]?[key] ?? dict['en']?[key] ?? key;

    if (params != null) {
      params.forEach((k, v) {
        str = str.replaceAll('{$k}', v);
      });
    }
    return str;
  }
}

class ScholarshipItem {
  final String id;
  final String title;
  final String language;
  final String continent;
  final String country;
  final String university;
  final String degreeLevel;
  final String deadline;
  final String description;
  final String eligibilityCriteria;
  final String requiredDocuments;
  final String? applyLink;
  final String? coverImage;

  ScholarshipItem({
    required this.id,
    required this.title,
    required this.language,
    required this.continent,
    required this.country,
    required this.university,
    required this.degreeLevel,
    required this.deadline,
    required this.description,
    required this.eligibilityCriteria,
    required this.requiredDocuments,
    this.applyLink,
    this.coverImage,
  });

  factory ScholarshipItem.fromJson(Map<String, dynamic> json) {
    return ScholarshipItem(
      id: json['id']?.toString() ?? '',
      title: json['title']?.toString() ?? 'International Academic Scholarship',
      language: json['language']?.toString().toLowerCase() ?? 'en',
      continent: json['continent']?.toString() ?? 'Global',
      country: json['country']?.toString() ?? 'International',
      university: json['university']?.toString() ?? 'Prestigious University',
      degreeLevel: json['degree_level']?.toString() ?? 'Undergraduate / Postgraduate',
      deadline: json['deadline']?.toString() ?? 'Open Deadline',
      description: json['description']?.toString() ?? 'No detailed description available.',
      eligibilityCriteria: json['eligibility_criteria']?.toString() ?? 'Standard admission criteria apply.',
      requiredDocuments: json['required_documents']?.toString() ?? 'Academic transcripts and valid passport required.',
      applyLink: json['apply_link']?.toString(),
      coverImage: json['cover_image']?.toString(),
    );
  }
}

// ================= MAGAZINE-GRADE SCHOLARSHIP DETAIL SCREEN WITH GOOGLE TRANSLATE =================
class ScholarshipDetailScreen extends StatefulWidget {
  final ScholarshipItem scholarship;

  const ScholarshipDetailScreen({super.key, required this.scholarship});

  @override
  State<ScholarshipDetailScreen> createState() => _ScholarshipDetailScreenState();
}

class _ScholarshipDetailScreenState extends State<ScholarshipDetailScreen> {
  // Brand color palette
  static const Color brandPrimary = Color(0xFF6C5CE7);
  static const Color brandAccent = Color(0xFF4F46E5);
  static const Color surfaceWhite = Color(0xFFFFFFFF);
  static const Color backgroundLight = Color(0xFFF8F9FE);
  static const Color textDark = Color(0xFF0F172A);
  static const Color textBody = Color(0xFF334155);
  static const Color textGrey = Color(0xFF64748B);
  static const Color cardBorder = Color(0xFFE2E8F0);
  static const Color emeraldGreen = Color(0xFF10B981);

  bool _isTranslating = false;
  bool _isTranslated = false;

  String _translatedTitle = '';
  String _translatedDescription = '';
  String _translatedEligibility = '';
  String _translatedDocuments = '';
  String _translatedUniversity = '';

  String get _currentLangCode => LanguageService.instance.currentLanguageCode;
  String get _currentLangName => LanguageService.instance.currentLanguage.name;

  String _s(String key, {Map<String, String>? params}) =>
      _ScholarshipStrings.get(key, _currentLangCode, params: params);

  @override
  void initState() {
    super.initState();
    // Auto-translate if user's app language is not English or source language
    if (_currentLangCode != 'en' && _currentLangCode != widget.scholarship.language.toLowerCase()) {
      _triggerAutoTranslate();
    }
  }

  Future<void> _triggerAutoTranslate() async {
    if (_isTranslating || _isTranslated) return;
    setState(() => _isTranslating = true);

    try {
      final targetLang = _currentLangCode;

      final results = await Future.wait([
        GoogleTranslateService.instance.translate(
          widget.scholarship.title,
          targetLang: targetLang,
        ),
        GoogleTranslateService.instance.translate(
          widget.scholarship.description,
          targetLang: targetLang,
        ),
        GoogleTranslateService.instance.translate(
          widget.scholarship.eligibilityCriteria,
          targetLang: targetLang,
        ),
        GoogleTranslateService.instance.translate(
          widget.scholarship.requiredDocuments,
          targetLang: targetLang,
        ),
        GoogleTranslateService.instance.translate(
          widget.scholarship.university,
          targetLang: targetLang,
        ),
      ]);

      if (mounted) {
        setState(() {
          _translatedTitle = results[0];
          _translatedDescription = results[1];
          _translatedEligibility = results[2];
          _translatedDocuments = results[3];
          _translatedUniversity = results[4];
          _isTranslated = true;
          _isTranslating = false;
        });
      }
    } catch (e) {
      debugPrint('Error auto-translating scholarship: $e');
      if (mounted) setState(() => _isTranslating = false);
    }
  }

  void _toggleTranslation() {
    HapticFeedback.lightImpact();
    if (_isTranslated) {
      setState(() => _isTranslated = false);
    } else {
      if (_translatedTitle.isNotEmpty) {
        setState(() => _isTranslated = true);
      } else {
        _triggerAutoTranslate();
      }
    }
  }

  Future<void> _launchURL(String urlString) async {
    final Uri url = Uri.parse(urlString);
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      debugPrint('Could not launch $urlString');
    }
  }

  void _shareScholarship(String title) {
    HapticFeedback.lightImpact();
    Clipboard.setData(ClipboardData(
      text: "$title\n${widget.scholarship.university} • ${widget.scholarship.country}\nhttps://safiacademy.org/scholarships/${widget.scholarship.id}",
    ));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.check_circle_rounded, color: Colors.white, size: 20),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                _s('linkCopied'),
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
              ),
            ),
          ],
        ),
        backgroundColor: brandAccent,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  List<String> _parseLines(String raw) {
    if (raw.trim().isEmpty) return [];
    return raw
        .split('\n')
        .map((l) => l.replaceFirst(RegExp(r'^[•\-\*\d+\.]\s*'), '').trim())
        .where((l) => l.isNotEmpty)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.scholarship;

    final displayTitle = _isTranslated && _translatedTitle.isNotEmpty ? _translatedTitle : s.title;
    final displayDescription = _isTranslated && _translatedDescription.isNotEmpty ? _translatedDescription : s.description;
    final displayEligibility = _isTranslated && _translatedEligibility.isNotEmpty ? _translatedEligibility : s.eligibilityCriteria;
    final displayDocuments = _isTranslated && _translatedDocuments.isNotEmpty ? _translatedDocuments : s.requiredDocuments;
    final displayUniversity = _isTranslated && _translatedUniversity.isNotEmpty ? _translatedUniversity : s.university;

    final criteriaList = _parseLines(displayEligibility);
    final documentsList = _parseLines(displayDocuments);
    final descriptionParagraphs = displayDescription.split('\n\n').where((p) => p.trim().isNotEmpty).toList();

    final screenWidth = MediaQuery.of(context).size.width;
    final isTabletOrDesktop = screenWidth >= 700;
    final horizontalPadding = isTabletOrDesktop ? 32.0 : 16.0;

    return Scaffold(
      backgroundColor: backgroundLight,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          // 1. PINNED COLLAPSIBLE SLIVER APP BAR
          SliverAppBar(
            expandedHeight: 260.0,
            pinned: true,
            stretch: true,
            elevation: 0.5,
            backgroundColor: surfaceWhite,
            scrolledUnderElevation: 2,
            leading: Container(
              margin: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.45),
                shape: BoxShape.circle,
              ),
              child: IconButton(
                icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white, size: 18),
                tooltip: 'Back',
                onPressed: () => Navigator.of(context).maybePop(),
              ),
            ),
            actions: [
              // Google Translate Toggle Pill
              Container(
                margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
                decoration: BoxDecoration(
                  color: _isTranslated ? brandPrimary : Colors.black.withValues(alpha: 0.45),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: InkWell(
                  borderRadius: BorderRadius.circular(20),
                  onTap: _isTranslating ? null : _toggleTranslation,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (_isTranslating)
                          const SizedBox(
                            width: 14,
                            height: 14,
                            child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                          )
                        else
                          Icon(
                            _isTranslated ? Icons.translate_rounded : Icons.g_translate_rounded,
                            color: Colors.white,
                            size: 17,
                          ),
                        const SizedBox(width: 5),
                        Text(
                          _isTranslated ? _s('showOriginal') : _s('translateTo', params: {'lang': _currentLangName}),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // Share Button
              Container(
                margin: const EdgeInsets.only(top: 8, bottom: 8, left: 4, right: 12),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.45),
                  shape: BoxShape.circle,
                ),
                child: IconButton(
                  icon: const Icon(Icons.share_rounded, color: Colors.white, size: 19),
                  tooltip: _s('share'),
                  onPressed: () => _shareScholarship(displayTitle),
                ),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              stretchModes: const [
                StretchMode.zoomBackground,
                StretchMode.blurBackground,
              ],
              background: Stack(
                fit: StackFit.expand,
                children: [
                  if (s.coverImage != null && s.coverImage!.trim().isNotEmpty)
                    FastCachedImage(
                      imageUrl: s.coverImage!.trim(),
                      width: double.infinity,
                      height: 260,
                      fit: BoxFit.cover,
                      memCacheWidth: 800,
                      errorWidget: _buildFallbackBanner(),
                    )
                  else
                    _buildFallbackBanner(),

                  // Luxury gradient overlay
                  DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.black.withValues(alpha: 0.65),
                          Colors.transparent,
                          Colors.black.withValues(alpha: 0.45),
                        ],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        stops: const [0.0, 0.45, 1.0],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // 2. SCHOLARSHIP BODY & LUXURY SECTION CARDS
          SliverToBoxAdapter(
            child: Center(
              child: ConstrainedBox(
                constraints: BoxConstraints(maxWidth: isTabletOrDesktop ? 1100 : 860),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: horizontalPadding,
                    vertical: 24,
                  ),
                  child: isTabletOrDesktop && screenWidth >= 800
                      ? Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Left Main Column (Flex 6)
                            Expanded(
                              flex: 6,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // Badge Wrap: Country, Degree, Continent, Google Translated
                                  Wrap(
                                    spacing: 8,
                                    runSpacing: 8,
                                    children: [
                                      _buildBadge(
                                        "${s.country} • ${s.degreeLevel}",
                                        brandPrimary,
                                        brandPrimary.withValues(alpha: 0.1),
                                        icon: Icons.school_rounded,
                                      ),
                                      _buildBadge(
                                        s.continent,
                                        textGrey,
                                        cardBorder,
                                        icon: Icons.public_rounded,
                                      ),
                                      if (_isTranslated)
                                        _buildBadge(
                                          _s('translatedByGoogle'),
                                          emeraldGreen,
                                          emeraldGreen.withValues(alpha: 0.12),
                                          icon: Icons.check_circle_rounded,
                                        ),
                                    ],
                                  ),
                                  const SizedBox(height: 16),

                                  // Scholarship Main Title
                                  SelectableText(
                                    displayTitle,
                                    style: const TextStyle(
                                      color: textDark,
                                      fontSize: 24,
                                      fontWeight: FontWeight.w900,
                                      height: 1.35,
                                      letterSpacing: -0.2,
                                    ),
                                  ),
                                  const SizedBox(height: 22),

                                  // OVERVIEW SECTION CARD
                                  _buildOverviewCard(descriptionParagraphs),
                                  const SizedBox(height: 20),

                                  // ELIGIBILITY CRITERIA SECTION CARD
                                  _buildEligibilityCard(criteriaList, displayEligibility),
                                ],
                              ),
                            ),
                            const SizedBox(width: 28),

                            // Right Sidebar Column (350px)
                            SizedBox(
                              width: 350,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  // Institution & Deadline Highlight Card
                                  _buildInstitutionCard(displayUniversity, s.deadline),
                                  const SizedBox(height: 20),

                                  // REQUIRED DOCUMENTS SECTION CARD
                                  _buildDocumentsCard(documentsList, displayDocuments),
                                  const SizedBox(height: 24),

                                  // APPLY NOW BUTTON
                                  if (s.applyLink != null && s.applyLink!.trim().isNotEmpty)
                                    SizedBox(
                                      width: double.infinity,
                                      child: ElevatedButton(
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: brandPrimary,
                                          foregroundColor: Colors.white,
                                          elevation: 4,
                                          shadowColor: brandPrimary.withValues(alpha: 0.4),
                                          padding: const EdgeInsets.symmetric(vertical: 16),
                                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                                        ),
                                        onPressed: () => _launchURL(s.applyLink!),
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            const Icon(Icons.rocket_launch_rounded, size: 20),
                                            const SizedBox(width: 8),
                                            Text(
                                              _s('applyNow'),
                                              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w900),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                            ),
                          ],
                        )
                      : Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Badge Wrap: Country, Degree, Continent, Google Translated
                            Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: [
                                _buildBadge(
                                  "${s.country} • ${s.degreeLevel}",
                                  brandPrimary,
                                  brandPrimary.withValues(alpha: 0.1),
                                  icon: Icons.school_rounded,
                                ),
                                _buildBadge(
                                  s.continent,
                                  textGrey,
                                  cardBorder,
                                  icon: Icons.public_rounded,
                                ),
                                if (_isTranslated)
                                  _buildBadge(
                                    _s('translatedByGoogle'),
                                    emeraldGreen,
                                    emeraldGreen.withValues(alpha: 0.12),
                                    icon: Icons.check_circle_rounded,
                                  ),
                              ],
                            ),
                            const SizedBox(height: 16),

                            // Scholarship Main Title
                            SelectableText(
                              displayTitle,
                              style: const TextStyle(
                                color: textDark,
                                fontSize: 21,
                                fontWeight: FontWeight.w900,
                                height: 1.35,
                                letterSpacing: -0.2,
                              ),
                            ),
                            const SizedBox(height: 16),

                            // Institution & Deadline Highlight Card
                            _buildInstitutionCard(displayUniversity, s.deadline),
                            const SizedBox(height: 22),

                            // OVERVIEW SECTION CARD
                            _buildOverviewCard(descriptionParagraphs),
                            const SizedBox(height: 18),

                            // ELIGIBILITY CRITERIA SECTION CARD
                            _buildEligibilityCard(criteriaList, displayEligibility),
                            const SizedBox(height: 18),

                            // REQUIRED DOCUMENTS SECTION CARD
                            _buildDocumentsCard(documentsList, displayDocuments),
                            const SizedBox(height: 28),

                            // APPLY NOW BUTTON
                            if (s.applyLink != null && s.applyLink!.trim().isNotEmpty)
                              SizedBox(
                                width: double.infinity,
                                child: ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: brandPrimary,
                                    foregroundColor: Colors.white,
                                    elevation: 4,
                                    shadowColor: brandPrimary.withValues(alpha: 0.4),
                                    padding: const EdgeInsets.symmetric(vertical: 16),
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                                  ),
                                  onPressed: () => _launchURL(s.applyLink!),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      const Icon(Icons.rocket_launch_rounded, size: 20),
                                      const SizedBox(width: 8),
                                      Text(
                                        _s('applyNow'),
                                        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w900),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            const SizedBox(height: 48),
                          ],
                        ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBadge(String text, Color textColor, Color bgColor, {IconData? icon}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 5.5),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: textColor.withValues(alpha: 0.25), width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 13, color: textColor),
            const SizedBox(width: 5),
          ],
          Text(
            text,
            style: TextStyle(color: textColor, fontSize: 11, fontWeight: FontWeight.w800),
          ),
        ],
      ),
    );
  }

  Widget _buildInstitutionCard(String university, String deadline) {
    final cleanDeadline = deadline.split('T')[0];
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: surfaceWhite,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: cardBorder, width: 1.2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [brandPrimary, brandAccent],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(Icons.account_balance_rounded, color: Colors.white, size: 22),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        university,
                        style: const TextStyle(
                          color: textDark,
                          fontSize: 14,
                          fontWeight: FontWeight.w900,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: 4),
                    const Icon(Icons.verified_rounded, size: 15, color: Color(0xFF38BDF8)),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(Icons.event_available_rounded, size: 13, color: textGrey),
                    const SizedBox(width: 4),
                    Text(
                      "${_s('deadline')}: ",
                      style: const TextStyle(color: textGrey, fontSize: 11, fontWeight: FontWeight.w600),
                    ),
                    Text(
                      cleanDeadline.isNotEmpty ? cleanDeadline : _s('openDeadline'),
                      style: const TextStyle(
                        color: brandAccent,
                        fontSize: 11.5,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOverviewCard(List<String> paragraphs) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: surfaceWhite,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: cardBorder, width: 1.2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Bar
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
            decoration: const BoxDecoration(
              color: Color(0xFFF8FAFC),
              borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
              border: Border(bottom: BorderSide(color: cardBorder, width: 1)),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: brandPrimary.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(Icons.article_rounded, size: 18, color: brandPrimary),
                ),
                const SizedBox(width: 10),
                Text(
                  _s('overview'),
                  style: const TextStyle(
                    color: textDark,
                    fontSize: 14,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ],
            ),
          ),

          // Content Paragraphs wrapped in clean boxes
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: paragraphs.isNotEmpty
                  ? paragraphs.map((p) => Container(
                        width: double.infinity,
                        margin: const EdgeInsets.only(bottom: 10),
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF8FAFC),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: cardBorder, width: 1),
                        ),
                        child: SelectableText(
                          p.trim(),
                          style: const TextStyle(
                            color: textBody,
                            fontSize: 14,
                            height: 1.8,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      )).toList()
                  : [
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF8FAFC),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: const Text('No description provided.', style: TextStyle(color: textGrey)),
                      ),
                    ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEligibilityCard(List<String> criteria, String fallback) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: surfaceWhite,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: cardBorder, width: 1.2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Bar
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
            decoration: const BoxDecoration(
              color: Color(0xFFF8FAFC),
              borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
              border: Border(bottom: BorderSide(color: cardBorder, width: 1)),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: emeraldGreen.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(Icons.verified_user_rounded, size: 18, color: emeraldGreen),
                ),
                const SizedBox(width: 10),
                Text(
                  _s('eligibilityCriteria'),
                  style: const TextStyle(
                    color: textDark,
                    fontSize: 14,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ],
            ),
          ),

          // Items parsed into luxury checkmark cards
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: criteria.isNotEmpty
                  ? criteria.map((item) => Container(
                        margin: const EdgeInsets.only(bottom: 10),
                        padding: const EdgeInsets.all(13),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF8FAFC),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: cardBorder, width: 1),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              margin: const EdgeInsets.only(top: 2),
                              padding: const EdgeInsets.all(4),
                              decoration: BoxDecoration(
                                color: emeraldGreen.withValues(alpha: 0.15),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(Icons.check_rounded, size: 12, color: emeraldGreen),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: SelectableText(
                                item,
                                style: const TextStyle(
                                  color: textDark,
                                  fontSize: 13.5,
                                  height: 1.6,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                      )).toList()
                  : [
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF8FAFC),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: SelectableText(fallback, style: const TextStyle(color: textBody, fontSize: 13.5)),
                      ),
                    ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDocumentsCard(List<String> docs, String fallback) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: surfaceWhite,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: cardBorder, width: 1.2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Bar
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
            decoration: const BoxDecoration(
              color: Color(0xFFF8FAFC),
              borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
              border: Border(bottom: BorderSide(color: cardBorder, width: 1)),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: const Color(0xFF0EA5E9).withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(Icons.folder_shared_rounded, size: 18, color: Color(0xFF0EA5E9)),
                ),
                const SizedBox(width: 10),
                Text(
                  _s('requiredDocuments'),
                  style: const TextStyle(
                    color: textDark,
                    fontSize: 14,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ],
            ),
          ),

          // Items parsed into document cards
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: docs.isNotEmpty
                  ? docs.map((doc) => Container(
                        margin: const EdgeInsets.only(bottom: 10),
                        padding: const EdgeInsets.all(13),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF8FAFC),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: cardBorder, width: 1),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              margin: const EdgeInsets.only(top: 2),
                              padding: const EdgeInsets.all(4),
                              decoration: BoxDecoration(
                                color: const Color(0xFF0EA5E9).withValues(alpha: 0.15),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(Icons.description_outlined, size: 12, color: Color(0xFF0EA5E9)),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: SelectableText(
                                doc,
                                style: const TextStyle(
                                  color: textDark,
                                  fontSize: 13.5,
                                  height: 1.6,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                      )).toList()
                  : [
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF8FAFC),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: SelectableText(fallback, style: const TextStyle(color: textBody, fontSize: 13.5)),
                      ),
                    ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFallbackBanner() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF4F46E5), brandPrimary],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.school_rounded, size: 64, color: Colors.white.withValues(alpha: 0.4)),
            const SizedBox(height: 8),
            Text(
              _s('verifiedOpportunity'),
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.85),
                fontSize: 13,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ================= SCHOLARSHIPS LIST SCREEN WITH SKELETON & MULTI-LINGUAL CARDS =================
class ScholarshipsScreen extends StatefulWidget {
  const ScholarshipsScreen({super.key});

  @override
  State<ScholarshipsScreen> createState() => _ScholarshipsScreenState();
}

class _ScholarshipsScreenState extends State<ScholarshipsScreen> {
  final supabase = Supabase.instance.client;
  bool isLoading = true;
  List<ScholarshipItem> allScholarships = [];
  Map<String, String> translatedTitles = {};

  String selectedRegion = "All";
  List<String> regions = ["All"];
  String searchQuery = "";
  final TextEditingController _searchController = TextEditingController();

  static const Color brandPrimary = Color(0xFF6C5CE7);
  static const Color brandAccent = Color(0xFF4F46E5);
  static const Color cardSurface = Color(0xFFFFFFFF);
  static const Color surfaceWhite = Color(0xFFF8F9FE);
  static const Color textDark = Color(0xFF0F172A);
  static const Color textGrey = Color(0xFF64748B);
  static const Color cardBorder = Color(0xFFE2E8F0);

  String get _currentLangCode => LanguageService.instance.currentLanguageCode;

  String _s(String key, {Map<String, String>? params}) =>
      _ScholarshipStrings.get(key, _currentLangCode, params: params);

  @override
  void initState() {
    super.initState();
    _fetchScholarships();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _fetchScholarships() async {
    setState(() => isLoading = true);
    try {
      final response = await supabase.from("scholarships").select("*").order('created_at', ascending: false);

      final currentLang = _currentLangCode;
      final parsedList = (response as List).map((s) => ScholarshipItem.fromJson(s)).toList();

      // Show scholarships matching language, or fallback to all scholarships
      final localizedList = parsedList.where((item) => item.language == currentLang).toList();
      allScholarships = localizedList.isNotEmpty ? localizedList : parsedList;

      Set<String> regionSet = {"All"};
      for (var item in allScholarships) {
        if (item.continent.isNotEmpty) {
          regionSet.add(item.continent);
        }
      }
      regions = regionSet.toList();

      // Auto-translate titles in the background for non-English users
      if (currentLang != 'en') {
        _translateTitlesInBackground(allScholarships, currentLang);
      }
    } catch (e) {
      debugPrint("Error fetching scholarships: $e");
    } finally {
      if (mounted) setState(() => isLoading = false);
    }
  }

  Future<void> _translateTitlesInBackground(List<ScholarshipItem> items, String targetLang) async {
    for (final item in items) {
      if (!mounted) break;
      if (item.language != targetLang) {
        try {
          final t = await GoogleTranslateService.instance.translate(item.title, targetLang: targetLang);
          if (mounted && t != item.title) {
            setState(() {
              translatedTitles[item.id] = t;
            });
          }
        } catch (_) {}
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final filteredScholarships = allScholarships.where((s) {
      final matchesRegion = selectedRegion == "All" || s.continent.toLowerCase() == selectedRegion.toLowerCase();
      final titleToSearch = (translatedTitles[s.id] ?? s.title).toLowerCase();
      final matchesSearch = searchQuery.isEmpty ||
          titleToSearch.contains(searchQuery.toLowerCase()) ||
          s.university.toLowerCase().contains(searchQuery.toLowerCase()) ||
          s.country.toLowerCase().contains(searchQuery.toLowerCase());
      return matchesRegion && matchesSearch;
    }).toList();

    final screenWidth = MediaQuery.of(context).size.width;
    final isTablet = screenWidth >= 700;

    return Scaffold(
      backgroundColor: surfaceWhite,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(isTablet ? 28 : 16),
          physics: const BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Premium Header
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.white, const Color(0xFFF1F5F9)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: brandPrimary.withValues(alpha: 0.15), width: 1.5),
                  boxShadow: [
                    BoxShadow(
                      color: brandPrimary.withValues(alpha: 0.05),
                      blurRadius: 16,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [brandPrimary, brandAccent],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Icon(Icons.school_rounded, color: Colors.white, size: 24),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _s('globalScholarships'),
                            style: const TextStyle(fontSize: 16.5, fontWeight: FontWeight.w900, color: textDark),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            _s('globalScholarshipsDesc'),
                            style: const TextStyle(fontSize: 11, color: textGrey, fontWeight: FontWeight.w500),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Search Bar
              Container(
                decoration: BoxDecoration(
                  color: cardSurface,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: cardBorder, width: 1.2),
                ),
                child: TextField(
                  controller: _searchController,
                  onChanged: (val) => setState(() => searchQuery = val),
                  style: const TextStyle(fontSize: 13, color: textDark),
                  decoration: InputDecoration(
                    hintText: _s('searchPlaceholder'),
                    hintStyle: const TextStyle(color: textGrey, fontSize: 12),
                    prefixIcon: const Icon(Icons.search_rounded, color: brandPrimary, size: 20),
                    suffixIcon: searchQuery.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear_rounded, size: 18, color: textGrey),
                            onPressed: () {
                              _searchController.clear();
                              setState(() => searchQuery = '');
                            },
                          )
                        : null,
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                  ),
                ),
              ),
              const SizedBox(height: 14),

              // Region Filter Pills
              if (regions.isNotEmpty) ...[
                SizedBox(
                  height: 36,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: regions.length,
                    separatorBuilder: (_, _) => const SizedBox(width: 6),
                    itemBuilder: (context, index) {
                      final reg = regions[index];
                      final isSelected = selectedRegion == reg;
                      final label = reg == "All" ? _s('allRegions') : reg;
                      return GestureDetector(
                        onTap: () => setState(() => selectedRegion = reg),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            gradient: isSelected
                                ? const LinearGradient(
                                    colors: [brandPrimary, brandAccent],
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                  )
                                : null,
                            color: isSelected ? null : Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: isSelected ? Colors.transparent : cardBorder,
                              width: 1.2,
                            ),
                          ),
                          child: Text(
                            label,
                            style: TextStyle(
                              color: isSelected ? Colors.white : textDark,
                              fontSize: 11,
                              fontWeight: isSelected ? FontWeight.w900 : FontWeight.w600,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 16),
              ],

              const UnityAdBannerWidget(margin: EdgeInsets.only(bottom: 14)),

              // Section Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    _s('availableOpportunities'),
                    style: const TextStyle(color: textDark, fontWeight: FontWeight.w900, fontSize: 14),
                  ),
                  Text(
                    "${filteredScholarships.length}",
                    style: const TextStyle(color: brandPrimary, fontWeight: FontWeight.w900, fontSize: 13),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // Content or Shimmer Skeleton
              isLoading
                  ? _buildScholarshipSkeleton()
                  : filteredScholarships.isNotEmpty
                      ? (isTablet
                          ? GridView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: filteredScholarships.length,
                              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: screenWidth >= 1150 ? 3 : 2,
                                crossAxisSpacing: 16,
                                mainAxisSpacing: 16,
                                mainAxisExtent: 275,
                              ),
                              itemBuilder: (context, index) => _buildScholarshipCard(filteredScholarships[index]),
                            )
                          : ListView.separated(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: filteredScholarships.length,
                              separatorBuilder: (_, _) => const SizedBox(height: 14),
                              itemBuilder: (context, index) => _buildScholarshipCard(filteredScholarships[index]),
                            ))
                      : Container(
                          padding: const EdgeInsets.all(36),
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: cardSurface,
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(color: cardBorder, width: 1.2),
                          ),
                          child: Column(
                            children: [
                              Icon(Icons.school_outlined, size: 48, color: textGrey.withValues(alpha: 0.5)),
                              const SizedBox(height: 10),
                              Text(
                                _s('noScholarshipsFound'),
                                style: const TextStyle(color: textGrey, fontSize: 12, fontWeight: FontWeight.bold),
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildScholarshipCard(ScholarshipItem sch) {
    final title = translatedTitles[sch.id] ?? sch.title;
    final cleanDeadline = sch.deadline.split('T')[0];

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ScholarshipDetailScreen(scholarship: sch),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: cardSurface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: cardBorder, width: 1.2),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.02),
              blurRadius: 10,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (sch.coverImage != null && sch.coverImage!.isNotEmpty)
              ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(19)),
                child: FastCachedImage(
                  imageUrl: sch.coverImage!,
                  height: 130,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  memCacheWidth: 600,
                  errorWidget: _buildCardFallbackImage(),
                ),
              ),
            Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Align(
                          alignment: AlignmentDirectional.centerStart,
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                            decoration: BoxDecoration(
                              color: brandPrimary.withValues(alpha: 0.08),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              "${sch.country} • ${sch.degreeLevel}",
                              style: const TextStyle(
                                color: brandPrimary,
                                fontSize: 10,
                                fontWeight: FontWeight.w800,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        cleanDeadline.isNotEmpty ? cleanDeadline : _s('openDeadline'),
                        style: const TextStyle(
                          color: brandAccent,
                          fontSize: 10,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    title,
                    style: const TextStyle(
                      color: textDark,
                      fontWeight: FontWeight.w900,
                      fontSize: 14,
                      height: 1.35,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.account_balance_outlined, size: 12, color: textGrey),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          sch.university,
                          style: const TextStyle(
                            color: textGrey,
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCardFallbackImage() {
    return Container(
      height: 130,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF4F46E5), brandPrimary],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Center(
        child: Icon(Icons.school_rounded, color: Colors.white.withValues(alpha: 0.5), size: 40),
      ),
    );
  }

  Widget _buildScholarshipSkeleton() {
    return Column(
      children: List.generate(
        3,
        (i) => Container(
          margin: const EdgeInsets.only(bottom: 14),
          height: 180,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: cardBorder),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 100,
                decoration: BoxDecoration(
                  color: const Color(0xFFF1F5F9),
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(19)),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(height: 14, width: 140, color: const Color(0xFFF1F5F9)),
                    const SizedBox(height: 8),
                    Container(height: 12, width: double.infinity, color: const Color(0xFFF1F5F9)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}