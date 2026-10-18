import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:gal/gal.dart';
import 'package:path_provider/path_provider.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../core/services/language_service.dart';
import 'certificates_screen.dart';

/// 19-Language Dictionary for Certificate Detail Screen
class _CertDetailStrings {
  static String get(String key, String langCode, {Map<String, String>? params}) {
    final Map<String, Map<String, String>> dict = {
      'en': {
        'back': 'Back',
        'certificateDetails': 'Official Certificate',
        'verifiedCredential': 'Verified Digital Credential',
        'issuedTo': 'Issued to',
        'credentialCode': 'Credential ID',
        'issueDate': 'Issue Date',
        'downloadCertificate': 'Download Certificate',
        'downloading': 'Downloading...',
        'downloadSuccess': 'Certificate downloaded successfully',
        'savedToFolder': 'Saved to: {file}',
        'copyCode': 'Copy ID',
        'codeCopied': 'Credential ID copied to clipboard',
        'shareCertificate': 'Share Certificate',
        'fullscreen': 'Full Screen',
        'noDocument': 'No digital certificate document attached yet.',
        'loadingPdf': 'Loading official PDF document...',
        'pdfError': 'Unable to display PDF preview on this device.',
        'authenticBadge': 'Authentic & Tamper-Proof Document',
        'openFile': 'Open',
      },
      'fa': {
        'back': 'بازگشت',
        'certificateDetails': 'سرتیفیکت رسمی',
        'verifiedCredential': 'مدرک رسمی و معتبر دیجیتال',
        'issuedTo': 'صادر شده برای',
        'credentialCode': 'شناسه مدرک',
        'issueDate': 'تاریخ صدور',
        'downloadCertificate': 'دانلود سرتیفیکت',
        'downloading': 'در حال دانلود...',
        'downloadSuccess': 'سرتیفیکت با موفقیت دانلود شد',
        'savedToFolder': 'ذخیره شد به نام: {file}',
        'copyCode': 'کپی شناسه',
        'codeCopied': 'شناسه مدرک کپی شد',
        'shareCertificate': 'اشتراک‌گذاری سرتیفیکت',
        'fullscreen': 'تمام‌صفحه',
        'noDocument': 'هنوز فایلی برای این مدرک ثبت نشده است.',
        'loadingPdf': 'در حال بارگذاری مدرک رسمی PDF...',
        'pdfError': 'نمایش پیش‌نمایش PDF در این دستگاه مقدور نیست.',
        'authenticBadge': 'مدرک معتبر و با اصالت دیجیتال',
        'openFile': 'باز کردن',
      },
      'ps': {
        'back': 'شاته',
        'certificateDetails': 'رسمي سند',
        'verifiedCredential': 'باوري ډیجیټل سند',
        'issuedTo': 'ورکړل شوی د',
        'credentialCode': 'د سند پیژندګلوي',
        'issueDate': 'د صدور نېټه',
        'downloadCertificate': 'سند ډاونلوډ کول',
        'downloading': 'ډاونلوډ روان دی...',
        'downloadSuccess': 'سند په بریالیتوب سره ډاونلوډ شو',
        'savedToFolder': 'په دې نوم خوندي شو: {file}',
        'copyCode': 'کوډ کاپي کول',
        'codeCopied': 'د سند پیژندګلوي کاپي شوه',
        'shareCertificate': 'سند شریکول',
        'fullscreen': 'بشپړ سکرین',
        'noDocument': 'تر اوسه د دې سند لپاره کوم فایل نه دی لګول شوی.',
        'loadingPdf': 'د رسمي PDF سند د پرانیستلو په حال کې...',
        'pdfError': 'په دې وسیله د PDF ښودل شوني نه دي.',
        'authenticBadge': 'د اعتبار او اصالت لرونکی سند',
        'openFile': 'پرانیستل',
      },
      'ar': {
        'back': 'رجوع',
        'certificateDetails': 'الشهادة الرسمية',
        'verifiedCredential': 'شهادة رقمية معتمدة وموثقة',
        'issuedTo': 'صادرة إلى',
        'credentialCode': 'رمز الشهادة',
        'issueDate': 'تاريخ الإصدار',
        'downloadCertificate': 'تحميل الشهادة',
        'downloading': 'جارٍ التحميل...',
        'downloadSuccess': 'تم تحميل الشهادة بنجاح',
        'savedToFolder': 'تم الحفظ باسم: {file}',
        'copyCode': 'نسخ الرمز',
        'codeCopied': 'تم نسخ رمز الشهادة',
        'shareCertificate': 'مشاركة الشهادة',
        'fullscreen': 'ملء الشاشة',
        'noDocument': 'لا يوجد مستند مرفق لهذه الشهادة بعد.',
        'loadingPdf': 'جارٍ تحميل مستند PDF...',
        'pdfError': 'تعذر عرض معاينة PDF على هذا الجهاز.',
        'authenticBadge': 'مستند رقمي رسمي وموثق',
        'openFile': 'فتح',
      },
      'tr': {
        'back': 'Geri',
        'certificateDetails': 'Resmi Sertifika',
        'verifiedCredential': 'Doğrulanmış Dijital Belge',
        'issuedTo': 'Verilen Kişi',
        'credentialCode': 'Sertifika No',
        'issueDate': 'Veriliş Tarihi',
        'downloadCertificate': 'Sertifikayı İndir',
        'downloading': 'İndiriliyor...',
        'downloadSuccess': 'Sertifika başarıyla indirildi',
        'savedToFolder': 'Kaydedildi: {file}',
        'copyCode': 'Kodu Kopyala',
        'codeCopied': 'Sertifika numarası kopyalandı',
        'shareCertificate': 'Sertifikayı Paylaş',
        'fullscreen': 'Tam Ekran',
        'noDocument': 'Henüz dijital sertifika dosyası eklenmedi.',
        'loadingPdf': 'Resmi PDF belgesi yükleniyor...',
        'pdfError': 'Bu cihazda PDF önizlemesi görüntülenemiyor.',
        'authenticBadge': 'Doğrulanmış ve Özgün Belge',
        'openFile': 'Aç',
      },
      'ru': {
        'back': 'Назад',
        'certificateDetails': 'Официальный сертификат',
        'verifiedCredential': 'Подтвержденный цифровой документ',
        'issuedTo': 'Выдан на имя',
        'credentialCode': 'Номер сертификата',
        'issueDate': 'Дата выдачи',
        'downloadCertificate': 'Скачать сертификат',
        'downloading': 'Скачивание...',
        'downloadSuccess': 'Сертификат успешно скачан',
        'savedToFolder': 'Сохранен как: {file}',
        'copyCode': 'Копировать номер',
        'codeCopied': 'Номер сертификата скопирован',
        'shareCertificate': 'Поделиться сертификатом',
        'fullscreen': 'Во весь экран',
        'noDocument': 'Файл сертификата пока не прикреплен.',
        'loadingPdf': 'Загрузка официального PDF документа...',
        'pdfError': 'Не удалось отобразить PDF на этом устройстве.',
        'authenticBadge': 'Оригинальный подтвержденный документ',
        'openFile': 'Открыть',
      },
      'de': {
        'back': 'Zurück',
        'certificateDetails': 'Offizielles Zertifikat',
        'verifiedCredential': 'Verifizierter digitaler Nachweis',
        'issuedTo': 'Ausgestellt für',
        'credentialCode': 'Zertifikats-ID',
        'issueDate': 'Ausstellungsdatum',
        'downloadCertificate': 'Zertifikat herunterladen',
        'downloading': 'Wird heruntergeladen...',
        'downloadSuccess': 'Zertifikat erfolgreich heruntergeladen',
        'savedToFolder': 'Gespeichert als: {file}',
        'copyCode': 'ID kopieren',
        'codeCopied': 'Zertifikats-ID in die Zwischenablage kopiert',
        'shareCertificate': 'Zertifikat teilen',
        'fullscreen': 'Vollbild',
        'noDocument': 'Noch kein Zertifikatsdokument angehängt.',
        'loadingPdf': 'Offizielles PDF-Dokument wird geladen...',
        'pdfError': 'PDF-Vorschau kann nicht angezeigt werden.',
        'authenticBadge': 'Authentisches und fälschungssicheres Dokument',
        'openFile': 'Öffnen',
      },
      'fr': {
        'back': 'Retour',
        'certificateDetails': 'Certificat Officiel',
        'verifiedCredential': 'Certificat numérique vérifié',
        'issuedTo': 'Délivré à',
        'credentialCode': 'Identifiant du certificat',
        'issueDate': 'Date de délivrance',
        'downloadCertificate': 'Télécharger le certificat',
        'downloading': 'Téléchargement...',
        'downloadSuccess': 'Certificat téléchargé avec succès',
        'savedToFolder': 'Enregistré sous : {file}',
        'copyCode': "Copier l'identifiant",
        'codeCopied': 'Identifiant copié dans le presse-papiers',
        'shareCertificate': 'Partager le certificat',
        'fullscreen': 'Plein écran',
        'noDocument': 'Aucun document de certificat joint pour le moment.',
        'loadingPdf': 'Chargement du document PDF officiel...',
        'pdfError': "Impossible d'afficher l'aperçu PDF.",
        'authenticBadge': 'Document authentique et infalsifiable',
        'openFile': 'Ouvrir',
      },
      'ur': {
        'back': 'واپس',
        'certificateDetails': 'سرکاری سند',
        'verifiedCredential': 'تصدیق شدہ ڈیجیٹل سند',
        'issuedTo': 'جاری کردہ برائے',
        'credentialCode': 'سند کوڈ',
        'issueDate': 'تاریخ اجراء',
        'downloadCertificate': 'سند ڈاؤن لوڈ کریں',
        'downloading': 'ڈاؤن لوڈ ہو رہا ہے...',
        'downloadSuccess': 'سند کامیابی سے ڈاؤن لوڈ ہو گئی',
        'savedToFolder': 'اس نام سے محفوظ ہوا: {file}',
        'copyCode': 'کوڈ کاپی کریں',
        'codeCopied': 'سند کا کوڈ کاپی ہو گیا',
        'shareCertificate': 'سند شیئر کریں',
        'fullscreen': 'مکمل اسکرین',
        'noDocument': 'ابھی تک کوئی دستاویزی فائل منسلک نہیں ہے۔',
        'loadingPdf': 'سرکاری PDF دستاویز لوڈ ہو رہی ہے...',
        'pdfError': 'اس ڈیوائس پر PDF نہیں دکھایا جا سکتا۔',
        'authenticBadge': 'مستند اور اصل تعلیمی دستاویز',
        'openFile': 'کھولیں',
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

class CertificateDetailScreen extends StatefulWidget {
  final CertificateItem certificate;

  const CertificateDetailScreen({super.key, required this.certificate});

  @override
  State<CertificateDetailScreen> createState() => _CertificateDetailScreenState();
}

class _CertificateDetailScreenState extends State<CertificateDetailScreen> {
  bool isDownloading = false;
  double downloadProgress = 0.0;

  bool isLoadingPdf = true;
  String? localPdfPath;

  static const Color brandPrimary = Color(0xFF6C5CE7);
  static const Color brandAccent = Color(0xFF4F46E5);
  static const Color surfaceWhite = Color(0xFFFFFFFF);
  static const Color backgroundLight = Color(0xFFF8F9FE);
  static const Color textDark = Color(0xFF0F172A);
  static const Color textGrey = Color(0xFF64748B);
  static const Color cardBorder = Color(0xFFE2E8F0);
  static const Color goldAccent = Color(0xFFD97706);
  static const Color emeraldGreen = Color(0xFF10B981);

  String get _currentLangCode => LanguageService.instance.currentLanguageCode;
  String _s(String key, {Map<String, String>? params}) =>
      _CertDetailStrings.get(key, _currentLangCode, params: params);

  @override
  void initState() {
    super.initState();
    final url = widget.certificate.certificateUrl;
    if (url != null && url.isNotEmpty && !_isImage(url)) {
      _preparePdfForViewing(url);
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

  /// Generates the requested filename format: "Student Name Certificate.ext"
  String _generateFileName(String? url) {
    final isImg = _isImage(url);
    final ext = isImg ? 'jpg' : 'pdf';
    final rawName = widget.certificate.studentName.trim();
    final sanitized = rawName.replaceAll(RegExp(r'[\\/:*?"<>|]'), '').trim();
    final finalName = sanitized.isNotEmpty ? sanitized : "Student";
    return "$finalName Certificate.$ext";
  }

  Future<void> _preparePdfForViewing(String urlString) async {
    try {
      setState(() => isLoadingPdf = true);
      final dir = await getTemporaryDirectory();
      final file = File("${dir.path}/temp_cert_${widget.certificate.id}.pdf");

      if (!await file.exists()) {
        final dio = Dio();
        await dio.download(urlString, file.path);
      }

      if (mounted) {
        setState(() {
          localPdfPath = file.path;
          isLoadingPdf = false;
        });
      }
    } catch (e) {
      debugPrint("Error preparing PDF for view: $e");
      if (mounted) setState(() => isLoadingPdf = false);
    }
  }

  /// Downloads the certificate directly with filename "Student Name Certificate.ext"
  Future<void> _downloadCertificate() async {
    final urlString = widget.certificate.certificateUrl;
    if (urlString == null || urlString.trim().isEmpty) return;

    HapticFeedback.mediumImpact();
    setState(() {
      isDownloading = true;
      downloadProgress = 0.0;
    });

    final fileName = _generateFileName(urlString);
    final isImg = _isImage(urlString);

    try {
      Directory? saveDir;

      if (Platform.isAndroid) {
        final publicDownloadDir = Directory('/storage/emulated/0/Download');
        try {
          if (await publicDownloadDir.exists()) {
            final testFile = File('${publicDownloadDir.path}/.test_${DateTime.now().millisecondsSinceEpoch}');
            await testFile.writeAsString('t');
            await testFile.delete();
            saveDir = publicDownloadDir;
          }
        } catch (_) {}

        saveDir ??= await getExternalStorageDirectory();
        saveDir ??= await getApplicationDocumentsDirectory();
      } else {
        saveDir = await getApplicationDocumentsDirectory();
      }

      final savePath = "${saveDir.path}/$fileName";
      final dio = Dio();

      await dio.download(
        urlString,
        savePath,
        onReceiveProgress: (received, total) {
          if (total > 0 && mounted) {
            setState(() {
              downloadProgress = (received / total).clamp(0.0, 1.0);
            });
          }
        },
      );

      // If it's an image, also save to gallery for instant preview in Photos
      if (isImg) {
        try {
          await Gal.putImage(savePath);
        } catch (galError) {
          debugPrint("Gal save to gallery error (non-fatal): $galError");
        }
      }

      if (mounted) {
        HapticFeedback.heavyImpact();
        ScaffoldMessenger.of(context).hideCurrentSnackBar();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                const Icon(Icons.check_circle_rounded, color: Colors.white, size: 22),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        _s('downloadSuccess'),
                        style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 13),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        _s('savedToFolder', params: {'file': fileName}),
                        style: const TextStyle(fontSize: 11, color: Colors.white70),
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
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            duration: const Duration(seconds: 4),
          ),
        );
      }
    } catch (e) {
      debugPrint("Download error: $e");
      // Fallback: Launch in browser/system viewer
      try {
        final Uri url = Uri.parse(urlString);
        await launchUrl(url, mode: LaunchMode.externalApplication);
      } catch (_) {}
    } finally {
      if (mounted) {
        setState(() => isDownloading = false);
      }
    }
  }

  void _copyCredentialCode() {
    HapticFeedback.lightImpact();
    Clipboard.setData(ClipboardData(text: widget.certificate.certificateCode));
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.copy_rounded, color: Colors.white, size: 18),
            const SizedBox(width: 10),
            Text(_s('codeCopied'), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
          ],
        ),
        backgroundColor: brandAccent,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _shareCertificate() {
    HapticFeedback.lightImpact();
    final cert = widget.certificate;
    final shareText = "${cert.courseTitle}\n${_s('issuedTo')}: ${cert.studentName}\n${_s('credentialCode')}: ${cert.certificateCode}\nhttps://safiacademy.org/verify/${cert.certificateCode}";
    Clipboard.setData(ClipboardData(text: shareText));
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.share_rounded, color: Colors.white, size: 18),
            const SizedBox(width: 10),
            Text(_s('codeCopied'), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
          ],
        ),
        backgroundColor: brandPrimary,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _openFullscreenViewer() {
    final url = widget.certificate.certificateUrl;
    if (url == null || url.isEmpty) return;
    final isImg = _isImage(url);

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => Scaffold(
          backgroundColor: Colors.black,
          appBar: AppBar(
            backgroundColor: Colors.black,
            elevation: 0,
            leading: IconButton(
              icon: const Icon(Icons.close_rounded, color: Colors.white),
              onPressed: () => Navigator.pop(context),
            ),
            title: Text(
              widget.certificate.courseTitle,
              style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.bold),
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.download_rounded, color: Colors.white),
                onPressed: _downloadCertificate,
              ),
            ],
          ),
          body: Center(
            child: isImg
                ? InteractiveViewer(
                    minScale: 0.8,
                    maxScale: 5.0,
                    child: Image.network(
                      url,
                      fit: BoxFit.contain,
                      loadingBuilder: (_, child, progress) =>
                          progress == null ? child : const CircularProgressIndicator(color: brandPrimary),
                    ),
                  )
                : (localPdfPath != null
                    ? PDFView(filePath: localPdfPath!)
                    : const Center(child: CircularProgressIndicator(color: brandPrimary))),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cert = widget.certificate;
    final hasUrl = cert.certificateUrl != null && cert.certificateUrl!.isNotEmpty;
    final isImg = _isImage(cert.certificateUrl);
    final fileName = _generateFileName(cert.certificateUrl);

    final screenWidth = MediaQuery.of(context).size.width;
    final isTablet = screenWidth >= 700;

    return Scaffold(
      backgroundColor: backgroundLight,
      body: SafeArea(
        child: Column(
          children: [
            // ================= 1. LUXURY TOP NAVIGATION BAR =================
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Back Button
                  InkWell(
                    borderRadius: BorderRadius.circular(14),
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      decoration: BoxDecoration(
                        color: surfaceWhite,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: cardBorder, width: 1.2),
                        boxShadow: [
                          BoxShadow(color: Colors.black.withValues(alpha: 0.02), blurRadius: 6, offset: const Offset(0, 2)),
                        ],
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.arrow_back_ios_new_rounded, color: textDark, size: 16),
                          const SizedBox(width: 6),
                          Text(
                            _s('back'),
                            style: const TextStyle(color: textDark, fontSize: 12, fontWeight: FontWeight.w800),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Title Center
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            _s('certificateDetails'),
                            style: const TextStyle(color: textDark, fontSize: 13, fontWeight: FontWeight.w900),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 2),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(Icons.verified_rounded, size: 12, color: emeraldGreen),
                              const SizedBox(width: 4),
                              Text(
                                _s('verifiedCredential'),
                                style: const TextStyle(color: emeraldGreen, fontSize: 10, fontWeight: FontWeight.w800),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Actions: Fullscreen & Share
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (hasUrl)
                        IconButton(
                          icon: const Icon(Icons.fullscreen_rounded, color: textDark, size: 22),
                          tooltip: _s('fullscreen'),
                          onPressed: _openFullscreenViewer,
                        ),
                      IconButton(
                        icon: const Icon(Icons.share_outlined, color: textDark, size: 20),
                        tooltip: _s('shareCertificate'),
                        onPressed: _shareCertificate,
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // ================= 2. CERTIFICATE CONTENT AREA =================
            Expanded(
              child: isTablet
                  // TABLET / IPAD SIDE-BY-SIDE EXECUTIVE DIPLOMA SHOWCASE
                  ? Padding(
                      padding: const EdgeInsets.fromLTRB(28, 4, 28, 20),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          // Left / Main Pane: Certificate Preview Canvas
                          Expanded(
                            child: _buildCertificateMatCanvas(cert, hasUrl, isImg, isTablet: true),
                          ),
                          const SizedBox(width: 24),

                          // Right Pane: Verified Credential & Direct Download Card
                          SizedBox(
                            width: 380,
                            child: SingleChildScrollView(
                              physics: const BouncingScrollPhysics(),
                              child: _buildCredentialInfoCard(cert, hasUrl, fileName, isTablet: true),
                            ),
                          ),
                        ],
                      ),
                    )
                  // MOBILE PHONE STREAMLINED VERTICAL LAYOUT
                  : Column(
                      children: [
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                            child: _buildCertificateMatCanvas(cert, hasUrl, isImg, isTablet: false),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                          child: _buildCredentialInfoCard(cert, hasUrl, fileName, isTablet: false),
                        ),
                      ],
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCertificateMatCanvas(CertificateItem cert, bool hasUrl, bool isImg, {required bool isTablet}) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFF0B132B),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFF1E293B), width: 2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.12),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(22),
        child: Stack(
          children: [
            // Certificate Viewer (Image or PDF)
            Positioned.fill(
              child: hasUrl
                  ? (isImg
                      ? InteractiveViewer(
                          minScale: 0.8,
                          maxScale: 4.0,
                          child: Image.network(
                            cert.certificateUrl!,
                            fit: BoxFit.contain,
                            loadingBuilder: (context, child, loadingProgress) {
                              if (loadingProgress == null) return child;
                              return Center(
                                child: CircularProgressIndicator(
                                  value: loadingProgress.expectedTotalBytes != null
                                      ? loadingProgress.cumulativeBytesLoaded / loadingProgress.expectedTotalBytes!
                                      : null,
                                  color: brandPrimary,
                                  strokeWidth: 2.5,
                                ),
                              );
                            },
                            errorBuilder: (_, _, _) => _buildErrorPlaceholder(),
                          ),
                        )
                      : (isLoadingPdf
                          ? Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const CircularProgressIndicator(color: brandPrimary, strokeWidth: 2.5),
                                  const SizedBox(height: 14),
                                  Text(
                                    _s('loadingPdf'),
                                    style: const TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.bold),
                                  ),
                                ],
                              ),
                            )
                          : (localPdfPath != null
                              ? PDFView(
                                  filePath: localPdfPath!,
                                  enableSwipe: true,
                                  swipeHorizontal: false,
                                  autoSpacing: true,
                                  pageFling: true,
                                  onError: (error) => debugPrint("PDF Error: $error"),
                                )
                              : _buildErrorPlaceholder())))
                  : _buildNoDocPlaceholder(),
            ),

            // Gold authenticity seal watermark
            Positioned(
              top: 14,
              left: 14,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.6),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: goldAccent.withValues(alpha: 0.5)),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.verified_rounded, size: 14, color: goldAccent),
                    const SizedBox(width: 6),
                    Text(
                      _s('authenticBadge'),
                      style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
            ),

            // Tap to expand floating icon
            if (hasUrl)
              Positioned(
                bottom: 14,
                right: 14,
                child: GestureDetector(
                  onTap: _openFullscreenViewer,
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.65),
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white24),
                    ),
                    child: const Icon(Icons.zoom_in_rounded, color: Colors.white, size: 20),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildCredentialInfoCard(CertificateItem cert, bool hasUrl, String fileName, {required bool isTablet}) {
    return Container(
      padding: EdgeInsets.all(isTablet ? 22 : 18),
      decoration: BoxDecoration(
        color: surfaceWhite,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: cardBorder, width: 1.2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          // Course Title & Student Name
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [brandPrimary, brandAccent],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(Icons.workspace_premium_rounded, color: Colors.white, size: 24),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      cert.courseTitle,
                      style: TextStyle(
                        color: textDark,
                        fontSize: isTablet ? 16 : 15,
                        fontWeight: FontWeight.w900,
                        height: 1.3,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Text(
                          "${_s('issuedTo')}: ",
                          style: const TextStyle(color: textGrey, fontSize: 11.5, fontWeight: FontWeight.w600),
                        ),
                        Flexible(
                          child: Text(
                            cert.studentName,
                            style: const TextStyle(
                              color: brandAccent,
                              fontSize: 12,
                              fontWeight: FontWeight.w900,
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
          const Divider(height: 24, thickness: 1, color: cardBorder),

          // Metadata: Credential ID with Copy button & Issue Date
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Credential ID
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _s('credentialCode').toUpperCase(),
                    style: const TextStyle(
                      fontSize: 9,
                      color: textGrey,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 0.8,
                    ),
                  ),
                  const SizedBox(height: 4),
                  InkWell(
                    borderRadius: BorderRadius.circular(8),
                    onTap: _copyCredentialCode,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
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
                              fontSize: 11.5,
                              fontWeight: FontWeight.w900,
                              color: textDark,
                              fontFamily: 'monospace',
                            ),
                          ),
                          const SizedBox(width: 5),
                          const Icon(Icons.copy_rounded, size: 12, color: brandPrimary),
                        ],
                      ),
                    ),
                  ),
                ],
              ),

              // Issue Date
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    _s('issueDate').toUpperCase(),
                    style: const TextStyle(
                      fontSize: 9,
                      color: textGrey,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 0.8,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    cert.issueDate.split('T')[0],
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w900,
                      color: textDark,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 18),

          // ================= DIRECT DOWNLOAD BUTTON =================
          if (hasUrl)
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: brandPrimary,
                  foregroundColor: Colors.white,
                  elevation: 4,
                  shadowColor: brandPrimary.withValues(alpha: 0.4),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                ),
                onPressed: isDownloading ? null : _downloadCertificate,
                child: isDownloading
                    ? Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2.2),
                          ),
                          const SizedBox(width: 12),
                          Text(
                            "${_s('downloading')} ${(downloadProgress * 100).toStringAsFixed(0)}%",
                            style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 13),
                          ),
                        ],
                      )
                    : Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.file_download_rounded, size: 20),
                          const SizedBox(width: 8),
                          Text(
                            "${_s('downloadCertificate')} ($fileName)",
                            style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 12.5),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildNoDocPlaceholder() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.workspace_premium_outlined, color: Colors.white.withValues(alpha: 0.4), size: 64),
          const SizedBox(height: 12),
          Text(
            _s('noDocument'),
            style: const TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorPlaceholder() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.broken_image_rounded, color: Colors.white.withValues(alpha: 0.4), size: 54),
          const SizedBox(height: 10),
          Text(
            _s('pdfError'),
            style: const TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
