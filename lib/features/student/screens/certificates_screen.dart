import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gal/gal.dart';
import 'package:path_provider/path_provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../core/services/language_service.dart';
import '../../auth/screens/login_screen.dart';
import 'certificates_detail_screen.dart';

/// Certificate data model
class CertificateItem {
  final String id;
  final String courseTitle;
  final String certificateCode;
  final String issueDate;
  final String? certificateUrl;
  final String studentName;
  final String? instructorName;
  final String? grade;

  CertificateItem({
    required this.id,
    required this.courseTitle,
    required this.certificateCode,
    required this.issueDate,
    this.certificateUrl,
    required this.studentName,
    this.instructorName,
    this.grade,
  });

  factory CertificateItem.fromJson(
    Map<String, dynamic> json,
    String courseTitle,
    String studentName,
  ) {
    return CertificateItem(
      id: json['id']?.toString() ?? '',
      courseTitle: courseTitle,
      certificateCode: json['certificate_code'] ?? 'SAF-CERT-000',
      issueDate: json['issue_date'] ?? '',
      certificateUrl: json['certificate_url'],
      studentName:
          (json['student_name'] ?? studentName).toString().trim().isNotEmpty
          ? (json['student_name'] ?? studentName).toString().trim()
          : 'Student',
      instructorName:
          json['instructor_name'] ?? json['courses']?['instructor_name'],
      grade: json['grade']?.toString(),
    );
  }
}

