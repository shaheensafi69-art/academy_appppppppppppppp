import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:image_picker/image_picker.dart' show XFile;
import 'package:url_launcher/url_launcher.dart';
import '../../../core/services/cloudflare_storage_service.dart';
import '../../../core/services/language_service.dart';
import '../../../core/utils/app_media_picker.dart';

// ============================================================================
// 🌍 MULTILINGUAL STRINGS FOR TRADING JOURNAL & ANALYTICS (19 LANGUAGES)
// ============================================================================

class _JournalStrings {
  static const Map<String, Map<String, String>> _dict = {
    'en': {
      'journalTitle': 'Trading Journal & Edge Analytics',
      'journalSubtitle': 'Log executions, track risk-to-reward & master market psychology',
      'logTrade': 'Log Execution',
      'totalTrades': 'Executions',
      'winRate': 'Win Rate',
      'netPnl': 'Net PnL (USD)',
      'avgRr': 'Avg Risk:Reward',
      'bestWin': 'Best Winner',
      'allTrades': 'All Trades',
      'openPositions': 'Open Trades',
      'winningTrades': 'Winners',
      'losingTrades': 'Losses',
      'searchSymbol': 'Filter by pair (e.g. XAU, BTC, EUR)...',
      'noTrades': 'No trade records matching filter',
      'noTradesDesc': 'Click "Log Execution" above to record your setups and build statistical edge.',
      'loadingJournal': 'SYNCHRONIZING TRADING TERMINAL...',
      'long': 'LONG (BUY)',
      'short': 'SHORT (SELL)',
      'symbol': 'Pair / Asset Symbol',
      'strategy': 'Setup Strategy',
      'lotSize': 'Lot Size (Volume)',
      'entryPrice': 'Entry Price',
      'exitPrice': 'Exit Price (Optional)',
      'stopLoss': 'Stop Loss (SL)',
      'takeProfit': 'Take Profit (TP)',
      'pnlUsd': 'Net PnL in USD (Optional if open)',
      'rrMultiple': 'R:R Multiple (e.g. 2.5)',
      'emotions': 'Trading Psychology / Emotion',
      'analysisNotes': 'Analysis & Execution Notes',
      'chartScreenshot': 'Attach Chart Screenshot',
      'saveTrade': 'Save Trade to Journal',
      'saving': 'Saving to Cloud...',
      'openBadge': 'RUNNING ⚡',
      'viewChart': 'View Chart Analysis',
      'deleteConfirm': 'Delete Trade Record?',
      'deleteDesc': 'Are you sure you want to delete this trade from your journal? This action cannot be undone.',
      'delete': 'Delete',
      'cancel': 'Cancel',
      'tradeDate': 'Execution Date',
      'entry': 'Entry',
      'exit': 'Exit',
      'chartViewer': 'Trading Chart Inspector',
      'openExternal': 'Open High-Res ↗',
      'close': 'Close',
    },
    'fa': {
      'journalTitle': 'ژورنال و تحلیل پیشرفته معاملات',
      'journalSubtitle': 'ثبت دقیق پوزیشن‌ها، مدیریت ریسک به ریوارد و تسلط بر روانشناسی بازار',
      'logTrade': 'ثبت معامله جدید',
      'totalTrades': 'کل معاملات',
      'winRate': 'وین ریت (برد)',
      'netPnl': 'سود/ضرر خالص (دالر)',
      'avgRr': 'میانگین ریسک به ریوارد',
      'bestWin': 'بهترین برد',
      'allTrades': 'همه معاملات',
      'openPositions': 'پوزیشن‌های باز',
      'winningTrades': 'معاملات سودده',
      'losingTrades': 'معاملات ضررده',
      'searchSymbol': 'فیلتر جفت ارز (مانند XAU, BTC, EUR)...',
      'noTrades': 'معامله‌ای با این فیلتر یافت نشد',
      'noTradesDesc': 'دکمه "ثبت معامله جدید" را بزنید تا پوزیشن‌ها و ستاپ‌های خود را با چارت ثبت کنید.',
      'loadingJournal': 'در حال بارگذاری ژورنال معاملاتی...',
      'long': 'خرید (LONG)',
      'short': 'فروش (SHORT)',
      'symbol': 'جفت ارز / نماد معامله',
      'strategy': 'استراتژی و ستاپ معامله',
      'lotSize': 'حجم معامله (لات)',
      'entryPrice': 'قیمت ورود',
      'exitPrice': 'قیمت خروج (در صورت بسته شدن)',
      'stopLoss': 'حد ضرر (SL)',
      'takeProfit': 'حد سود (TP)',
      'pnlUsd': 'سود/ضرر به دالر (در صورت بسته بودن)',
      'rrMultiple': 'نسبت R:R (مثلاً 2.5)',
      'emotions': 'روانشناسی و احساس معامله‌گر',
      'analysisNotes': 'یادداشت‌های تحلیل و مدیریت پوزیشن',
      'chartScreenshot': 'بارگذاری اسکرین‌شات چارت',
      'saveTrade': 'ذخیره معامله در ژورنال',
      'saving': 'در حال ذخیره در فضای ابری...',
      'openBadge': 'در حال انجام ⚡',
      'viewChart': 'مشاهده چارت معامله',
      'deleteConfirm': 'حذف رکورد معامله؟',
      'deleteDesc': 'آیا از حذف این معامله از ژورنال خود اطمینان دارید؟ این عملیات قابل برگشت نیست.',
      'delete': 'حذف',
      'cancel': 'انصراف',
      'tradeDate': 'تاریخ معامله',
      'entry': 'ورود',
      'exit': 'خروج',
      'chartViewer': 'مشاهده دقیق چارت معامله',
      'openExternal': 'مشاهده با کیفیت بالا ↗',
      'close': 'بستن',
    },
    'ps': {
      'journalTitle': 'د سوداګرۍ ژورنال او تحلیل',
      'journalSubtitle': 'د پوزیشنونو ثبتول، د ګټې او تاوان څارنه او د بازار ارواپوهنه',
      'logTrade': 'معامله ثبتول',
      'totalTrades': 'ټولې معاملې',
      'winRate': 'د بریا کچه',
      'netPnl': 'خالصه ګټه/تاوان (USD)',
      'avgRr': 'اوسط ریسک پر ګټه',
      'bestWin': 'تر ټولو لویه بریا',
      'allTrades': 'ټولې معاملې',
      'openPositions': 'روانې معاملې',
      'winningTrades': 'ګټلې معاملې',
      'losingTrades': 'تاوان شوې معاملې',
      'searchSymbol': 'د سمبول له مخې لټون (XAU, BTC)...',
      'noTrades': 'هیڅ معامله ونه موندل شوه',
      'noTradesDesc': 'د پورتنۍ تڼۍ په کښېکاږلو سره خپله لومړۍ معامله ثبت کړئ.',
      'loadingJournal': 'د معلوماتو د راښکته کولو په حال کې...',
      'long': 'پېرودل (LONG)',
      'short': 'پلورل (SHORT)',
      'symbol': 'د شتمنۍ سمبول',
      'strategy': 'ستراتیژي او سټاپ',
      'lotSize': 'د معاملې اندازه (Lot)',
      'entryPrice': 'د ننوتلو بیه',
      'exitPrice': 'د وتلو بیه',
      'stopLoss': 'د تاوان مخنیوی (SL)',
      'takeProfit': 'د ګټې اخیستل (TP)',
      'pnlUsd': 'ګټه یا تاوان په ډالر',
      'rrMultiple': 'د R:R نسبت',
      'emotions': 'رواني احساس',
      'analysisNotes': 'د تحلیل یادښتونه',
      'chartScreenshot': 'د چارت انځور',
      'saveTrade': 'معامله ثبت کړه',
      'saving': 'د ثبتولو په حال کې...',
      'openBadge': 'روانه ⚡',
      'viewChart': 'چارت لیدل',
      'deleteConfirm': 'معامله ړنګه کړم؟',
      'deleteDesc': 'ایا ډاډه یاست چې دا معامله له ژورنال څخه لرې کوئ؟',
      'delete': 'ړنګول',
      'cancel': 'بندول',
      'tradeDate': 'د معاملې نېټه',
      'entry': 'ننوتل',
      'exit': 'وتل',
      'chartViewer': 'د چارت ننداره',
      'openExternal': 'په بشپړ کیفیت خلاصول ↗',
      'close': 'بندول',
    },
    'ar': {
      'journalTitle': 'سجل التداول والتحليل المالي',
      'journalSubtitle': 'توثيق الصفقات، إدارة العائد إلى المخاطرة وإتقان سيكولوجية السوق',
      'logTrade': 'تسجيل صفقة جديدة',
      'totalTrades': 'إجمالي الصفقات',
      'winRate': 'نسبة النجاح',
      'netPnl': 'صافي الأرباح (USD)',
      'avgRr': 'متوسط العائد/المخاطرة',
      'bestWin': 'أفضل صفقة رابحة',
      'allTrades': 'جميع الصفقات',
      'openPositions': 'صفقات مفتوحة',
      'winningTrades': 'صفقات رابحة',
      'losingTrades': 'صفقات خاسرة',
      'searchSymbol': 'بحث بالأصل المالي (XAU, BTC)...',
      'noTrades': 'لم يتم العثور على صفقات مسجلة',
      'noTradesDesc': 'انقر على "تسجيل صفقة جديدة" لتوثيق تحليلاتك وبناء سجلك المالي.',
      'loadingJournal': 'جاري مزامنة منصة التداول...',
      'long': 'شراء (LONG)',
      'short': 'بيع (SHORT)',
      'symbol': 'رمز الأصل / الزوج',
      'strategy': 'استراتيجية التداول',
      'lotSize': 'حجم اللوت (Lot)',
      'entryPrice': 'سعر الدخول',
      'exitPrice': 'سعر الخروج (اختياري)',
      'stopLoss': 'وقف الخسارة (SL)',
      'takeProfit': 'جني الأرباح (TP)',
      'pnlUsd': 'صافي الربح/الخسارة بالدولار',
      'rrMultiple': 'نسبة R:R (مثلاً 2.5)',
      'emotions': 'الحالة النفسية للمتداول',
      'analysisNotes': 'ملاحظات التحليل الفني',
      'chartScreenshot': 'إرفاق لقطة شاشة للرسم البياني',
      'saveTrade': 'حفظ الصفقة في السجل',
      'saving': 'جاري الحفظ في السحابة...',
      'openBadge': 'مستمرة ⚡',
      'viewChart': 'عرض الرسم البياني',
      'deleteConfirm': 'حذف سجل الصفقة؟',
      'deleteDesc': 'هل أنت متأكد من حذف هذه الصفقة من سجلك؟ لا يمكن التراجع عن هذا الإجراء.',
      'delete': 'حذف',
      'cancel': 'إلغاء',
      'tradeDate': 'تاريخ الصفقة',
      'entry': 'دخول',
      'exit': 'خروج',
      'chartViewer': 'مستعرض الرسم البياني',
      'openExternal': 'فتح بجودة عالية ↗',
      'close': 'إغلاق',
    },
    'tr': {
      'journalTitle': 'İşlem Günlüğü & İstatistik Analizi',
      'journalSubtitle': 'İşlemleri kaydedin, risk-ödül oranını yönetin ve işlem psikolojinizi geliştirin',
      'logTrade': 'İşlem Kaydet',
      'totalTrades': 'Toplam İşlem',
      'winRate': 'Kazanma Oranı',
      'netPnl': 'Net Kar/Zarar (USD)',
      'avgRr': 'Ort. Risk:Ödül',
      'bestWin': 'En İyi Kazanç',
      'allTrades': 'Tüm İşlemler',
      'openPositions': 'Açık İşlemler',
      'winningTrades': 'Kazançlar',
      'losingTrades': 'Kayıplar',
      'searchSymbol': 'Parite ara (XAU, BTC, EUR)...',
      'noTrades': 'Filtreye uygun işlem bulunamadı',
      'noTradesDesc': 'İşlemlerinizi ve grafiklerinizi kaydetmek için "İşlem Kaydet" butonuna tıklayın.',
      'loadingJournal': 'İŞLEM TERMİNALİ EŞİTLENİYOR...',
      'long': 'AL (LONG)',
      'short': 'SAT (SHORT)',
      'symbol': 'Parite / Varlık Kodu',
      'strategy': 'Uygulanan Strateji',
      'lotSize': 'Lot Büyüklüğü',
      'entryPrice': 'Giriş Fiyatı',
      'exitPrice': 'Çıkış Fiyatı (Opsiyonel)',
      'stopLoss': 'Zarar Durdur (SL)',
      'takeProfit': 'Kar Al (TP)',
      'pnlUsd': 'Net Kar/Zarar (USD)',
      'rrMultiple': 'Risk:Ödül Oranı (Örn: 2.5)',
      'emotions': 'İşlem Psikolojisi / Duygu',
      'analysisNotes': 'Analiz & İşlem Notları',
      'chartScreenshot': 'Grafik Ekran Görüntüsü Yükle',
      'saveTrade': 'İşlemi Günlüğe Kaydet',
      'saving': 'Buluta Kaydediliyor...',
      'openBadge': 'AÇIK ⚡',
      'viewChart': 'Grafiği Görüntüle',
      'deleteConfirm': 'İşlem Silinsin mi?',
      'deleteDesc': 'Bu işlem kaydını günlüğünüzden silmek istediğinize emin misiniz?',
      'delete': 'Sil',
      'cancel': 'İptal',
      'tradeDate': 'İşlem Tarihi',
      'entry': 'Giriş',
      'exit': 'Çıkış',
      'chartViewer': 'Grafik İnceleme',
      'openExternal': 'Yüksek Kalitede Aç ↗',
      'close': 'Kapat',
    },
    'ur': {
      'journalTitle': 'ٹریڈنگ جرنل اور کارکردگی تجزیہ',
      'journalSubtitle': 'اپنی ٹریڈز کو ریکارڈ کریں اور مارکیٹ نفسیات پر عبور حاصل کریں',
      'logTrade': 'نئی ٹریڈ درج کریں',
      'totalTrades': 'کل ٹریڈز',
      'winRate': 'کامیابی کی شرح',
      'netPnl': 'خالص نفع/نقصان (USD)',
      'avgRr': 'اوسط رسک بمقابلہ انعام',
      'bestWin': 'سب سے بڑی جیت',
      'allTrades': 'تمام ٹریڈز',
      'openPositions': 'کھلی پوزیشنز',
      'winningTrades': 'منافع بخش ٹریڈز',
      'losingTrades': 'نقصان والی ٹریڈز',
      'searchSymbol': 'جوڑی تلاش کریں (XAU, BTC)...',
      'noTrades': 'کوئی ٹریڈ موجود نہیں ہے',
      'noTradesDesc': 'اپنی ٹریڈ لاگ کرنے کے لیے اوپر بٹن دبائیں۔',
      'loadingJournal': 'جرنل لوڈ ہو رہا ہے...',
      'long': 'خریدیں (LONG)',
      'short': 'فروخت (SHORT)',
      'symbol': 'جوڑی کا نام',
      'strategy': 'ٹریڈنگ حکمت عملی',
      'lotSize': 'لاٹ سائز',
      'entryPrice': 'انٹری کی قیمت',
      'exitPrice': 'خروج کی قیمت',
      'stopLoss': 'اسٹاپ لاس (SL)',
      'takeProfit': 'ٹیک پرافٹ (TP)',
      'pnlUsd': 'نفع یا نقصان ڈالر میں',
      'rrMultiple': 'رسک ریوارڈ تناسب',
      'emotions': 'نفسیاتی کیفیت',
      'analysisNotes': 'تکنیکی تجزیہ کے نوٹس',
      'chartScreenshot': 'چارٹ کا اسکرین شاٹ منسلک کریں',
      'saveTrade': 'ٹریڈ محفوظ کریں',
      'saving': 'محفوظ ہو رہا ہے...',
      'openBadge': 'جاری ہے ⚡',
      'viewChart': 'چارٹ دیکھیں',
      'deleteConfirm': 'کیا آپ ڈیلیٹ کرنا چاہتے ہیں؟',
      'deleteDesc': 'یہ عمل واپس نہیں لیا جا سکتا۔',
      'delete': 'ڈیلیٹ',
      'cancel': 'منسوخ',
      'tradeDate': 'ٹریڈ کی تاریخ',
      'entry': 'انٹری',
      'exit': 'ایگزٹ',
      'chartViewer': 'چارٹ معائنہ',
      'openExternal': 'بڑے سائز میں کھولیں ↗',
      'close': 'بند کریں',
    },
  };