/// 19-Language Dictionary for Certificates Screen
class _CertListStrings {
  static String get(
    String key,
    String langCode, {
    Map<String, String>? params,
  }) {
    final Map<String, Map<String, String>> dict = {
      'en': {
        'myCertificates': 'Official Certificates',
        'myCertificatesDesc':
            'Verified credentials issued by Safi Academy faculty',
        'issuedTo': 'Issued to',
        'credentialId': 'Credential ID',
        'issueDate': 'Issued on',
        'viewCertificate': 'View Certificate',
        'download': 'Download',
        'downloadSuccess': 'Certificate downloaded successfully',
        'savedTo': 'Saved to: {file}',
        'searchPlaceholder': 'Search certificates by course or ID...',
        'noCertificatesFound':
            'No official certificates found matching your search.',
        'emptyCertificatesTitle': 'No Certificates Issued Yet',
        'emptyCertificatesDesc':
            'When your instructor evaluates your completed course and issues your official credential, it will appear here exclusively for your account.',
        'loginRequiredTitle': 'Sign In to View Certificates',
        'loginRequiredDesc':
            'Please log in to your Safi Academy student account to access your personal certificates.',
        'signIn': 'Sign In',
        'share': 'Share',
        'copiedToClipboard': 'Certificate ID copied to clipboard',
        'totalEarned': 'Total Credentials',
      },
      'fa': {
        'myCertificates': 'گواهینامه‌های رسمی شما',
        'myCertificatesDesc':
            'مدارک معتبر و رسمی صادرشده توسط اساتید سافی آکادمی',
        'issuedTo': 'صادر شده برای',
        'credentialId': 'شناسه مدرک',
        'issueDate': 'تاریخ صدور',
        'viewCertificate': 'مشاهده مدرک',
        'download': 'دانلود مستقیم',
        'downloadSuccess': 'سرتیفیکت با موفقیت دانلود شد',
        'savedTo': 'ذخیره شد به نام: {file}',
        'searchPlaceholder': 'جستجوی مدرک با نام دوره یا شناسه...',
        'noCertificatesFound': 'هیچ مدرکی مطابق با جستجوی شما یافت نشد.',
        'emptyCertificatesTitle': 'هنوز گواهینامه‌ای صادر نشده است',
        'emptyCertificatesDesc':
            'پس از تکمیل دوره و بررسی تکالیف توسط استاد، مدرک رسمی شما صادر شده و منحصراً در این صفحه برای شما نمایش داده می‌شود.',
        'loginRequiredTitle': 'ورود به حساب کاربری',
        'loginRequiredDesc':
            'برای مشاهده مدارک و سرتیفیکت‌های اختصاصی خود، لطفاً وارد حساب دانشجویی خود شوید.',
        'signIn': 'ورود به حساب',
        'share': 'اشتراک‌گذاری',
        'copiedToClipboard': 'شناسه مدرک کپی شد',
        'totalEarned': 'مجموع مدارک',
      },
      'ps': {
        'myCertificates': 'ستاسو رسمي اسناد',
        'myCertificatesDesc':
            'د صافي اکاډمۍ د استادانو لخوا صادر شوي باوري اسناد',
        'issuedTo': 'ورکړل شوی د',
        'credentialId': 'د سند پیژندګلوي',
        'issueDate': 'د صدور نېټه',
        'viewCertificate': 'سند لیدل',
        'download': 'مستقیم ډاونلوډ',
        'downloadSuccess': 'سند په بریالیتوب سره ډاونلوډ شو',
        'savedTo': 'په دې نوم خوندي شو: {file}',
        'searchPlaceholder': 'د کورس په نوم یا پیژندګلوۍ سره لټون...',
        'noCertificatesFound': 'ستاسو د لټون مطابق هیڅ سند ونه موندل شو.',
        'emptyCertificatesTitle': 'تر اوسه هیڅ سند نه دی صادر شوی',
        'emptyCertificatesDesc':
            'د کورس له بشپړیدو او د استاد له کتنې وروسته به ستاسو رسمي سند دلته ستاسو لپاره ښکاره شي.',
        'loginRequiredTitle': 'حساب ته ننوتل',
        'loginRequiredDesc':
            'د خپلو شخصي اسنادو د لیدلو لپاره مهرباني وکړئ خپل حساب ته ننوځئ.',
        'signIn': 'ننوتل',
        'share': 'شریکول',
        'copiedToClipboard': 'د سند پیژندګلوي کاپي شوه',
        'totalEarned': 'ټول اسناد',
      },
      'ar': {
        'myCertificates': 'شهاداتك الرسمية',
        'myCertificatesDesc': 'وثائق معتمدة صادرة من أساتذة سافي أكاديمي',
        'issuedTo': 'صادرة إلى',
        'credentialCode': 'رمز الشهادة',
        'issueDate': 'تاريخ الإصدار',
        'viewCertificate': 'عرض الشهادة',
        'download': 'تحميل مباشر',
        'downloadSuccess': 'تم تحميل الشهادة بنجاح',
        'savedTo': 'تم الحفظ باسم: {file}',
        'searchPlaceholder': 'ابحث باسم الدورة أو الرمز...',
        'noCertificatesFound': 'لم يتم العثور على شهادات مطابقة.',
        'emptyCertificatesTitle': 'لا توجد شهادات صادرة بعد',
        'emptyCertificatesDesc':
            'بمجرد إكمال الدورة واعتمادها من قبل المعلم، ستظهر شهادتك الرسمية هنا حصرياً لحسابك.',
        'loginRequiredTitle': 'تسجيل الدخول مطلوب',
        'loginRequiredDesc': 'يرجى تسجيل الدخول للوصول إلى شهاداتك الشخصية.',
        'signIn': 'تسجيل الدخول',
        'share': 'مشاركة',
        'copiedToClipboard': 'تم نسخ رمز الشهادة',
        'totalEarned': 'مجموع الشهادات',
      },
      'tr': {
        'myCertificates': 'Resmi Sertifikalarınız',
        'myCertificatesDesc':
            'Safi Akademi eğitmenleri tarafından onaylanan belgeler',
        'issuedTo': 'Verilen Kişi',
        'credentialId': 'Sertifika No',
        'issueDate': 'Veriliş Tarihi',
        'viewCertificate': 'Sertifikayı Gör',
        'download': 'İndir',
        'downloadSuccess': 'Sertifika başarıyla indirildi',
        'savedTo': 'Kaydedildi: {file}',
        'searchPlaceholder': 'Kurs adı veya ID ile ara...',
        'noCertificatesFound': 'Aramanıza uygun sertifika bulunamadı.',
        'emptyCertificatesTitle': 'Henüz Sertifika Düzenlenmedi',
        'emptyCertificatesDesc':
            'Kurs tamamlandıktan ve eğitmen tarafından onaylandıktan sonra sertifikanız burada görünecektir.',
        'loginRequiredTitle': 'Giriş Yapın',
        'loginRequiredDesc':
            'Kişisel sertifikalarınıza erişmek için lütfen giriş yapın.',
        'signIn': 'Giriş Yap',
        'share': 'Paylaş',
        'copiedToClipboard': 'Sertifika numarası kopyalandı',
        'totalEarned': 'Toplam Belge',
      },
      'ru': {
        'myCertificates': 'Ваши официальные сертификаты',
        'myCertificatesDesc':
            'Подтвержденные дипломы от преподавателей Safi Academy',
        'issuedTo': 'Выдан на имя',
        'credentialId': 'Номер сертификата',
        'issueDate': 'Дата выдачи',
        'viewCertificate': 'Открыть сертификат',
        'download': 'Скачать',
        'downloadSuccess': 'Сертификат успешно скачан',
        'savedTo': 'Сохранен: {file}',
        'searchPlaceholder': 'Поиск по курсу или номеру...',
        'noCertificatesFound': 'Сертификаты не найдены.',
        'emptyCertificatesTitle': 'Сертификаты пока не выданы',
        'emptyCertificatesDesc':
            'После успешного завершения курса и проверки преподавателем ваш сертификат появится здесь.',
        'loginRequiredTitle': 'Требуется авторизация',
        'loginRequiredDesc':
            'Пожалуйста, войдите в свой аккаунт для доступа к сертификатам.',
        'signIn': 'Войти',
        'share': 'Поделиться',
        'copiedToClipboard': 'Номер сертификата скопирован',
        'totalEarned': 'Всего сертификатов',
      },
      'de': {
        'myCertificates': 'Offizielle Zertifikate',
        'myCertificatesDesc': 'Verifizierte Nachweise der Safi Academy',
        'issuedTo': 'Ausgestellt für',
        'credentialId': 'Zertifikats-ID',
        'issueDate': 'Ausgestellt am',
        'viewCertificate': 'Zertifikat ansehen',
        'download': 'Herunterladen',
        'downloadSuccess': 'Zertifikat erfolgreich heruntergeladen',
        'savedTo': 'Gespeichert als: {file}',
        'searchPlaceholder': 'Zertifikat suchen...',
        'noCertificatesFound': 'Keine Zertifikate gefunden.',
        'emptyCertificatesTitle': 'Noch keine Zertifikate ausgestellt',
        'emptyCertificatesDesc':
            'Sobald Ihr Kursleiter Ihre Leistungen bestätigt hat, erscheint Ihr Zertifikat hier.',
        'loginRequiredTitle': 'Anmeldung erforderlich',
        'loginRequiredDesc':
            'Bitte melden Sie sich an, um Ihre Zertifikate zu sehen.',
        'signIn': 'Anmelden',
        'share': 'Teilen',
        'copiedToClipboard': 'Zertifikats-ID kopiert',
        'totalEarned': 'Gesamtzertifikate',
      },
      'fr': {
        'myCertificates': 'Certificats Officiels',
        'myCertificatesDesc': 'Diplômes vérifiés délivrés par les professeurs',
        'issuedTo': 'Délivré à',
        'credentialId': 'Identifiant',
        'issueDate': 'Délivré le',
        'viewCertificate': 'Voir le certificat',
        'download': 'Télécharger',
        'downloadSuccess': 'Certificat téléchargé avec succès',
        'savedTo': 'Enregistré sous : {file}',
        'searchPlaceholder': 'Rechercher un certificat...',
        'noCertificatesFound': 'Aucun certificat trouvé.',
        'emptyCertificatesTitle': 'Aucun certificat pour le moment',
        'emptyCertificatesDesc':
            'Dès que votre formateur validera votre cours, votre certificat officiel apparaîtra ici.',
        'loginRequiredTitle': 'Connexion requise',
        'loginRequiredDesc':
            'Veuillez vous connecter pour accéder à vos certificats.',
        'signIn': 'Se connecter',
        'share': 'Partager',
        'copiedToClipboard': 'Identifiant copié',
        'totalEarned': 'Total des certificats',
      },
      'ur': {
        'myCertificates': 'آپ کی سرکاری اسناد',
        'myCertificatesDesc': 'صافی اکیڈمی کے اساتذہ کی طرف سے تصدیق شدہ اسناد',
        'issuedTo': 'جاری کردہ برائے',
        'credentialId': 'سند کا کوڈ',
        'issueDate': 'تاریخ اجراء',
        'viewCertificate': 'سند دیکھیں',
        'download': 'ڈاؤن لوڈ',
        'downloadSuccess': 'سند کامیابی سے ڈاؤن لوڈ ہو گئی',
        'savedTo': 'محفوظ ہوا: {file}',
        'searchPlaceholder': 'کورس یا کوڈ سے تلاش کریں...',
        'noCertificatesFound': 'کوئی سند نہیں ملی۔',
        'emptyCertificatesTitle': 'ابھی تک کوئی سند جاری نہیں ہوئی',
        'emptyCertificatesDesc':
            'کورس مکمل ہونے اور استاد کی منظوری کے بعد آپ کی سند یہاں دکھائی دے گی۔',
        'loginRequiredTitle': 'لاگ ان ضروری ہے',
        'loginRequiredDesc':
            'اپنی اسناد دیکھنے کے لیے براہ کرم اپنے اکاؤنٹ میں لاگ ان کریں۔',
        'signIn': 'لاگ ان کریں',
        'share': 'شیئر کریں',
        'copiedToClipboard': 'سند کا کوڈ کاپی ہو گیا',
        'totalEarned': 'کل اسناد',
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

class CertificatesScreen extends StatefulWidget {
  const CertificatesScreen({super.key});

  @override
  State<CertificatesScreen> createState() => _CertificatesScreenState();
}

class _CertificatesScreenState extends State<CertificatesScreen> {
  final supabase = Supabase.instance.client;
  bool isLoading = true;
  bool isGuest = false;
  List<CertificateItem> certificates = [];
  String studentName = 'Student';
  String searchQuery = '';
  final TextEditingController _searchController = TextEditingController();

  // Downloading state per certificate id
  final Set<String> _downloadingIds = {};

  static const Color brandPrimary = Color(0xFF6C5CE7);
  static const Color brandAccent = Color(0xFF4F46E5);
  static const Color cardSurface = Color(0xFFFFFFFF);
  static const Color surfaceWhite = Color(0xFFF8F9FE);
  static const Color textDark = Color(0xFF0F172A);
  static const Color textGrey = Color(0xFF64748B);
  static const Color cardBorder = Color(0xFFE2E8F0);
  static const Color emeraldGreen = Color(0xFF10B981);

  String get _currentLangCode => LanguageService.instance.currentLanguageCode;
  String _s(String key, {Map<String, String>? params}) =>
      _CertListStrings.get(key, _currentLangCode, params: params);

  @override
  void initState() {
    super.initState();
    _fetchCertificates();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  /// Strictly fetches certificates belonging ONLY to the currently signed-in student
  Future<void> _fetchCertificates() async {
    setState(() => isLoading = true);
    try {
      final user = supabase.auth.currentUser;
      if (user == null) {
        if (mounted) {
          setState(() {
            isGuest = true;
            certificates = [];
            isLoading = false;
          });
        }
        return;
      }

      isGuest = false;
      final userId = user.id;

      // 1. Fetch exact student profile name
      try {
        final profile = await supabase
            .from('profiles')
            .select('first_name, last_name')
            .eq('id', userId)
            .maybeSingle();

        if (profile != null) {
          final fn = (profile['first_name'] ?? '').toString().trim();
          final ln = (profile['last_name'] ?? '').toString().trim();
          if (fn.isNotEmpty || ln.isNotEmpty) {
            studentName = "$fn $ln".trim();
          }
        } else if (user.userMetadata?['full_name'] != null) {
          studentName = user.userMetadata!['full_name'].toString().trim();
        }
      } catch (profileError) {
        debugPrint("Error fetching student profile name: $profileError");
      }

      // 2. Query certificates strictly where student_id == userId
      // This strictly prevents certificates belonging to other students from being fetched.
      final response = await supabase
          .from("certificates")
          .select(
            "id, certificate_code, issue_date, certificate_url, course_id, student_id, courses(title, instructor_name)",
          )
          .eq("student_id", userId)
          .order("issue_date", ascending: false);

      certificates = (response as List).map((item) {
        final courseObj = item['courses'];
        final courseData = courseObj is List
            ? (courseObj.isNotEmpty ? courseObj[0] : null)
            : courseObj;
        final courseTitle =
            courseData?['title'] ?? 'Professional Certification';

        return CertificateItem.fromJson(item, courseTitle, studentName);
      }).toList();
    } catch (e) {
      debugPrint(
        "Error fetching certificates strictly for current student: $e",
      );
    } finally {
      if (mounted) setState(() => isLoading = false);
    }
  }

  bool _isImage(String? url) {
    if (url == null) return false;
    final lower = url.toLowerCase();
    return lower.endsWith('.png') ||
        lower.endsWith('.jpg') ||
        lower.endsWith('.jpeg') ||
        lower.endsWith('.webp');
  }

  String _generateFileName(CertificateItem cert) {
    final isImg = _isImage(cert.certificateUrl);
    final ext = isImg ? 'jpg' : 'pdf';
    final rawName = cert.studentName.trim();
    final sanitized = rawName.replaceAll(RegExp(r'[\\/:*?"<>|]'), '').trim();
    final finalName = sanitized.isNotEmpty ? sanitized : "Student";
    return "$finalName Certificate.$ext";
  }

  Future<void> _quickDownloadCertificate(CertificateItem cert) async {
    final urlString = cert.certificateUrl;
    if (urlString == null || urlString.trim().isEmpty) return;

    final fileName = _generateFileName(cert);
    final isImg = _isImage(urlString);

    HapticFeedback.mediumImpact();
    setState(() => _downloadingIds.add(cert.id));

    try {
      Directory? saveDir;
      if (Platform.isAndroid) {
        final publicDownload = Directory('/storage/emulated/0/Download');
        try {
          if (await publicDownload.exists()) {
            final testFile = File(
              '${publicDownload.path}/.test_${DateTime.now().millisecondsSinceEpoch}',
            );
            await testFile.writeAsString('t');
            await testFile.delete();
            saveDir = publicDownload;
          }
        } catch (_) {}
        saveDir ??= await getExternalStorageDirectory();
        saveDir ??= await getApplicationDocumentsDirectory();
      } else {
        saveDir = await getApplicationDocumentsDirectory();
      }

      final savePath = "${saveDir.path}/$fileName";
      final dio = Dio();
      await dio.download(urlString, savePath);

      if (isImg) {
        try {
          await Gal.putImage(savePath);
        } catch (_) {}
      }

      if (mounted) {
        HapticFeedback.heavyImpact();
        ScaffoldMessenger.of(context).hideCurrentSnackBar();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                const Icon(
                  Icons.check_circle_rounded,
                  color: Colors.white,
                  size: 22,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        _s('downloadSuccess'),
                        style: const TextStyle(
                          fontWeight: FontWeight.w900,
                          fontSize: 13,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        _s('savedTo', params: {'file': fileName}),
                        style: const TextStyle(
                          fontSize: 11,
                          color: Colors.white70,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            backgroundColor: const Color(0xFF0F172A),
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            duration: const Duration(seconds: 4),
          ),
        );
      }
    } catch (e) {
      debugPrint("Download error: $e");
      try {
        final Uri url = Uri.parse(urlString);
        await launchUrl(url, mode: LaunchMode.externalApplication);
      } catch (_) {}
    } finally {
      if (mounted) setState(() => _downloadingIds.remove(cert.id));
    }
  }

  void _copyCode(String code) {
    HapticFeedback.lightImpact();
    Clipboard.setData(ClipboardData(text: code));
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.copy_rounded, color: Colors.white, size: 18),
            const SizedBox(width: 10),
            Text(
              _s('copiedToClipboard'),
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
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

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final bool isTablet = screenWidth >= 700;
    final int crossAxisCount = screenWidth >= 1150 ? 3 : (isTablet ? 2 : 1);
    final double outerPadding = isTablet ? 28.0 : 16.0;

    final filteredCertificates = certificates.where((c) {
      if (searchQuery.isEmpty) return true;
      final q = searchQuery.toLowerCase();
      return c.courseTitle.toLowerCase().contains(q) ||
          c.certificateCode.toLowerCase().contains(q) ||
          c.studentName.toLowerCase().contains(q);
    }).toList();

    return Scaffold(
      backgroundColor: surfaceWhite,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(outerPadding),
          physics: const BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ================= EXECUTIVE HEADER =================
              Container(
                padding: EdgeInsets.all(isTablet ? 24 : 20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Colors.white, Color(0xFFF1F5F9)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(
                    color: brandPrimary.withValues(alpha: 0.15),
                    width: 1.5,
                  ),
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
                      child: const Icon(
                        Icons.workspace_premium_rounded,
                        color: Colors.white,
                        size: 26,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _s('myCertificates'),
                            style: TextStyle(
                              fontSize: isTablet ? 20 : 17,
                              fontWeight: FontWeight.w900,
                              color: textDark,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            _s('myCertificatesDesc'),
                            style: TextStyle(
                              fontSize: isTablet ? 12.5 : 11,
                              color: textGrey,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (certificates.isNotEmpty)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: brandPrimary.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          "${certificates.length}",
                          style: const TextStyle(
                            color: brandPrimary,
                            fontWeight: FontWeight.w900,
                            fontSize: 13,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Search Bar
              if (!isGuest && certificates.isNotEmpty) ...[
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
                      prefixIcon: const Icon(
                        Icons.search_rounded,
                        color: brandPrimary,
                        size: 20,
                      ),
                      suffixIcon: searchQuery.isNotEmpty
                          ? IconButton(
                              icon: const Icon(
                                Icons.clear_rounded,
                                size: 18,
                                color: textGrey,
                              ),
                              onPressed: () {
                                _searchController.clear();
                                setState(() => searchQuery = '');
                              },
                            )
                          : null,
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 12,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
              ],

              // Section Title
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    _s('myCertificates'),
                    style: const TextStyle(
                      color: textDark,
                      fontWeight: FontWeight.w900,
                      fontSize: 14,
                    ),
                  ),
                  if (!isLoading && !isGuest)
                    Text(
                      "${filteredCertificates.length} ${_s('totalEarned')}",
                      style: const TextStyle(
                        color: textGrey,
                        fontWeight: FontWeight.bold,
                        fontSize: 11,
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 12),

              // ================= LIST / SKELETON / EMPTY STATES =================
              isLoading
                  ? _buildSkeletonLoading()
                  : isGuest
                  ? _buildLoginPrompt()
                  : filteredCertificates.isNotEmpty
                  ? (crossAxisCount > 1
                        // TABLET / IPAD MULTI-COLUMN GRID
                        ? GridView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: crossAxisCount,
                                  crossAxisSpacing: 18,
                                  mainAxisSpacing: 18,
                                  mainAxisExtent: 360,
                                ),
                            itemCount: filteredCertificates.length,
                            itemBuilder: (context, index) {
                              final cert = filteredCertificates[index];
                              return _buildCertificateCard(
                                cert,
                                isTablet: true,
                              );
                            },
                          )
                        // MOBILE SINGLE-COLUMN VERTICAL LIST
                        : ListView.separated(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: filteredCertificates.length,
                            separatorBuilder: (_, _) =>
                                const SizedBox(height: 16),
                            itemBuilder: (context, index) {
                              final cert = filteredCertificates[index];
                              return _buildCertificateCard(
                                cert,
                                isTablet: false,
                              );
                            },
                          ))
                  : _buildEmptyState(),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCertificateCard(CertificateItem cert, {required bool isTablet}) {
    final bool hasUrl =
        cert.certificateUrl != null && cert.certificateUrl!.isNotEmpty;
    final bool isImg = _isImage(cert.certificateUrl);
    final isDownloadingThis = _downloadingIds.contains(cert.id);

    return Container(
      decoration: BoxDecoration(
        color: cardSurface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: cardBorder, width: 1.2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Certificate Thumbnail Mat
          if (hasUrl)
            ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(22),
              ),
              child: SizedBox(
                height: 150,
                width: double.infinity,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    isImg
                        ? Image.network(
                            cert.certificateUrl!,
                            fit: BoxFit.cover,
                            errorBuilder: (_, _, _) => _buildPlaceholderMat(
                              Icons.broken_image_rounded,
                            ),
                          )
                        : _buildPlaceholderMat(Icons.picture_as_pdf_rounded),
                    DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Colors.black.withValues(alpha: 0.35),
                            Colors.transparent,
                            Colors.black.withValues(alpha: 0.5),
                          ],
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                        ),
                      ),
                    ),
                    Positioned(
                      top: 12,
                      left: 12,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.6),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.verified_rounded,
                              size: 13,
                              color: emeraldGreen,
                            ),
                            const SizedBox(width: 5),
                            Text(
                              cert.studentName,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 10.5,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            )
          else
            ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(22),
              ),
              child: _buildPlaceholderMat(Icons.verified_rounded),
            ),

          // Card Content
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Course Title
                Text(
                  cert.courseTitle,
                  style: const TextStyle(
                    color: textDark,
                    fontWeight: FontWeight.w900,
                    fontSize: 15,
                    height: 1.35,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 10),

                // Credential ID & Date Bar
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    InkWell(
                      borderRadius: BorderRadius.circular(8),
                      onTap: () => _copyCode(cert.certificateCode),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF1F5F9),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              cert.certificateCode,
                              style: const TextStyle(
                                color: textDark,
                                fontSize: 11,
                                fontWeight: FontWeight.w900,
                                fontFamily: 'monospace',
                              ),
                            ),
                            const SizedBox(width: 5),
                            const Icon(
                              Icons.copy_rounded,
                              size: 11,
                              color: brandPrimary,
                            ),
                          ],
                        ),
                      ),
                    ),
                    Row(
                      children: [
                        const Icon(
                          Icons.calendar_today_rounded,
                          size: 11,
                          color: textGrey,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          cert.issueDate.split('T')[0],
                          style: const TextStyle(
                            color: textGrey,
                            fontSize: 10.5,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                // Action Buttons: View Details & Instant Direct Download
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: surfaceWhite,
                          foregroundColor: brandPrimary,
                          elevation: 0,
                          side: const BorderSide(color: cardBorder, width: 1.2),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                        icon: const Icon(Icons.visibility_rounded, size: 16),
                        label: Text(
                          _s('viewCertificate'),
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        onPressed: hasUrl
                            ? () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => CertificateDetailScreen(
                                      certificate: cert,
                                    ),
                                  ),
                                );
                              }
                            : null,
                      ),
                    ),
                    const SizedBox(width: 10),
                    if (hasUrl)
                      Expanded(
                        child: ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: brandPrimary,
                            foregroundColor: Colors.white,
                            elevation: 2,
                            shadowColor: brandPrimary.withValues(alpha: 0.35),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 12),
                          ),
                          icon: isDownloadingThis
                              ? const SizedBox(
                                  width: 14,
                                  height: 14,
                                  child: CircularProgressIndicator(
                                    color: Colors.white,
                                    strokeWidth: 2,
                                  ),
                                )
                              : const Icon(
                                  Icons.file_download_rounded,
                                  size: 16,
                                ),
                          label: Text(
                            isDownloadingThis ? _s('download') : _s('download'),
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                          onPressed: isDownloadingThis
                              ? null
                              : () => _quickDownloadCertificate(cert),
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

  Widget _buildPlaceholderMat(IconData icon) {
    return Container(
      height: 130,
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF1E293B), Color(0xFF0F172A)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Center(child: Icon(icon, color: Colors.white54, size: 48)),
    );
  }

  Widget _buildSkeletonLoading() {
    return Column(
      children: List.generate(
        3,
        (i) => Container(
          margin: const EdgeInsets.only(bottom: 14),
          height: 220,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: cardBorder),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 120,
                decoration: const BoxDecoration(
                  color: Color(0xFFF1F5F9),
                  borderRadius: BorderRadius.vertical(top: Radius.circular(23)),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: 14,
                      width: 160,
                      color: const Color(0xFFF1F5F9),
                    ),
                    const SizedBox(height: 10),
                    Container(
                      height: 12,
                      width: 100,
                      color: const Color(0xFFF1F5F9),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLoginPrompt() {
    return Container(
      padding: const EdgeInsets.all(32),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: cardSurface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: cardBorder, width: 1.2),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: brandPrimary.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.lock_person_rounded,
              size: 44,
              color: brandPrimary,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            _s('loginRequiredTitle'),
            style: const TextStyle(
              color: textDark,
              fontWeight: FontWeight.w900,
              fontSize: 15,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            _s('loginRequiredDesc'),
            style: const TextStyle(color: textGrey, fontSize: 12, height: 1.4),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: brandPrimary,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const LoginScreen()),
              ).then((_) => _fetchCertificates());
            },
            child: Text(
              _s('signIn'),
              style: const TextStyle(fontWeight: FontWeight.w900),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Container(
      padding: const EdgeInsets.all(36),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: cardSurface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: cardBorder, width: 1.2),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: brandPrimary.withValues(alpha: 0.08),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.workspace_premium_outlined,
              size: 46,
              color: brandPrimary.withValues(alpha: 0.7),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            _s('emptyCertificatesTitle'),
            style: const TextStyle(
              color: textDark,
              fontSize: 15,
              fontWeight: FontWeight.w900,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            _s('emptyCertificatesDesc'),
            style: const TextStyle(color: textGrey, fontSize: 12, height: 1.45),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