  static String get(String langCode, String key) {
    final lang = _dict.containsKey(langCode) ? langCode : 'en';
    return _dict[lang]?[key] ?? _dict['en']?[key] ?? key;
  }
}

// ============================================================================
// 📊 JOURNAL ENTRY MODEL
// ============================================================================

class JournalEntry {
  final String id;
  final String tradeDate;
  final String symbol;
  final String positionType; // "LONG" | "SHORT"
  final String? setupStrategy;
  final double? lotSize;
  final double entryPrice;
  final double? stopLoss;
  final double? takeProfit;
  final double? exitPrice;
  final double? profitLossUsd;
  final double? rrMultiple;
  final String? emotions;
  final String? analysisNotes;
  final String? chartImageUrl;
  final String createdAt;

  JournalEntry({
    required this.id,
    required this.tradeDate,
    required this.symbol,
    required this.positionType,
    this.setupStrategy,
    this.lotSize,
    required this.entryPrice,
    this.stopLoss,
    this.takeProfit,
    this.exitPrice,
    this.profitLossUsd,
    this.rrMultiple,
    this.emotions,
    this.analysisNotes,
    this.chartImageUrl,
    required this.createdAt,
  });

  factory JournalEntry.fromJson(Map<String, dynamic> json) {
    return JournalEntry(
      id: json['id']?.toString() ?? '',
      tradeDate: json['trade_date']?.toString() ?? '',
      symbol: json['symbol']?.toString() ?? '',
      positionType: json['position_type']?.toString().toUpperCase() ?? 'LONG',
      setupStrategy: json['setup_strategy']?.toString(),
      lotSize: json['lot_size'] != null ? (json['lot_size'] as num).toDouble() : null,
      entryPrice: (json['entry_price'] as num?)?.toDouble() ?? 0.0,
      stopLoss: json['stop_loss'] != null ? (json['stop_loss'] as num).toDouble() : null,
      takeProfit: json['take_profit'] != null ? (json['take_profit'] as num).toDouble() : null,
      exitPrice: json['exit_price'] != null ? (json['exit_price'] as num).toDouble() : null,
      profitLossUsd: json['profit_loss_usd'] != null ? (json['profit_loss_usd'] as num).toDouble() : null,
      rrMultiple: json['rr_multiple'] != null ? (json['rr_multiple'] as num).toDouble() : null,
      emotions: json['emotions']?.toString(),
      analysisNotes: json['analysis_notes']?.toString(),
      chartImageUrl: json['chart_image_url']?.toString(),
      createdAt: json['created_at']?.toString() ?? '',
    );
  }
}

// ============================================================================
// 📈 STUDENT TRADING JOURNAL SCREEN
// ============================================================================

class StudentTradingJournalScreen extends StatefulWidget {
  const StudentTradingJournalScreen({super.key});

  @override
  State<StudentTradingJournalScreen> createState() =>
      _StudentTradingJournalScreenState();
}

class _StudentTradingJournalScreenState
    extends State<StudentTradingJournalScreen> {
  final supabase = Supabase.instance.client;
  bool isLoading = true;
  List<JournalEntry> entries = [];
  String filter = "all"; // "all", "open", "win", "loss"
  String searchQuery = "";

  // Stat calculations
  double totalProfitLoss = 0.0;
  int winRate = 0;
  int totalTradesCount = 0;
  double avgRiskReward = 0.0;
  double bestWinTrade = 0.0;

  // Ultra-Luxury Design Palette
  static const Color brandPrimary = Color(0xFF6366F1);
  static const Color surfaceWhite = Color(0xFFF8F9FE);
  static const Color cardSurface = Color(0xFFFFFFFF);
  static const Color textDark = Color(0xFF0F172A);
  static const Color textMuted = Color(0xFF64748B);
  static const Color cardBorder = Color(0xFFE2E8F0);
  static const Color emeraldGreen = Color(0xFF10B981);
  static const Color roseRed = Color(0xFFF43F5E);
  static const Color amberWarning = Color(0xFFF59E0B);

  @override
  void initState() {
    super.initState();
    _fetchJournalData();
  }

  Future<void> _fetchJournalData() async {
    setState(() => isLoading = true);
    try {
      final user = supabase.auth.currentUser;
      if (user == null) {
        if (mounted) setState(() => isLoading = false);
        return;
      }

      final journalData = await supabase
          .from("trading_journals")
          .select("*")
          .eq("student_id", user.id)
          .order("trade_date", ascending: false)
          .order("created_at", ascending: false);

      final formatted = (journalData as List)
          .map((j) => JournalEntry.fromJson(j))
          .toList();

      int closedTrades = 0;
      int winningTrades = 0;
      double netPnl = 0.0;
      double totalRr = 0.0;
      int rrCount = 0;
      double highestWin = 0.0;

      for (var entry in formatted) {
        if (entry.profitLossUsd != null) {
          closedTrades++;
          final pnl = entry.profitLossUsd!;
          netPnl += pnl;
          if (pnl > 0) {
            winningTrades++;
            if (pnl > highestWin) highestWin = pnl;
          }
        }
        if (entry.rrMultiple != null && entry.rrMultiple! > 0) {
          totalRr += entry.rrMultiple!;
          rrCount++;
        }
      }

      if (mounted) {
        setState(() {
          entries = formatted;
          totalTradesCount = formatted.length;
          winRate = closedTrades > 0 ? ((winningTrades / closedTrades) * 100).round() : 0;
          totalProfitLoss = netPnl;
          avgRiskReward = rrCount > 0 ? (totalRr / rrCount) : 0.0;
          bestWinTrade = highestWin;
          isLoading = false;
        });
      }
    } catch (e) {
      debugPrint("Error fetching journal: $e");
      if (mounted) setState(() => isLoading = false);
    }
  }

  Future<void> _deleteTrade(String id) async {
    try {
      await supabase.from("trading_journals").delete().eq("id", id);
      await _fetchJournalData();
    } catch (e) {
      debugPrint("Error deleting trade: $e");
    }
  }

  Future<void> _launchExternalUrl(String urlString) async {
    final Uri url = Uri.parse(urlString);
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      debugPrint('Could not launch $urlString');
    }
  }

  List<JournalEntry> get filteredEntries {
    return entries.where((entry) {
      final bool isOpen = entry.profitLossUsd == null;
      final bool isWin = !isOpen && entry.profitLossUsd! > 0;
      final bool isLoss = !isOpen && entry.profitLossUsd! < 0;

      bool matchesFilter = switch (filter) {
        "open" => isOpen,
        "win" => isWin,
        "loss" => isLoss,
        _ => true,
      };

      if (!matchesFilter) return false;

      if (searchQuery.isNotEmpty) {
        final query = searchQuery.toLowerCase();
        final sym = entry.symbol.toLowerCase();
        final strat = (entry.setupStrategy ?? '').toLowerCase();
        return sym.contains(query) || strat.contains(query);
      }

      return true;
    }).toList();
  }

  // ============================================================================
  // 📝 LOG NEW TRADE MODAL SHEET
  // ============================================================================
  void _openLogTradeModal(BuildContext context, String lang, bool isRtl) {
    HapticFeedback.mediumImpact();
    final symbolCtrl = TextEditingController();
    final strategyCtrl = TextEditingController();
    final lotCtrl = TextEditingController();
    final entryCtrl = TextEditingController();
    final slCtrl = TextEditingController();
    final tpCtrl = TextEditingController();
    final exitCtrl = TextEditingController();
    final pnlCtrl = TextEditingController();
    final rrCtrl = TextEditingController();
    final notesCtrl = TextEditingController();

    String posType = "LONG";
    String selectedEmotion = "Disciplined 🧘";
    String chosenDate = DateTime.now().toIso8601String().split('T')[0];
    XFile? localChart;
    bool isSaving = false;

    final quickSymbols = ["XAUUSD", "EURUSD", "GBPUSD", "BTCUSDT", "ETHUSDT", "US30", "NAS100"];
    final quickStrategies = ["SMC / ICT", "Supply & Demand", "Breakout", "Trend Follow", "Scalping"];
    final emotionOptions = [
      "Disciplined 🧘",
      "Confident ⚡",
      "Calm 🌊",
      "FOMO ⚠️",
      "Anxious ⏳",
      "Revenge Trade ❌",
    ];

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (modalCtx, setModalState) {
            return Directionality(
              textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
              child: Center(
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    maxWidth: 720,
                    maxHeight: MediaQuery.of(context).size.height * 0.92,
                  ),
                  child: Container(
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(36),
                    topRight: Radius.circular(36),
                  ),
                  boxShadow: [
                    BoxShadow(color: Colors.black26, blurRadius: 30, offset: Offset(0, -10)),
                  ],
                ),
                child: Column(
                  children: [
                    // Drag indicator
                    Center(
                      child: Container(
                        margin: const EdgeInsets.only(top: 12, bottom: 8),
                        width: 48,
                        height: 5,
                        decoration: BoxDecoration(
                          color: cardBorder,
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),

                    Expanded(
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.fromLTRB(22, 10, 22, 32),
                        physics: const BouncingScrollPhysics(),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Modal Header
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.all(10),
                                      decoration: BoxDecoration(
                                        gradient: const LinearGradient(
                                          colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
                                        ),
                                        borderRadius: BorderRadius.circular(14),
                                      ),
                                      child: const Icon(Icons.show_chart_rounded, color: Colors.white, size: 20),
                                    ),
                                    const SizedBox(width: 12),
                                    Text(
                                      _JournalStrings.get(lang, 'logTrade'),
                                      style: const TextStyle(
                                        color: textDark,
                                        fontSize: 17,
                                        fontWeight: FontWeight.w900,
                                        letterSpacing: -0.3,
                                      ),
                                    ),
                                  ],
                                ),
                                IconButton(
                                  onPressed: () => Navigator.pop(ctx),
                                  icon: const Icon(Icons.close_rounded, color: textMuted),
                                ),
                              ],
                            ),
                            const SizedBox(height: 18),

                            // POSITION TYPE TOGGLE (LONG vs SHORT)
                            Container(
                              padding: const EdgeInsets.all(5),
                              decoration: BoxDecoration(
                                color: surfaceWhite,
                                borderRadius: BorderRadius.circular(18),
                                border: Border.all(color: cardBorder, width: 1.5),
                              ),
                              child: Row(
                                children: [
                                  // LONG
                                  Expanded(
                                    child: GestureDetector(
                                      onTap: () {
                                        HapticFeedback.selectionClick();
                                        setModalState(() => posType = "LONG");
                                      },
                                      child: AnimatedContainer(
                                        duration: const Duration(milliseconds: 200),
                                        padding: const EdgeInsets.symmetric(vertical: 12),
                                        alignment: Alignment.center,
                                        decoration: BoxDecoration(
                                          color: posType == "LONG" ? emeraldGreen : Colors.transparent,
                                          borderRadius: BorderRadius.circular(14),
                                          boxShadow: posType == "LONG"
                                              ? [
                                                  BoxShadow(
                                                    color: emeraldGreen.withValues(alpha: 0.35),
                                                    blurRadius: 10,
                                                    offset: const Offset(0, 3),
                                                  ),
                                                ]
                                              : [],
                                        ),
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            Icon(
                                              Icons.trending_up_rounded,
                                              size: 18,
                                              color: posType == "LONG" ? Colors.white : emeraldGreen,
                                            ),
                                            const SizedBox(width: 6),
                                            Text(
                                              _JournalStrings.get(lang, 'long'),
                                              style: TextStyle(
                                                color: posType == "LONG" ? Colors.white : textDark,
                                                fontWeight: FontWeight.w900,
                                                fontSize: 12,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 6),

                                  // SHORT
                                  Expanded(
                                    child: GestureDetector(
                                      onTap: () {
                                        HapticFeedback.selectionClick();
                                        setModalState(() => posType = "SHORT");
                                      },
                                      child: AnimatedContainer(
                                        duration: const Duration(milliseconds: 200),
                                        padding: const EdgeInsets.symmetric(vertical: 12),
                                        alignment: Alignment.center,
                                        decoration: BoxDecoration(
                                          color: posType == "SHORT" ? roseRed : Colors.transparent,
                                          borderRadius: BorderRadius.circular(14),
                                          boxShadow: posType == "SHORT"
                                              ? [
                                                  BoxShadow(
                                                    color: roseRed.withValues(alpha: 0.35),
                                                    blurRadius: 10,
                                                    offset: const Offset(0, 3),
                                                  ),
                                                ]
                                              : [],
                                        ),
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            Icon(
                                              Icons.trending_down_rounded,
                                              size: 18,
                                              color: posType == "SHORT" ? Colors.white : roseRed,
                                            ),
                                            const SizedBox(width: 6),
                                            Text(
                                              _JournalStrings.get(lang, 'short'),
                                              style: TextStyle(
                                                color: posType == "SHORT" ? Colors.white : textDark,
                                                fontWeight: FontWeight.w900,
                                                fontSize: 12,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 16),

                            // Symbol Selection & Quick Chips
                            _buildInputLabel(_JournalStrings.get(lang, 'symbol'), isRequired: true),
                            const SizedBox(height: 6),
                            SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              physics: const BouncingScrollPhysics(),
                              child: Row(
                                children: quickSymbols.map((sym) {
                                  final isSel = symbolCtrl.text.toUpperCase() == sym;
                                  return Padding(
                                    padding: const EdgeInsets.only(right: 8.0),
                                    child: ChoiceChip(
                                      label: Text(sym),
                                      selected: isSel,
                                      selectedColor: brandPrimary,
                                      labelStyle: TextStyle(
                                        color: isSel ? Colors.white : textDark,
                                        fontWeight: FontWeight.w900,
                                        fontSize: 11,
                                      ),
                                      backgroundColor: surfaceWhite,
                                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                      onSelected: (val) {
                                        setModalState(() {
                                          symbolCtrl.text = sym;
                                        });
                                      },
                                    ),
                                  );
                                }).toList(),
                              ),
                            ),
                            const SizedBox(height: 8),
                            _buildTextField(
                              controller: symbolCtrl,
                              hint: "e.g. XAUUSD or BTCUSDT",
                              icon: Icons.currency_exchange_rounded,
                            ),
                            const SizedBox(height: 14),

                            // Strategy Selection
                            _buildInputLabel(_JournalStrings.get(lang, 'strategy')),
                            const SizedBox(height: 6),
                            SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              physics: const BouncingScrollPhysics(),
                              child: Row(
                                children: quickStrategies.map((strat) {
                                  final isSel = strategyCtrl.text == strat;
                                  return Padding(
                                    padding: const EdgeInsets.only(right: 8.0),
                                    child: ChoiceChip(
                                      label: Text(strat),
                                      selected: isSel,
                                      selectedColor: const Color(0xFF4F46E5),
                                      labelStyle: TextStyle(
                                        color: isSel ? Colors.white : textDark,
                                        fontWeight: FontWeight.w800,
                                        fontSize: 10.5,
                                      ),
                                      backgroundColor: surfaceWhite,
                                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                      onSelected: (val) {
                                        setModalState(() {
                                          strategyCtrl.text = strat;
                                        });
                                      },
                                    ),
                                  );
                                }).toList(),
                              ),
                            ),
                            const SizedBox(height: 8),
                            _buildTextField(
                              controller: strategyCtrl,
                              hint: "e.g. SMC Liquidity Sweep",
                              icon: Icons.auto_graph_rounded,
                            ),
                            const SizedBox(height: 14),

                            // Row: Lot Size & Entry Price
                            Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      _buildInputLabel(_JournalStrings.get(lang, 'lotSize')),
                                      const SizedBox(height: 6),
                                      _buildTextField(
                                        controller: lotCtrl,
                                        hint: "0.10",
                                        keyboardType: const TextInputType.numberWithOptions(decimal: true),
                                        icon: Icons.pie_chart_outline_rounded,
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      _buildInputLabel(_JournalStrings.get(lang, 'entryPrice'), isRequired: true),
                                      const SizedBox(height: 6),
                                      _buildTextField(
                                        controller: entryCtrl,
                                        hint: "2350.50",
                                        keyboardType: const TextInputType.numberWithOptions(decimal: true),
                                        icon: Icons.login_rounded,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 14),

                            // Row: Stop Loss & Take Profit
                            Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      _buildInputLabel(_JournalStrings.get(lang, 'stopLoss')),
                                      const SizedBox(height: 6),
                                      _buildTextField(
                                        controller: slCtrl,
                                        hint: "2340.00",
                                        keyboardType: const TextInputType.numberWithOptions(decimal: true),
                                        icon: Icons.shield_outlined,
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      _buildInputLabel(_JournalStrings.get(lang, 'takeProfit')),
                                      const SizedBox(height: 6),
                                      _buildTextField(
                                        controller: tpCtrl,
                                        hint: "2380.00",
                                        keyboardType: const TextInputType.numberWithOptions(decimal: true),
                                        icon: Icons.crisis_alert_rounded,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 14),

                            // Row: Exit Price & Net PnL (USD)
                            Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      _buildInputLabel(_JournalStrings.get(lang, 'exitPrice')),
                                      const SizedBox(height: 6),
                                      _buildTextField(
                                        controller: exitCtrl,
                                        hint: "Leave blank if open",
                                        keyboardType: const TextInputType.numberWithOptions(decimal: true),
                                        icon: Icons.logout_rounded,
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      _buildInputLabel(_JournalStrings.get(lang, 'pnlUsd')),
                                      const SizedBox(height: 6),
                                      _buildTextField(
                                        controller: pnlCtrl,
                                        hint: "+250 or -75",
                                        keyboardType: const TextInputType.numberWithOptions(signed: true, decimal: true),
                                        icon: Icons.attach_money_rounded,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 14),

                            // R:R Multiple & Trade Date
                            Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      _buildInputLabel(_JournalStrings.get(lang, 'rrMultiple')),
                                      const SizedBox(height: 6),
                                      _buildTextField(
                                        controller: rrCtrl,
                                        hint: "e.g. 3.2",
                                        keyboardType: const TextInputType.numberWithOptions(decimal: true),
                                        icon: Icons.balance_rounded,
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      _buildInputLabel(_JournalStrings.get(lang, 'tradeDate')),
                                      const SizedBox(height: 6),
                                      GestureDetector(
                                        onTap: () async {
                                          final picked = await showDatePicker(
                                            context: context,
                                            initialDate: DateTime.now(),
                                            firstDate: DateTime(2020),
                                            lastDate: DateTime.now().add(const Duration(days: 30)),
                                          );
                                          if (picked != null) {
                                            setModalState(() {
                                              chosenDate = picked.toIso8601String().split('T')[0];
                                            });
                                          }
                                        },
                                        child: Container(
                                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
                                          decoration: BoxDecoration(
                                            color: surfaceWhite,
                                            borderRadius: BorderRadius.circular(16),
                                            border: Border.all(color: cardBorder, width: 1.5),
                                          ),
                                          child: Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text(
                                                chosenDate,
                                                style: const TextStyle(
                                                  color: textDark,
                                                  fontWeight: FontWeight.w900,
                                                  fontSize: 12,
                                                ),
                                              ),
                                              const Icon(Icons.calendar_today_rounded, size: 16, color: brandPrimary),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),

                            // Trading Psychology / Emotions Chips
                            _buildInputLabel(_JournalStrings.get(lang, 'emotions')),
                            const SizedBox(height: 6),
                            Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: emotionOptions.map((emo) {
                                final isSel = selectedEmotion == emo;
                                return ChoiceChip(
                                  label: Text(emo),
                                  selected: isSel,
                                  selectedColor: brandPrimary.withValues(alpha: 0.15),
                                  labelStyle: TextStyle(
                                    color: isSel ? brandPrimary : textDark,
                                    fontWeight: FontWeight.w900,
                                    fontSize: 11,
                                  ),
                                  backgroundColor: surfaceWhite,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    side: BorderSide(
                                      color: isSel ? brandPrimary : cardBorder,
                                      width: 1.2,
                                    ),
                                  ),
                                  onSelected: (val) {
                                    setModalState(() => selectedEmotion = emo);
                                  },
                                );
                              }).toList(),
                            ),
                            const SizedBox(height: 16),

                            // Analysis Notes
                            _buildInputLabel(_JournalStrings.get(lang, 'analysisNotes')),
                            const SizedBox(height: 6),
                            _buildTextField(
                              controller: notesCtrl,
                              hint: "What confirmations did you see? Key takeaways & learnings...",
                              maxLines: 3,
                              icon: Icons.edit_note_rounded,
                            ),
                            const SizedBox(height: 16),

                            // Chart Screenshot Attachment
                            _buildInputLabel(_JournalStrings.get(lang, 'chartScreenshot')),
                            const SizedBox(height: 6),
                            GestureDetector(
                              onTap: () async {
                                final file = await AppMediaPicker.instance.pickImage(
                                  maxWidth: 1920,
                                  maxHeight: 1920,
                                );
                                if (file != null) {
                                  setModalState(() => localChart = XFile(file.path));
                                }
                              },
                              child: Container(
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  color: surfaceWhite,
                                  borderRadius: BorderRadius.circular(18),
                                  border: Border.all(
                                    color: localChart != null ? emeraldGreen : cardBorder,
                                    width: 1.5,
                                  ),
                                ),
                                child: Row(
                                  children: [
                                    Icon(
                                      localChart != null ? Icons.check_circle_rounded : Icons.add_photo_alternate_rounded,
                                      color: localChart != null ? emeraldGreen : brandPrimary,
                                      size: 24,
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            localChart != null
                                                ? localChart!.name
                                                : _JournalStrings.get(lang, 'chartScreenshot'),
                                            style: TextStyle(
                                              color: localChart != null ? textDark : textMuted,
                                              fontSize: 12,
                                              fontWeight: FontWeight.bold,
                                            ),
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                          const SizedBox(height: 2),
                                          Text(
                                            localChart != null
                                                ? "Ready to upload to Cloudflare R2"
                                                : "Tap to select TradingView / MetaTrader screenshot",
                                            style: const TextStyle(
                                              color: textMuted,
                                              fontSize: 10,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    if (localChart != null)
                                      IconButton(
                                        icon: const Icon(Icons.cancel_rounded, color: roseRed, size: 20),
                                        onPressed: () => setModalState(() => localChart = null),
                                      ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(height: 26),

                            // Save Button
                            SizedBox(
                              width: double.infinity,
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: brandPrimary,
                                  foregroundColor: Colors.white,
                                  elevation: 0,
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                                  padding: const EdgeInsets.symmetric(vertical: 16),
                                ),
                                onPressed: isSaving
                                    ? null
                                    : () async {
                                        final sym = symbolCtrl.text.trim();
                                        final entryVal = double.tryParse(entryCtrl.text.trim());

                                        if (sym.isEmpty || entryVal == null) {
                                          ScaffoldMessenger.of(context).showSnackBar(
                                            const SnackBar(
                                              content: Text("Please fill Symbol and Entry Price"),
                                              backgroundColor: roseRed,
                                            ),
                                          );
                                          return;
                                        }

                                        setModalState(() => isSaving = true);
                                        try {
                                          final user = supabase.auth.currentUser;
                                          if (user == null) return;

                                          String? uploadedChartUrl;
                                          if (localChart != null) {
                                            final fileExt = localChart!.name.split('.').last;
                                            final fileName = '${user.id}-${DateTime.now().millisecondsSinceEpoch}.$fileExt';
                                            final bytes = await localChart!.readAsBytes();

                                            uploadedChartUrl = await CloudflareStorageService.instance.upload(
                                              bucket: 'safiacademy-media',
                                              path: 'journal_charts/$fileName',
                                              bytes: bytes,
                                            );
                                          }

                                          final lotVal = double.tryParse(lotCtrl.text.trim());
                                          final slVal = double.tryParse(slCtrl.text.trim());
                                          final tpVal = double.tryParse(tpCtrl.text.trim());
                                          final exitVal = double.tryParse(exitCtrl.text.trim());
                                          final pnlVal = double.tryParse(pnlCtrl.text.trim());
                                          final rrVal = double.tryParse(rrCtrl.text.trim());

                                          await supabase.from("trading_journals").insert({
                                            'student_id': user.id,
                                            'trade_date': chosenDate,
                                            'symbol': sym.toUpperCase(),
                                            'position_type': posType,
                                            'setup_strategy': strategyCtrl.text.trim().isEmpty ? null : strategyCtrl.text.trim(),
                                            'lot_size': lotVal,
                                            'entry_price': entryVal,
                                            'stop_loss': slVal,
                                            'take_profit': tpVal,
                                            'exit_price': exitVal,
                                            'profit_loss_usd': pnlVal,
                                            'rr_multiple': rrVal,
                                            'emotions': selectedEmotion,
                                            'analysis_notes': notesCtrl.text.trim().isEmpty ? null : notesCtrl.text.trim(),
                                            'chart_image_url': uploadedChartUrl,
                                          });

                                          if (ctx.mounted) Navigator.pop(ctx);
                                          await _fetchJournalData();
                                        } catch (err) {
                                          debugPrint("Save trade failed: $err");
                                          if (context.mounted) {
                                            ScaffoldMessenger.of(context).showSnackBar(
                                              SnackBar(content: Text("Error: $err"), backgroundColor: roseRed),
                                            );
                                          }
                                        } finally {
                                          if (modalCtx.mounted) setModalState(() => isSaving = false);
                                        }
                                      },
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    if (isSaving) ...[
                                      const SizedBox(
                                        width: 18,
                                        height: 18,
                                        child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                                      ),
                                      const SizedBox(width: 10),
                                    ] else
                                      const Icon(Icons.cloud_upload_rounded, size: 20),
                                    const SizedBox(width: 8),
                                    Text(
                                      isSaving
                                          ? _JournalStrings.get(lang, 'saving')
                                          : _JournalStrings.get(lang, 'saveTrade'),
                                      style: const TextStyle(
                                        fontSize: 13,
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
                  ],
                ),
              ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildInputLabel(String label, {bool isRequired = false}) {
    return Row(
      children: [
        Text(
          label.toUpperCase(),
          style: const TextStyle(
            color: textMuted,
            fontSize: 9.5,
            fontWeight: FontWeight.w900,
            letterSpacing: 0.8,
          ),
        ),
        if (isRequired)
          const Text(
            " *",
            style: TextStyle(color: roseRed, fontWeight: FontWeight.bold),
          ),
      ],
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
    IconData? icon,
    TextInputType keyboardType = TextInputType.text,
    int maxLines = 1,
  }) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      maxLines: maxLines,
      style: const TextStyle(
        color: textDark,
        fontSize: 12.5,
        fontWeight: FontWeight.bold,
      ),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: textMuted, fontSize: 11.5),
        prefixIcon: icon != null ? Icon(icon, color: textMuted, size: 18) : null,
        filled: true,
        fillColor: surfaceWhite,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: cardBorder, width: 1.5),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: cardBorder, width: 1.5),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: brandPrimary, width: 1.5),
        ),
      ),
    );
  }

  // ============================================================================
  // 🖼️ IN-APP CHART VIEWER DIALOG
  // ============================================================================
  void _openChartViewer(BuildContext context, String imageUrl, String symbol, String lang) {
    showDialog(
      context: context,
      builder: (ctx) {
        return Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: const EdgeInsets.all(12),
          child: Container(
            constraints: const BoxConstraints(maxWidth: 800),
            decoration: BoxDecoration(
              color: const Color(0xFF0F172A),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: Colors.white24, width: 1.5),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Top Action Bar
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.candlestick_chart_rounded, color: Colors.white, size: 20),
                          const SizedBox(width: 8),
                          Text(
                            "$symbol • ${_JournalStrings.get(lang, 'chartViewer')}",
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 13,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          TextButton.icon(
                            style: TextButton.styleFrom(
                              foregroundColor: emeraldGreen,
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                            ),
                            icon: const Icon(Icons.open_in_new_rounded, size: 14),
                            label: Text(
                              _JournalStrings.get(lang, 'openExternal'),
                              style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
                            ),
                            onPressed: () => _launchExternalUrl(imageUrl),
                          ),
                          IconButton(
                            icon: const Icon(Icons.close_rounded, color: Colors.white70),
                            onPressed: () => Navigator.pop(ctx),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const Divider(color: Colors.white12, height: 1),

                // Pinch-to-zoom interactive viewer
                Flexible(
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: InteractiveViewer(
                        minScale: 0.8,
                        maxScale: 4.0,
                        child: Image.network(
                          imageUrl,
                          fit: BoxFit.contain,
                          loadingBuilder: (context, child, loadingProgress) {
                            if (loadingProgress == null) return child;
                            return const SizedBox(
                              height: 300,
                              child: Center(
                                child: CircularProgressIndicator(color: brandPrimary),
                              ),
                            );
                          },
                          errorBuilder: (context, error, stackTrace) => const SizedBox(
                            height: 200,
                            child: Center(
                              child: Text(
                                "Failed to load chart image",
                                style: TextStyle(color: Colors.white54),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // ============================================================================
  // 🗑️ DELETE TRADE CONFIRMATION DIALOG
  // ============================================================================
  void _confirmDeleteTrade(BuildContext context, String id, String symbol, String lang) {
    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
          title: Text(
            "${_JournalStrings.get(lang, 'deleteConfirm')} ($symbol)",
            style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16),
          ),
          content: Text(
            _JournalStrings.get(lang, 'deleteDesc'),
            style: const TextStyle(color: textMuted, fontSize: 12),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text(
                _JournalStrings.get(lang, 'cancel'),
                style: const TextStyle(color: textMuted, fontWeight: FontWeight.bold),
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: roseRed,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              onPressed: () async {
                Navigator.pop(ctx);
                await _deleteTrade(id);
              },
              child: Text(
                _JournalStrings.get(lang, 'delete'),
                style: const TextStyle(fontWeight: FontWeight.w900),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<Locale>(
      valueListenable: LanguageService.instance.localeNotifier,
      builder: (context, currentLocale, _) {
        final lang = currentLocale.languageCode;
        final isRtl = LanguageService.isRtl(lang);
        final screenWidth = MediaQuery.of(context).size.width;
        final isTablet = screenWidth >= 800;

        return Directionality(
          textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
          child: Scaffold(
            backgroundColor: surfaceWhite,
            body: SafeArea(
              child: isLoading
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const CircularProgressIndicator(color: brandPrimary, strokeWidth: 2.5),
                          const SizedBox(height: 16),
                          Text(
                            _JournalStrings.get(lang, 'loadingJournal'),
                            style: const TextStyle(
                              color: textMuted,
                              fontSize: 10.5,
                              fontWeight: FontWeight.w900,
                              letterSpacing: 1.5,
                            ),
                          ),
                        ],
                      ),
                    )
                  : RefreshIndicator(
                      onRefresh: _fetchJournalData,
                      color: brandPrimary,
                      child: SingleChildScrollView(
                        padding: EdgeInsets.fromLTRB(
                          isTablet ? 24.0 : 16.0,
                          12.0,
                          isTablet ? 24.0 : 16.0,
                          100.0,
                        ),
                        physics: const AlwaysScrollableScrollPhysics(parent: BouncingScrollPhysics()),
                        child: Center(
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 1200),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // ================= 1. TERMINAL HEADER =================
                                _buildHeader(lang, isRtl),
                                const SizedBox(height: 20),

                                // ================= 2. ANALYTICS STAT METRICS =================
                                _buildStatsRow(lang),
                                const SizedBox(height: 20),

                                // ================= 3. FILTER & SEARCH BAR =================
                                _buildFilterBar(lang),
                                const SizedBox(height: 16),

                                // ================= 4. TRADE CARDS LIST =================
                                _buildTradesList(lang),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
            ),
            floatingActionButton: FloatingActionButton.extended(
              backgroundColor: brandPrimary,
              foregroundColor: Colors.white,
              elevation: 4,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
              icon: const Icon(Icons.add_rounded),
              label: Text(
                _JournalStrings.get(lang, 'logTrade'),
                style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 12),
              ),
              onPressed: () => _openLogTradeModal(context, lang, isRtl),
            ),
          ),
        );
      },
    );
  }

  // ============================================================================
  // 🌟 TERMINAL HEADER WIDGET
  // ============================================================================
  Widget _buildHeader(String lang, bool isRtl) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: cardSurface,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: brandPrimary.withValues(alpha: 0.2), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: brandPrimary.withValues(alpha: 0.08),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF6366F1), Color(0xFF4F46E5)],
                    ),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Icon(
                    Icons.auto_graph_rounded,
                    color: Colors.white,
                    size: 22,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _JournalStrings.get(lang, 'journalTitle'),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w900,
                          color: textDark,
                          letterSpacing: -0.3,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        _JournalStrings.get(lang, 'journalSubtitle'),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 10.5,
                          color: textMuted,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          IconButton(
            style: IconButton.styleFrom(
              backgroundColor: surfaceWhite,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
              side: const BorderSide(color: cardBorder),
            ),
            icon: const Icon(Icons.refresh_rounded, color: textDark, size: 20),
            tooltip: 'Sync',
            onPressed: _fetchJournalData,
          ),
        ],
      ),
    );
  }

  // ============================================================================
  // 📊 STATS METRIC ROW
  // ============================================================================
  Widget _buildStatsRow(String lang) {
    final bool isPositive = totalProfitLoss >= 0;

    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth > 650;

        final statCards = [
          // Net PnL
          _buildStatCard(
            title: _JournalStrings.get(lang, 'netPnl'),
            value: "${isPositive ? '+' : ''}\$${totalProfitLoss.toStringAsFixed(2)}",
            icon: Icons.monetization_on_rounded,
            valueColor: isPositive ? emeraldGreen : roseRed,
            accentBg: (isPositive ? emeraldGreen : roseRed).withValues(alpha: 0.1),
          ),
          // Win Rate
          _buildStatCard(
            title: _JournalStrings.get(lang, 'winRate'),
            value: "$winRate%",
            icon: Icons.pie_chart_rounded,
            valueColor: winRate >= 50 ? emeraldGreen : amberWarning,
            accentBg: (winRate >= 50 ? emeraldGreen : amberWarning).withValues(alpha: 0.1),
          ),
          // Total Executions
          _buildStatCard(
            title: _JournalStrings.get(lang, 'totalTrades'),
            value: "$totalTradesCount",
            icon: Icons.candlestick_chart_rounded,
            valueColor: brandPrimary,
            accentBg: brandPrimary.withValues(alpha: 0.1),
          ),
          // Avg R:R
          _buildStatCard(
            title: _JournalStrings.get(lang, 'avgRr'),
            value: avgRiskReward > 0 ? "1:${avgRiskReward.toStringAsFixed(1)} R" : "N/A",
            icon: Icons.balance_rounded,
            valueColor: const Color(0xFF8B5CF6),
            accentBg: const Color(0xFF8B5CF6).withValues(alpha: 0.1),
          ),
        ];

        if (isWide) {
          return Row(
            children: statCards.map((c) => Expanded(child: Padding(padding: const EdgeInsets.symmetric(horizontal: 4.0), child: c))).toList(),
          );
        }

        // Mobile: 2x2 Grid
        return Column(
          children: [
            Row(
              children: [
                Expanded(child: statCards[0]),
                const SizedBox(width: 8),
                Expanded(child: statCards[1]),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(child: statCards[2]),
                const SizedBox(width: 8),
                Expanded(child: statCards[3]),
              ],
            ),
          ],
        );
      },
    );
  }

  Widget _buildStatCard({
    required String title,
    required String value,
    required IconData icon,
    required Color valueColor,
    required Color accentBg,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: cardSurface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: cardBorder, width: 1.5),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title.toUpperCase(),
                style: const TextStyle(
                  fontSize: 8.5,
                  fontWeight: FontWeight.w900,
                  color: textMuted,
                  letterSpacing: 0.6,
                ),
              ),
              Container(
                padding: const EdgeInsets.all(5),
                decoration: BoxDecoration(color: accentBg, borderRadius: BorderRadius.circular(8)),
                child: Icon(icon, color: valueColor, size: 14),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w900,
              color: valueColor,
              fontFamily: 'monospace',
              letterSpacing: -0.5,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  // ============================================================================
  // 🔍 FILTER & SEARCH BAR WIDGET
  // ============================================================================
  Widget _buildFilterBar(String lang) {
    final openCount = entries.where((e) => e.profitLossUsd == null).length;
    final winCount = entries.where((e) => e.profitLossUsd != null && e.profitLossUsd! > 0).length;
    final lossCount = entries.where((e) => e.profitLossUsd != null && e.profitLossUsd! < 0).length;

    return Column(
      children: [
        // Search TextField
        TextField(
          onChanged: (val) => setState(() => searchQuery = val.trim()),
          style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.bold, color: textDark),
          decoration: InputDecoration(
            hintText: _JournalStrings.get(lang, 'searchSymbol'),
            hintStyle: const TextStyle(color: textMuted, fontSize: 11.5),
            prefixIcon: const Icon(Icons.search_rounded, color: textMuted, size: 18),
            suffixIcon: searchQuery.isNotEmpty
                ? IconButton(
                    icon: const Icon(Icons.clear_rounded, size: 16),
                    onPressed: () => setState(() => searchQuery = ""),
                  )
                : null,
            filled: true,
            fillColor: cardSurface,
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18),
              borderSide: const BorderSide(color: cardBorder, width: 1.5),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18),
              borderSide: const BorderSide(color: cardBorder, width: 1.5),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18),
              borderSide: const BorderSide(color: brandPrimary, width: 1.5),
            ),
          ),
        ),
        const SizedBox(height: 12),

        // Filter Pills Row
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          physics: const BouncingScrollPhysics(),
          child: Row(
            children: [
              _buildFilterChip("all", _JournalStrings.get(lang, 'allTrades'), entries.length, Icons.list_alt_rounded),
              const SizedBox(width: 8),
              _buildFilterChip("open", _JournalStrings.get(lang, 'openPositions'), openCount, Icons.hourglass_top_rounded, color: amberWarning),
              const SizedBox(width: 8),
              _buildFilterChip("win", _JournalStrings.get(lang, 'winningTrades'), winCount, Icons.emoji_events_rounded, color: emeraldGreen),
              const SizedBox(width: 8),
              _buildFilterChip("loss", _JournalStrings.get(lang, 'losingTrades'), lossCount, Icons.trending_down_rounded, color: roseRed),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildFilterChip(String id, String label, int count, IconData icon, {Color? color}) {
    final bool isSelected = filter == id;
    final activeColor = color ?? brandPrimary;

    return GestureDetector(
      onTap: () {
        HapticFeedback.selectionClick();
        setState(() => filter = id);
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
        decoration: BoxDecoration(
          color: isSelected ? activeColor : cardSurface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? activeColor : cardBorder,
            width: 1.5,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: activeColor.withValues(alpha: 0.25),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                ]
              : [],
        ),
        child: Row(
          children: [
            Icon(
              icon,
              size: 15,
              color: isSelected ? Colors.white : activeColor,
            ),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(
                color: isSelected ? Colors.white : textDark,
                fontSize: 11,
                fontWeight: FontWeight.w900,
              ),
            ),
            const SizedBox(width: 6),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: isSelected ? Colors.white.withValues(alpha: 0.25) : surfaceWhite,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                "$count",
                style: TextStyle(
                  color: isSelected ? Colors.white : textMuted,
                  fontSize: 9.5,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ============================================================================
  // 📋 TRADES LIST WIDGET
  // ============================================================================
  Widget _buildTradesList(String lang) {
    final list = filteredEntries;

    if (list.isEmpty) {
      return Container(
        padding: const EdgeInsets.all(40),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: cardSurface,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: cardBorder, width: 1.5),
        ),
        child: Column(
          children: [
            Icon(Icons.query_stats_rounded, size: 48, color: textMuted.withValues(alpha: 0.4)),
            const SizedBox(height: 14),
            Text(
              _JournalStrings.get(lang, 'noTrades'),
              style: const TextStyle(
                color: textDark,
                fontSize: 14,
                fontWeight: FontWeight.w900,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              _JournalStrings.get(lang, 'noTradesDesc'),
              style: const TextStyle(
                color: textMuted,
                fontSize: 11.5,
                fontWeight: FontWeight.w500,
                height: 1.45,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      );
    }

    final screenWidth = MediaQuery.of(context).size.width;
    final isTablet = screenWidth >= 800;

    if (isTablet) {
      final col1 = <JournalEntry>[];
      final col2 = <JournalEntry>[];
      for (int i = 0; i < list.length; i++) {
        if (i % 2 == 0) {
          col1.add(list[i]);
        } else {
          col2.add(list[i]);
        }
      }

      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              children: col1
                  .map((e) => Padding(
                        padding: const EdgeInsets.only(bottom: 14),
                        child: _buildTradeCard(context, e, lang),
                      ))
                  .toList(),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              children: col2
                  .map((e) => Padding(
                        padding: const EdgeInsets.only(bottom: 14),
                        child: _buildTradeCard(context, e, lang),
                      ))
                  .toList(),
            ),
          ),
        ],
      );
    }

    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: list.length,
      separatorBuilder: (_, _) => const SizedBox(height: 12),
      itemBuilder: (context, index) => _buildTradeCard(context, list[index], lang),
    );
  }

  Widget _buildTradeCard(BuildContext context, JournalEntry entry, String lang) {
    final bool isOpen = entry.profitLossUsd == null;
    final bool isWin = !isOpen && entry.profitLossUsd! > 0;
    final bool isLong = entry.positionType == 'LONG';

    final borderTint = isOpen
        ? amberWarning
        : isWin
            ? emeraldGreen
            : roseRed;

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: cardSurface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: borderTint.withValues(alpha: 0.35), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: borderTint.withValues(alpha: 0.05),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Row: Position Tag, Symbol, Strategy & PnL
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  // Position Pill
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                    decoration: BoxDecoration(
                      color: isLong
                          ? emeraldGreen.withValues(alpha: 0.12)
                          : roseRed.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          isLong ? Icons.trending_up_rounded : Icons.trending_down_rounded,
                          size: 14,
                          color: isLong ? emeraldGreen : roseRed,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          entry.positionType,
                          style: TextStyle(
                            color: isLong ? emeraldGreen : roseRed,
                            fontSize: 9.5,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    entry.symbol,
                    style: const TextStyle(
                      color: textDark,
                      fontWeight: FontWeight.w900,
                      fontSize: 15,
                      letterSpacing: -0.2,
                    ),
                  ),
                  if (entry.setupStrategy != null && entry.setupStrategy!.isNotEmpty) ...[
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: surfaceWhite,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: cardBorder),
                      ),
                      child: Text(
                        entry.setupStrategy!,
                        style: const TextStyle(
                          color: textMuted,
                          fontSize: 9,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ],
              ),

              // PnL or Open Badge
              isOpen
                  ? Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: amberWarning.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        _JournalStrings.get(lang, 'openBadge'),
                        style: const TextStyle(
                          color: amberWarning,
                          fontSize: 9.5,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    )
                  : Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: (isWin ? emeraldGreen : roseRed).withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        "${isWin ? '+' : ''}\$${entry.profitLossUsd?.toStringAsFixed(2)}",
                        style: TextStyle(
                          color: isWin ? emeraldGreen : roseRed,
                          fontWeight: FontWeight.w900,
                          fontSize: 13,
                          fontFamily: 'monospace',
                        ),
                      ),
                    ),
            ],
          ),
          const SizedBox(height: 12),

          // Metrics Row: Entry, Exit, SL, TP, Lot
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: surfaceWhite,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: cardBorder),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildMetricCol(_JournalStrings.get(lang, 'entry'), "${entry.entryPrice}"),
                Container(width: 1, height: 24, color: cardBorder),
                _buildMetricCol(
                  _JournalStrings.get(lang, 'exit'),
                  entry.exitPrice != null ? "${entry.exitPrice}" : "...",
                ),
                if (entry.lotSize != null) ...[
                  Container(width: 1, height: 24, color: cardBorder),
                  _buildMetricCol("Lot", "${entry.lotSize}"),
                ],
                if (entry.rrMultiple != null) ...[
                  Container(width: 1, height: 24, color: cardBorder),
                  _buildMetricCol("R:R", "1:${entry.rrMultiple}"),
                ],
              ],
            ),
          ),

          if (entry.analysisNotes != null && entry.analysisNotes!.isNotEmpty) ...[
            const SizedBox(height: 10),
            Text(
              entry.analysisNotes!,
              style: const TextStyle(
                color: textMuted,
                fontSize: 11,
                fontWeight: FontWeight.w500,
                height: 1.4,
              ),
            ),
          ],

          const SizedBox(height: 12),
          // Bottom Row: Date, Emotion & Actions (Chart / Delete)
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Text(
                    entry.tradeDate,
                    style: const TextStyle(
                      color: textMuted,
                      fontSize: 10.5,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  if (entry.emotions != null && entry.emotions!.isNotEmpty) ...[
                    const SizedBox(width: 8),
                    Text("•", style: TextStyle(color: textMuted.withValues(alpha: 0.5))),
                    const SizedBox(width: 8),
                    Text(
                      entry.emotions!,
                      style: const TextStyle(
                        color: brandPrimary,
                        fontSize: 10.5,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ],
              ),

              Row(
                children: [
                  if (entry.chartImageUrl != null && entry.chartImageUrl!.isNotEmpty)
                    TextButton.icon(
                      style: TextButton.styleFrom(
                        foregroundColor: brandPrimary,
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      ),
                      icon: const Icon(Icons.image_search_rounded, size: 16),
                      label: Text(
                        _JournalStrings.get(lang, 'viewChart'),
                        style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w900),
                      ),
                      onPressed: () => _openChartViewer(context, entry.chartImageUrl!, entry.symbol, lang),
                    ),
                  IconButton(
                    icon: const Icon(Icons.delete_outline_rounded, color: textMuted, size: 18),
                    tooltip: 'Delete',
                    onPressed: () => _confirmDeleteTrade(context, entry.id, entry.symbol, lang),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMetricCol(String label, String value) {
    return Column(
      children: [
        Text(
          label.toUpperCase(),
          style: const TextStyle(
            fontSize: 8.5,
            fontWeight: FontWeight.w900,
            color: textMuted,
            letterSpacing: 0.5,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: const TextStyle(
            fontSize: 11.5,
            fontWeight: FontWeight.w900,
            color: textDark,
            fontFamily: 'monospace',
          ),
        ),
      ],
    );
  }
}
