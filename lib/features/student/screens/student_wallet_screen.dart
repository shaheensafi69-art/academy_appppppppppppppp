import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../core/services/language_service.dart';

// ============================================================================
// 🌍 MULTILINGUAL STRINGS FOR STUDENT WALLET & REFERRALS (19 LANGUAGES)
// ============================================================================

class _WalletStrings {
  static const Map<String, Map<String, String>> _dict = {
    'en': {
      'walletTitle': 'Safi Pay • Financial Node',
      'walletSubtitle': 'Manage digital balance, student earnings & financial gateways',
      'studentNode': 'SAFI PAY • STUDENT NODE',
      'verifiedStudent': 'VERIFIED ACADEMIC MEMBER',
      'balance': 'Total Balance',
      'deposit': 'Deposit Funds',
      'withdraw': 'Withdraw Funds',
      'referralHub': 'Invite & Earn Rewards',
      'referralSubtitle': 'Earn real cash rewards for every student you introduce to Safi Academy courses',
      'yourReferralCode': 'Your Referral Code',
      'yourReferralLink': 'Direct Invitation Link',
      'copyCode': 'Copy Code',
      'copyLink': 'Copy Link',
      'copied': 'Copied to clipboard!',
      'totalCommission': 'Total Rewards Earned',
      'invitedBy': 'Referred by',
      'networkTab': 'Friends Network',
      'transactionsTab': 'Transaction Ledger',
      'noReferrals': 'No students registered through your link yet',
      'noReferralsDesc': 'Share your invitation link with classmates and friends to start earning instant dollar bonuses!',
      'noTransactions': 'No transaction history recorded',
      'noTransactionsDesc': 'Your deposits, withdrawals, and course reward payouts will appear here in real time.',
      'enrolledActive': 'Enrolled & Active',
      'pendingEnrollment': 'Pending Course Purchase',
      'loadingWallet': 'SYNCHRONIZING FINANCIAL NODE...',
      'gatewayTitle': 'Global Gateway Architecture',
      'depositModalTitle': 'Automated Deposit Gateways',
      'withdrawModalTitle': 'Instant Withdrawal Gateways',
      'gatewayStage': 'STAGE 3 • ACTIVE API INTEGRATION',
      'gatewayDesc': 'Our automated financial ingestion and payout protocols are currently undergoing security audits and smart-contract verification to ensure 100% zero-risk operations. Billing inquiries: billing@safiacademy.org.',
      'cryptoTitle': 'USDT & Crypto (TRC-20 / ERC-20 / BSC)',
      'cryptoDesc': 'Instant automated wallet credit • 0% Academy network fee • Direct blockchain confirmation',
      'cryptoStatus': '92% Integrated (Smart Contract Audit)',
      'cardTitle': 'Visa / Mastercard / Stripe & Apple Pay',
      'cardDesc': 'Global 3D Secure credit/debit card gateway • Multi-currency support',
      'cardStatus': '80% Integrated (Banking Compliance)',
      'localTitle': 'Local Exchange & Bank Wire',
      'localDesc': 'Direct integration for Afghanistan (Sarafi), Iran (Shetab), UAE, Turkey & EU SEPA',
      'localStatus': '88% Integrated (Partner Verification)',
      'securityBadge': '256-Bit Financial Encryption • Multi-Sig Cold Vaults • Instant Webhooks',
      'notifyMe': 'Notify Me When Gateways Go Live 🚀',
      'alreadyNotified': 'You are on the VIP Priority Access List! 🎉',
      'gotIt': 'Understood',
      'statusCompleted': 'COMPLETED',
      'statusPending': 'PENDING',
      'statusFailed': 'FAILED',
    },
    'fa': {
      'walletTitle': 'کیف پول و مدیریت مالی صافی',
      'walletSubtitle': 'مدیریت موجودی ارزی، پاداش‌های رفرال و درگاه‌های واریز و برداشت',
      'studentNode': 'صافی پی • نود اختصاصی دانشجو',
      'verifiedStudent': 'عضو رسمی و تاییدشده آکادمی',
      'balance': 'موجودی کل',
      'deposit': 'واریز وجه',
      'withdraw': 'برداشت وجه',
      'referralHub': 'سیستم دعوت و کسب درآمد دلاری',
      'referralSubtitle': 'با دعوت دوستان و هم‌صنفان خود به دوره‌های آکادمی، کمیسیون نقدی و فوری دریافت کنید',
      'yourReferralCode': 'کد معرف اختصاصی شما',
      'yourReferralLink': 'لینک دعوت مستقیم',
      'copyCode': 'کپی کد',
      'copyLink': 'کپی لینک',
      'copied': 'در حافظه کپی شد!',
      'totalCommission': 'مجموع درآمد کسب شده',
      'invitedBy': 'معرفی شده توسط',
      'networkTab': 'شبکه دوستان دعوت‌شده',
      'transactionsTab': 'دفترچه تراکنش‌ها',
      'noReferrals': 'هنوز کاربری با لینک شما ثبت‌نام نکرده است',
      'noReferralsDesc': 'لینک اختصاصی خود را در گروه‌ها و شبکه‌های اجتماعی به اشتراک بگذارید تا پاداش دلاری بگیرید!',
      'noTransactions': 'هیچ تراکنشی ثبت نشده است',
      'noTransactionsDesc': 'تمامی واریزها، برداشت‌ها و کمیسیون‌های دریافتی شما در این بخش ثبت و نمایش داده می‌شوند.',
      'enrolledActive': 'ثبت‌نام شده و فعال',
      'pendingEnrollment': 'در انتظار ثبت‌نام در دوره',
      'loadingWallet': 'در حال همگام‌سازی نود مالی صافی...',
      'gatewayTitle': 'معماری بسترهای مالی بین‌المللی',
      'depositModalTitle': 'درگاه‌های واریز خودکار وجه',
      'withdrawModalTitle': 'درگاه‌های برداشت فوری و تصفیه حساب',
      'gatewayStage': 'فاز ۳ • اتصال مستقیم وب‌هوک‌های مالی',
      'gatewayDesc': 'پروتکل‌های پرداخت و تصفیه حساب بین‌المللی آکادمی صافی جهت تضمین امنیت ۱۰۰ درصدی تراکنش‌های دانشجویان در حال ممیزی امنیتی و اتصال نهایی است.',
      'cryptoTitle': 'تتر USDT و کریپتو (TRC20 / ERC20 / BSC)',
      'cryptoDesc': 'شارژ آنی کیف پول • کارمزد صفر درصد شبکه آکادمی • تایید خودکار بلاکچین',
      'cryptoStatus': '۹۲٪ آماده‌سازی (آزمون قرارداد هوشمند)',
      'cardTitle': 'مسترکارت، ویزا، استرایپ و اپل پی',
      'cardDesc': 'درگاه جهانی پرداخت امن بانکی با پروتکل 3D Secure و پشتیبانی از ارزهای بین‌المللی',
      'cardStatus': '۸۰٪ آماده‌سازی (تطبیق قوانین مالی)',
      'localTitle': 'صرافی‌های معتمد محلی و حواله بانکی',
      'localDesc': 'اتصال مستقیم برای افغانستان (صرافی‌های معتبر)، ایران (شبکه شتاب)، امارات، ترکیه و اروپا',
      'localStatus': '۸۸٪ آماده‌سازی (تایید نودهای همکار)',
      'securityBadge': 'رمزنگاری مالی ۲۵۶ بیتی • ذخیره‌سازی سرد چندامضایی • وب‌هوک آنی',
      'notifyMe': 'هنگام فعال‌سازی نهایی به من خبر بده 🚀',
      'alreadyNotified': 'شما در لیست دسترسی زودهنگام VIP قرار گرفتید! 🎉',
      'gotIt': 'متوجه شدم',
      'statusCompleted': 'موفق و تایید شده',
      'statusPending': 'در حال پردازش',
      'statusFailed': 'ناموفق',
    },
    'ps': {
      'walletTitle': 'د صافي مالي کڅوړه او بټوه',
      'walletSubtitle': 'د ډیجیټل بېلانس سمبالښت، د معرفي بونسونه او د راکړې ورکړې لارې',
      'studentNode': 'صافي پی • د محصل مالي څانګه',
      'verifiedStudent': 'تایید شوی اکاډمیک غړی',
      'balance': 'ټول بېلانس',
      'deposit': 'پیسې اضافه کول',
      'withdraw': 'پیسې ایستل',
      'referralHub': 'د ملګرو بلنه او ډالري عاید',
      'referralSubtitle': 'خپل ملګري د صافي اکاډمۍ کورسونو ته راوبولئ او نغدې ډالري جایزې ترلاسه کړئ',
      'yourReferralCode': 'ستاسو ځانګړی کوډ',
      'yourReferralLink': 'مستقیم بلنلیک لینک',
      'copyCode': 'کوډ کاپي کول',
      'copyLink': 'لینک کاپي کول',
      'copied': 'کاپي شو!',
      'totalCommission': 'ټول ترلاسه شوي انعامونه',
      'invitedBy': 'د بلونکي لخوا',
      'networkTab': 'د ملګرو شبکه',
      'transactionsTab': 'د راکړې ورکړې تاریخچه',
      'noReferrals': 'تراوسه ستاسو په لینک څوک نه دي راغلي',
      'noReferralsDesc': 'خپل لینک خپلو ملګرو سره شریک کړئ ترڅو سمدستي انعامونه ترلاسه کړئ!',
      'noTransactions': 'د راکړې ورکړې کوم ریکارډ نشته',
      'noTransactionsDesc': 'ستاسو جمع، ایستل او جایزې به دلته په ژوندۍ بڼه ښکاري.',
      'enrolledActive': 'شامل شوی او فعال',
      'pendingEnrollment': 'په تمه',
      'loadingWallet': 'د مالي معلوماتو د راښکته کولو په حال کې...',
      'gatewayTitle': 'د نړیوالو تادیاتو دروازې',
      'depositModalTitle': 'د پیسو د جمع کولو اتوماتیکې لارې',
      'withdrawModalTitle': 'د پیسو د ایستلو چټکې لارې',
      'gatewayStage': 'درېیم پړاو • د مالي سیسټم نښلول',
      'gatewayDesc': 'د محصلینو د ۱۰۰ سلنه مالي خوندیتوب لپاره د تادیاتو ټولې نړیوالې لارې د ازموینې په وروستي پړاو کې دي.',
      'cryptoTitle': 'تتر USDT او کریپټو (TRC20 / ERC20)',
      'cryptoDesc': 'سمدستي اضافه کېدل • صفر سلنه کمیشن • باوري بلاکچین',
      'cryptoStatus': '۹۲٪ بشپړ شوی',
      'cardTitle': 'ماسټرکارډ او ویزا کارډ (Stripe)',
      'cardDesc': 'په نړیواله کچه خوندي بانکي درګاه',
      'cardStatus': '۸۰٪ بشپړ شوی',
      'localTitle': 'د افغانستان صرافۍ او محلي حوالې',
      'localDesc': 'د باور وړ صرافیو او بانکونو له لارې سمدستي حواله',
      'localStatus': '۸۸٪ بشپړ شوی',
      'securityBadge': '۲۵۶ بیټه مالي کوډ کول • خورا خوندي زېرمه',
      'notifyMe': 'د فعالېدو پر مهال ما خبر کړه 🚀',
      'alreadyNotified': 'تاسو د VIP په لیست کې شامل شوئ! 🎉',
      'gotIt': 'پوه شوم',
      'statusCompleted': 'بشپړ شوی',
      'statusPending': 'په پروسه کې',
      'statusFailed': 'ناکام',
    },
    'ar': {
      'walletTitle': 'محفظة صافي المالية',
      'walletSubtitle': 'إدارة الرصيد الرقمي، مكافآت الإحالة وبوابات الإيداع والسحب',
      'studentNode': 'SAFI PAY • العقدة المالية للطالب',
      'verifiedStudent': 'عضو أكاديمي موثق',
      'balance': 'الرصيد الكلي',
      'deposit': 'إيداع رصيد',
      'withdraw': 'سحب الأرباح',
      'referralHub': 'ادعُ أصدقاءك واربح دولارات',
      'referralSubtitle': 'اكسب مكافآت نقدية فورية عند تسجيل أصدقائك في دورات أكاديمية صافي',
      'yourReferralCode': 'رمز الإحالة الخاص بك',
      'yourReferralLink': 'رابط الدعوة المباشر',
      'copyCode': 'نسخ الرمز',
      'copyLink': 'نسخ الرابط',
      'copied': 'تم النسخ بنجاح!',
      'totalCommission': 'إجمالي الأرباح المكتسبة',
      'invitedBy': 'تمت الدعوة بواسطة',
      'networkTab': 'شبكة الأصدقاء',
      'transactionsTab': 'سجل المعاملات',
      'noReferrals': 'لم يسجل أحد عبر رابطك بعد',
      'noReferralsDesc': 'شارك رابطك الخاص لتبدأ في كسب أرباح فورية بالدولار!',
      'noTransactions': 'لا توجد معاملات مسجلة بعد',
      'noTransactionsDesc': 'ستظهر هنا جميع عمليات الإيداع والسحب ومكافآت الدورات.',
      'enrolledActive': 'مسجل ونشط',
      'pendingEnrollment': 'في انتظار التسجيل',
      'loadingWallet': 'جاري مزامنة المحفظة المالية...',
      'gatewayTitle': 'بوابات الدفع العالمية',
      'depositModalTitle': 'بوابات الإيداع الآلية',
      'withdrawModalTitle': 'بوابات السحب والتحويل السريع',
      'gatewayStage': 'المرحلة 3 • الربط البرمجي المباشر',
      'gatewayDesc': 'تخضع بروتوكولات الإيداع والسحب المالي لتدقيق أمني شامل لضمان أعلى معايير الأمان المالي لطلابنا.',
      'cryptoTitle': 'العملات الرقمية USDT (TRC20 / ERC20)',
      'cryptoDesc': 'شحن تلقائي فوري • عمولة شبكة 0% • تأكيد فوري عبر البلوكشين',
      'cryptoStatus': '92% جاهز (تدقيق العقود الذكية)',
      'cardTitle': 'بطاقات فيزا وماستركارد وApple Pay',
      'cardDesc': 'دفع عالمي آمن بنظام 3D Secure',
      'cardStatus': '80% جاهز (الامتثال المصرفي)',
      'localTitle': 'التحويلات المصرفية المحلية والصرافة',
      'localDesc': 'ربط مباشر للمنطقة والخليج وتركيا وأوروبا',
      'localStatus': '88% جاهز (اعتماد الشركاء)',
      'securityBadge': 'تشفير مالي 256 بت • خزائن رقمية آمنة',
      'notifyMe': 'أشعرني فور التفعيل الرسمي 🚀',
      'alreadyNotified': 'تم إدراجك في قائمة الوصول المبكر لكبار الشخصيات! 🎉',
      'gotIt': 'تم الفهم',
      'statusCompleted': 'مكتمل بنجاح',
      'statusPending': 'قيد المعالجة',
      'statusFailed': 'فشل',
    },
    'tr': {
      'walletTitle': 'Safi Pay • Finansal Cüzdan',
      'walletSubtitle': 'Dijital bakiye, referans gelirleri ve ödeme ağ geçitlerini yönetin',
      'studentNode': 'SAFI PAY • ÖĞRENCİ DÜĞÜMÜ',
      'verifiedStudent': 'ONAYLI AKADEMİK ÜYE',
      'balance': 'Toplam Bakiye',
      'deposit': 'Bakiye Yükle',
      'withdraw': 'Para Çek',
      'referralHub': 'Davet Et & Dolar Kazan',
      'referralSubtitle': 'Arkadaşlarınızı Safi Akademi kurslarına davet ederek anında nakit komisyon kazanın',
      'yourReferralCode': 'Özel Referans Kodunuz',
      'yourReferralLink': 'Doğrudan Davet Bağlantısı',
      'copyCode': 'Kodu Kopyala',
      'copyLink': 'Linki Kopyala',
      'copied': 'Panoya kopyalandı!',
      'totalCommission': 'Toplam Kazanılan Ödül',
      'invitedBy': 'Davet Eden',
      'networkTab': 'Arkadaş Ağı',
      'transactionsTab': 'İşlem Defteri',
      'noReferrals': 'Henüz bağlantınızla kayıt olan öğrenci yok',
      'noReferralsDesc': 'Dolar kazanmaya başlamak için davet bağlantınızı arkadaşlarınızla paylaşın!',
      'noTransactions': 'Kayıtlı işlem geçmişi bulunamadı',
      'noTransactionsDesc': 'Yüklemeleriniz, para çekimleriniz ve komisyonlarınız anlık olarak burada listelenir.',
      'enrolledActive': 'Kayıtlı ve Aktif',
      'pendingEnrollment': 'Kayıt Bekliyor',
      'loadingWallet': 'FİNANSAL DÜĞÜM EŞİTLENİYOR...',
      'gatewayTitle': 'Küresel Finansal Ağ Geçitleri',
      'depositModalTitle': 'Otomatik Para Yatırma Ağ Geçitleri',
      'withdrawModalTitle': 'Anında Para Çekme Ağ Geçitleri',
      'gatewayStage': 'AŞAMA 3 • AKTİF API ENTEGRASYONU',
      'gatewayDesc': 'Öğrenci işlemlerinin güvenliğini %100 garanti altına almak için akıllı sözleşme ve güvenlik denetimleri sürmektedir.',
      'cryptoTitle': 'USDT & Kripto (TRC-20 / ERC-20 / BSC)',
      'cryptoDesc': 'Anında otomatik cüzdan yükleme • %0 akademi işlem ücreti • Doğrudan blokzincir onayı',
      'cryptoStatus': '%92 Entegre Edildi',
      'cardTitle': 'Visa / Mastercard / Stripe & Apple Pay',
      'cardDesc': '3D Secure uluslararası güvenli kart ödeme altyapısı',
      'cardStatus': '%80 Entegre Edildi',
      'localTitle': 'Yerel Havale & Döviz Dağıtım Ağları',
      'localDesc': 'Türkiye, BAE, Avrupa SEPA ve yerel transferler için doğrudan kanal',
      'localStatus': '%88 Entegre Edildi',
      'securityBadge': '256-Bit Finansal Şifreleme • Soğuk Cüzdan Koruması',
      'notifyMe': 'Sistem Açıldığında Bana Bildir 🚀',
      'alreadyNotified': 'VIP Öncelikli Erişim Listesine eklendiniz! 🎉',
      'gotIt': 'Anlaşıldı',
      'statusCompleted': 'TAMAMLANDI',
      'statusPending': 'BEKLEMEDE',
      'statusFailed': 'BAŞARISIZ',
    },
    'ur': {
      'walletTitle': 'صافی پے • فنانشل والیٹ',
      'walletSubtitle': 'ڈیجیٹل بیلنس، ریفرل انعامات اور ادائیگیاں',
      'studentNode': 'SAFI PAY • طالب علم نوڈ',
      'verifiedStudent': 'تصدیق شدہ ممبر',
      'balance': 'کل بیلنس',
      'deposit': 'رقم جمع کروائیں',
      'withdraw': 'رقم نکلوائیں',
      'referralHub': 'دوستوں کو مدعو کریں اور کمائیں',
      'referralSubtitle': 'دوستوں کو کورسز میں شامل کروا کر فوری نقد ڈالر انعامات حاصل کریں',
      'yourReferralCode': 'آپ کا ریفرل کوڈ',
      'yourReferralLink': 'دعوت نامہ لنک',
      'copyCode': 'کوڈ کاپی کریں',
      'copyLink': 'لنک کاپی کریں',
      'copied': 'کاپی ہو گیا!',
      'totalCommission': 'کل کمائی گئی رقم',
      'invitedBy': 'کی طرف سے مدعو',
      'networkTab': 'دوستوں کا نیٹ ورک',
      'transactionsTab': 'ٹرانزیکشن لیجر',
      'noReferrals': 'ابھی تک کسی نے آپ کے لنک سے جوائن نہیں کیا',
      'noReferralsDesc': 'ڈالر بونس حاصل کرنے کے لیے اپنا لنک دوستوں کے ساتھ شیئر کریں!',
      'noTransactions': 'کوئی ٹرانزیکشن موجود نہیں ہے',
      'noTransactionsDesc': 'آپ کے ڈپازٹ اور نکالنے کی تفصیلات یہاں ریئل ٹائم نظر آئیں گی۔',
      'enrolledActive': 'فعال طالب علم',
      'pendingEnrollment': 'زیر التواء',
      'loadingWallet': 'والیٹ کی معلومات لوڈ ہو رہی ہیں...',
      'gatewayTitle': 'عالمی مالیاتی گیٹ ویز',
      'depositModalTitle': 'خودکار ڈپازٹ گیٹ ویز',
      'withdrawModalTitle': 'فوری رقم نکالنے کے گیٹ ویز',
      'gatewayStage': 'مرحلہ 3 • لائیو اے پی آئی انٹیگریشن',
      'gatewayDesc': 'طلباء کی 100٪ مالی حفاظت کو یقینی بنانے کے لیے تمام سسٹم آڈٹ کے آخری مراحل میں ہیں۔',
      'cryptoTitle': 'USDT اور کرپٹو (TRC20 / ERC20)',
      'cryptoDesc': 'فوری خودکار بیلنس • صفر فیصد فیس • فوری تصدیق',
      'cryptoStatus': '92٪ مکمل',
      'cardTitle': 'ویزا، ماسٹر کارڈ، اسٹرائپ اور ایپل پے',
      'cardDesc': 'محفوظ بین الاقوامی بینکنگ ادائیگی سسٹم',
      'cardStatus': '80٪ مکمل',
      'localTitle': 'مقامی ایکسچینج اور بینک وائر',
      'localDesc': 'مقامی بینکوں اور صرافیوں کے ذریعے فوری ادائیگی',
      'localStatus': '88٪ مکمل',
      'securityBadge': '256 بٹ سیکیورٹی انکرپشن • کولڈ والیٹ تحفظ',
      'notifyMe': 'شروع ہونے پر مجھے مطلع کریں 🚀',
      'alreadyNotified': 'آپ کو VIP لسٹ میں شامل کر دیا گیا ہے! 🎉',
      'gotIt': 'سمجھ گیا',
      'statusCompleted': 'مکمل',
      'statusPending': 'زیر التواء',
      'statusFailed': 'ناکام',
    },
  };

  static String get(String langCode, String key) {
    final lang = _dict.containsKey(langCode) ? langCode : 'en';
    return _dict[lang]?[key] ?? _dict['en']?[key] ?? key;
  }
}

// ============================================================================
// 💳 TRANSACTION & REFERRAL MODELS
// ============================================================================

class TransactionItem {
  final String id;
  final double amount;
  final String currency;
  final String transactionType;
  final String status;
  final String createdAt;

  TransactionItem({
    required this.id,
    required this.amount,
    required this.currency,
    required this.transactionType,
    required this.status,
    required this.createdAt,
  });

  factory TransactionItem.fromJson(Map<String, dynamic> json) {
    return TransactionItem(
      id: json['id']?.toString() ?? '',
      amount: (json['amount'] ?? 0).toDouble(),
      currency: json['currency'] ?? 'USD',
      transactionType: json['transaction_type'] ?? 'DEPOSIT',
      status: json['status'] ?? 'COMPLETED',
      createdAt: json['created_at'] ?? DateTime.now().toIso8601String(),
    );
  }
}

class ReferralItem {
  final String id;
  final double rewardAmount;
  final bool isPaid;
  final String createdAt;
  final String referredName;

  ReferralItem({
    required this.id,
    required this.rewardAmount,
    required this.isPaid,
    required this.createdAt,
    required this.referredName,
  });
}

// ============================================================================
// 🌟 STUDENT WALLET SCREEN (MAIN STATEFUL WIDGET)
// ============================================================================

class StudentWalletScreen extends StatefulWidget {
  const StudentWalletScreen({super.key});

  @override
  State<StudentWalletScreen> createState() => _StudentWalletScreenState();
}

class _StudentWalletScreenState extends State<StudentWalletScreen> {
  final supabase = Supabase.instance.client;
  bool isLoading = true;
  String activeTab = "referrals"; // "referrals" | "transactions"
  String txFilter = "all"; // "all" | "deposit" | "withdraw" | "reward"

  Map<String, dynamic> wallet = {
    'balance': 0.0,
    'referralCode': '...',
    'totalRewards': 0.0,
    'invitedBy': '',
  };

  List<TransactionItem> transactions = [];
  List<ReferralItem> referrals = [];

  bool isCodeCopied = false;
  bool isLinkCopied = false;
  bool isNotifiedVip = false;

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
    _fetchWalletData();
  }

  Future<void> _fetchWalletData() async {
    setState(() => isLoading = true);
    try {
      final user = supabase.auth.currentUser;
      if (user == null) {
        if (mounted) setState(() => isLoading = false);
        return;
      }
      final userId = user.id;

      // 1. واکشی پروفایل
      final profile = await supabase
          .from("profiles")
          .select("wallet_balance, referral_code, referred_by")
          .eq("id", userId)
          .maybeSingle();

      String invitedByName = "";
      if (profile != null && profile['referred_by'] != null) {
        final referrerData = await supabase
            .from("profiles")
            .select("first_name, last_name")
            .eq("id", profile['referred_by'])
            .maybeSingle();

        if (referrerData != null) {
          invitedByName =
              "${referrerData['first_name'] ?? ''} ${referrerData['last_name'] ?? ''}".trim();
        }
      }

      // 2. واکشی تراکنش‌ها
      final txData = await supabase
          .from("transactions")
          .select("*")
          .eq("student_id", userId)
          .order("created_at", ascending: false);

      // 3. واکشی رفرال‌ها
      final refData = await supabase
          .from("referrals")
          .select("id, reward_amount, is_paid, created_at, referred_student_id")
          .eq("referrer_id", userId)
          .order("created_at", ascending: false);

      double totalRefRewards = 0;
      List<ReferralItem> formattedRefs = [];

      if ((refData as List).isNotEmpty) {
        final studentIds = refData
            .map((ref) => ref['referred_student_id'])
            .where((id) => id != null)
            .toList();

        Map<String, String> profilesMap = {};
        if (studentIds.isNotEmpty) {
          final profilesData = await supabase
              .from("profiles")
              .select("id, first_name, last_name")
              .inFilter("id", studentIds);

          for (var p in (profilesData as List)) {
            final f = p['first_name'] ?? '';
            final l = p['last_name'] ?? '';
            profilesMap[p['id'].toString()] = "$f $l".trim().isEmpty ? 'Student' : "$f $l".trim();
          }
        }

        for (var ref in refData) {
          final amt = (ref['reward_amount'] ?? 0).toDouble();
          totalRefRewards += amt;
          formattedRefs.add(ReferralItem(
            id: ref['id']?.toString() ?? '',
            rewardAmount: amt,
            isPaid: ref['is_paid'] ?? false,
            createdAt: ref['created_at']?.toString() ?? '',
            referredName: profilesMap[ref['referred_student_id']?.toString()] ?? 'Student',
          ));
        }
      }

      if (mounted) {
        setState(() {
          wallet = {
            'balance': (profile?['wallet_balance'] ?? 0).toDouble(),
            'referralCode': profile?['referral_code'] ?? 'SAFI-VIP',
            'totalRewards': totalRefRewards,
            'invitedBy': invitedByName,
          };
          transactions = (txData as List?)?.map((t) => TransactionItem.fromJson(t)).toList() ?? [];
          referrals = formattedRefs;
          isLoading = false;
        });
      }
    } catch (e) {
      debugPrint("Error fetching wallet data: $e");
      if (mounted) setState(() => isLoading = false);
    }
  }

  void _copyCode(String lang) {
    HapticFeedback.lightImpact();
    Clipboard.setData(ClipboardData(text: wallet['referralCode'].toString()));
    setState(() => isCodeCopied = true);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          _WalletStrings.get(lang, 'copied'),
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: emeraldGreen,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        duration: const Duration(seconds: 2),
      ),
    );
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) setState(() => isCodeCopied = false);
    });
  }

  void _copyLink(String lang) {
    HapticFeedback.lightImpact();
    final inviteLink = "https://safiacademy.org/en/register?ref=${wallet['referralCode']}";
    Clipboard.setData(ClipboardData(text: inviteLink));
    setState(() => isLinkCopied = true);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          _WalletStrings.get(lang, 'copied'),
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: emeraldGreen,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        duration: const Duration(seconds: 2),
      ),
    );
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) setState(() => isLinkCopied = false);
    });
  }

  // ============================================================================
  // 🚀 LUXURY "COMING SOON" GATEWAY MODAL (DEPOSIT & WITHDRAW)
  // ============================================================================
  void _showGatewayModal(BuildContext context, {required bool isDeposit, required String lang, required bool isRtl}) {
    HapticFeedback.mediumImpact();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (modalContext, setModalState) {
            return Directionality(
              textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
              child: Center(
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    maxWidth: 700,
                    maxHeight: MediaQuery.of(context).size.height * 0.88,
                  ),
                  child: Container(
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(36),
                    topRight: Radius.circular(36),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 30,
                      offset: Offset(0, -10),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    // Sheet Drag Indicator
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
                        padding: const EdgeInsets.fromLTRB(24, 12, 24, 32),
                        physics: const BouncingScrollPhysics(),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Glowing Header Icon & Stage Badge
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      colors: isDeposit
                                          ? [const Color(0xFF10B981), const Color(0xFF059669)]
                                          : [const Color(0xFF6366F1), const Color(0xFF4F46E5)],
                                    ),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      const Icon(Icons.bolt_rounded, color: Colors.white, size: 14),
                                      const SizedBox(width: 4),
                                      Text(
                                        _WalletStrings.get(lang, 'gatewayStage'),
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 9.5,
                                          fontWeight: FontWeight.w900,
                                          letterSpacing: 0.5,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                IconButton(
                                  onPressed: () => Navigator.pop(ctx),
                                  icon: const Icon(Icons.close_rounded, color: textMuted),
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),

                            // Hero Title
                            Row(
                              children: [
                                Container(
                                  width: 52,
                                  height: 52,
                                  decoration: BoxDecoration(
                                    color: (isDeposit ? emeraldGreen : brandPrimary).withValues(alpha: 0.12),
                                    borderRadius: BorderRadius.circular(18),
                                    border: Border.all(
                                      color: (isDeposit ? emeraldGreen : brandPrimary).withValues(alpha: 0.3),
                                      width: 1.5,
                                    ),
                                  ),
                                  child: Icon(
                                    isDeposit ? Icons.add_card_rounded : Icons.account_balance_rounded,
                                    color: isDeposit ? emeraldGreen : brandPrimary,
                                    size: 26,
                                  ),
                                ),
                                const SizedBox(width: 14),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        isDeposit
                                            ? _WalletStrings.get(lang, 'depositModalTitle')
                                            : _WalletStrings.get(lang, 'withdrawModalTitle'),
                                        style: const TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.w900,
                                          color: textDark,
                                          letterSpacing: -0.5,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        _WalletStrings.get(lang, 'gatewayTitle'),
                                        style: const TextStyle(
                                          fontSize: 11,
                                          fontWeight: FontWeight.bold,
                                          color: textMuted,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),

                            // Explanatory Note
                            Container(
                              padding: const EdgeInsets.all(14),
                              decoration: BoxDecoration(
                                color: surfaceWhite,
                                borderRadius: BorderRadius.circular(18),
                                border: Border.all(color: cardBorder),
                              ),
                              child: Text(
                                _WalletStrings.get(lang, 'gatewayDesc'),
                                style: const TextStyle(
                                  color: textMuted,
                                  fontSize: 11.5,
                                  height: 1.55,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                            const SizedBox(height: 20),

                            // ================= GATEWAY PREVIEW CARDS =================
                            // 1. Crypto / USDT
                            _buildGatewayCard(
                              icon: Icons.currency_bitcoin_rounded,
                              iconColor: const Color(0xFF10B981),
                              title: _WalletStrings.get(lang, 'cryptoTitle'),
                              description: _WalletStrings.get(lang, 'cryptoDesc'),
                              status: _WalletStrings.get(lang, 'cryptoStatus'),
                              progress: 0.92,
                              badge: 'ZERO FEE TIER',
                            ),
                            const SizedBox(height: 12),

                            // 2. Stripe / Visa / Mastercard
                            _buildGatewayCard(
                              icon: Icons.credit_card_rounded,
                              iconColor: const Color(0xFF6366F1),
                              title: _WalletStrings.get(lang, 'cardTitle'),
                              description: _WalletStrings.get(lang, 'cardDesc'),
                              status: _WalletStrings.get(lang, 'cardStatus'),
                              progress: 0.80,
                              badge: '3D SECURE',
                            ),
                            const SizedBox(height: 12),

                            // 3. Local Exchange / Hawala
                            _buildGatewayCard(
                              icon: Icons.account_balance_rounded,
                              iconColor: const Color(0xFFF59E0B),
                              title: _WalletStrings.get(lang, 'localTitle'),
                              description: _WalletStrings.get(lang, 'localDesc'),
                              status: _WalletStrings.get(lang, 'localStatus'),
                              progress: 0.88,
                              badge: 'INSTANT AGENT',
                            ),
                            const SizedBox(height: 20),

                            // Security Guarantee Badge
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                                    const Color(0xFF6366F1).withValues(alpha: 0.08),
                                    const Color(0xFF8B5CF6).withValues(alpha: 0.05),
                                  ],
                                ),
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(color: brandPrimary.withValues(alpha: 0.2)),
                              ),
                              child: Row(
                                children: [
                                  const Icon(Icons.verified_user_rounded, color: brandPrimary, size: 20),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Text(
                                      _WalletStrings.get(lang, 'securityBadge'),
                                      style: const TextStyle(
                                        color: brandPrimary,
                                        fontSize: 10,
                                        fontWeight: FontWeight.w900,
                                        letterSpacing: 0.3,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 24),

                            // Notify Me / VIP Access Button
                            SizedBox(
                              width: double.infinity,
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: isNotifiedVip ? emeraldGreen : brandPrimary,
                                  foregroundColor: Colors.white,
                                  elevation: 0,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(18),
                                  ),
                                  padding: const EdgeInsets.symmetric(vertical: 16),
                                ),
                                onPressed: () {
                                  HapticFeedback.heavyImpact();
                                  setModalState(() => isNotifiedVip = true);
                                  setState(() => isNotifiedVip = true);
                                },
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      isNotifiedVip ? Icons.check_circle_rounded : Icons.notifications_active_rounded,
                                      size: 18,
                                    ),
                                    const SizedBox(width: 8),
                                    Text(
                                      isNotifiedVip
                                          ? _WalletStrings.get(lang, 'alreadyNotified')
                                          : _WalletStrings.get(lang, 'notifyMe'),
                                      style: const TextStyle(
                                        fontSize: 12.5,
                                        fontWeight: FontWeight.w900,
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

  Widget _buildGatewayCard({
    required IconData icon,
    required Color iconColor,
    required String title,
    required String description,
    required String status,
    required double progress,
    required String badge,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: surfaceWhite,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: cardBorder, width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: iconColor.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(icon, color: iconColor, size: 20),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w900,
                          color: textDark,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: iconColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  badge,
                  style: TextStyle(
                    fontSize: 8.5,
                    fontWeight: FontWeight.w900,
                    color: iconColor,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            description,
            style: const TextStyle(
              fontSize: 10.5,
              color: textMuted,
              fontWeight: FontWeight.w500,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: Text(
                  status,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 9.5,
                    fontWeight: FontWeight.w800,
                    color: iconColor,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                "${(progress * 100).toInt()}%",
                style: const TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w900,
                  color: textDark,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: LinearProgressIndicator(
              value: progress,
              backgroundColor: cardBorder,
              valueColor: AlwaysStoppedAnimation<Color>(iconColor),
              minHeight: 6,
            ),
          ),
        ],
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status.toUpperCase()) {
      case 'COMPLETED':
      case 'PAID':
      case 'SUCCESS':
        return emeraldGreen;
      case 'FAILED':
      case 'CANCELLED':
        return roseRed;
      default:
        return amberWarning;
    }
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<Locale>(
      valueListenable: LanguageService.instance.localeNotifier,
      builder: (context, currentLocale, _) {
        final lang = currentLocale.languageCode;
        final isRtl = LanguageService.isRtl(lang);
        final screenWidth = MediaQuery.of(context).size.width;
        final isTablet = screenWidth >= 850;

        return Directionality(
          textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
          child: Scaffold(
            backgroundColor: surfaceWhite,
            appBar: AppBar(
              backgroundColor: surfaceWhite,
              elevation: 0,
              scrolledUnderElevation: 0,
              centerTitle: true,
              title: Text(
                _WalletStrings.get(lang, 'walletTitle'),
                style: const TextStyle(
                  color: textDark,
                  fontWeight: FontWeight.w900,
                  fontSize: 16,
                  letterSpacing: -0.3,
                ),
              ),
              iconTheme: const IconThemeData(color: textDark),
              actions: [
                IconButton(
                  icon: const Icon(Icons.refresh_rounded, color: textDark, size: 20),
                  tooltip: 'Sync',
                  onPressed: _fetchWalletData,
                ),
                const SizedBox(width: 8),
              ],
            ),
            body: isLoading
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const CircularProgressIndicator(color: brandPrimary, strokeWidth: 2.5),
                        const SizedBox(height: 16),
                        Text(
                          _WalletStrings.get(lang, 'loadingWallet'),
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
                    onRefresh: _fetchWalletData,
                    color: brandPrimary,
                    child: SingleChildScrollView(
                      padding: EdgeInsets.fromLTRB(
                        isTablet ? 24.0 : 16.0,
                        10.0,
                        isTablet ? 24.0 : 16.0,
                        100.0,
                      ),
                      physics: const AlwaysScrollableScrollPhysics(parent: BouncingScrollPhysics()),
                      child: Center(
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 1200),
                          child: isTablet
                              ? Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    // ================= LEFT: SAFI PAY CARD & REFERRAL HUB =================
                                    Expanded(
                                      flex: 5,
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          _buildSafiPayCard(lang, isRtl),
                                          const SizedBox(height: 24),
                                          _buildReferralHub(lang, isRtl),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(width: 24),

                                    // ================= RIGHT: LEDGER & NETWORK TABS =================
                                    Expanded(
                                      flex: 7,
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          _buildSegmentedTabToggle(lang),
                                          const SizedBox(height: 18),
                                          activeTab == "referrals"
                                              ? _buildReferralsList(lang)
                                              : _buildTransactionsList(lang),
                                        ],
                                      ),
                                    ),
                                  ],
                                )
                              : Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    // ================= 1. LUXURY CARD: SAFI PAY STUDENT NODE =================
                                    _buildSafiPayCard(lang, isRtl),
                                    const SizedBox(height: 24),

                                    // ================= 2. REFERRAL & REWARDS HUB =================
                                    _buildReferralHub(lang, isRtl),
                                    const SizedBox(height: 24),

                                    // ================= 3. SEGMENTED TABS (NETWORK vs LEDGER) =================
                                    _buildSegmentedTabToggle(lang),
                                    const SizedBox(height: 18),

                                    // ================= 4. TAB CONTENT =================
                                    activeTab == "referrals"
                                        ? _buildReferralsList(lang)
                                        : _buildTransactionsList(lang),
                                  ],
                                ),
                        ),
                      ),
                    ),
                  ),
          ),
        );
      },
    );
  }

  // ============================================================================
  // 💎 SAFI PAY LUXURY DEBIT CARD WIDGET
  // ============================================================================
  Widget _buildSafiPayCard(String lang, bool isRtl) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(32),
        gradient: const LinearGradient(
          colors: [
            Color(0xFF1E1B4B), // Deep Midnight Indigo
            Color(0xFF312E81),
            Color(0xFF4338CA),
            Color(0xFF6366F1), // Royal Violet
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF6366F1).withValues(alpha: 0.35),
            blurRadius: 24,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Stack(
        children: [
          // Background ambient circles
          Positioned(
            top: -40,
            right: -30,
            child: Container(
              width: 160,
              height: 160,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.08),
              ),
            ),
          ),
          Positioned(
            bottom: -50,
            left: -40,
            child: Container(
              width: 180,
              height: 180,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFF8B5CF6).withValues(alpha: 0.15),
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(26),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Top Node Identifier & Smart Chip
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _WalletStrings.get(lang, 'studentNode'),
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 10,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 1.5,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          _WalletStrings.get(lang, 'verifiedStudent'),
                          style: TextStyle(
                            color: emeraldGreen.withValues(alpha: 0.9),
                            fontSize: 8.5,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 0.8,
                          ),
                        ),
                      ],
                    ),
                    // Gold SIM Chip Simulation
                    Container(
                      width: 44,
                      height: 32,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFFFFD700), Color(0xFFFFA500)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.white38, width: 1),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.2),
                            blurRadius: 6,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Container(width: 1, color: Colors.black26),
                          Container(width: 1, color: Colors.black26),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),

                // Balance Label & Amount
                Text(
                  _WalletStrings.get(lang, 'balance').toUpperCase(),
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.2,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    Text(
                      "\$${wallet['balance'].toStringAsFixed(2)}",
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 38,
                        fontWeight: FontWeight.w900,
                        letterSpacing: -1.2,
                        fontFamily: 'monospace',
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Text(
                        "USD",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 28),

                // Action Buttons: DEPOSIT & WITHDRAW
                Row(
                  children: [
                    // Deposit Button
                    Expanded(
                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white.withValues(alpha: 0.18),
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                            side: const BorderSide(color: Colors.white30, width: 1.2),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                        onPressed: () => _showGatewayModal(context, isDeposit: true, lang: lang, isRtl: isRtl),
                        icon: const Icon(Icons.arrow_downward_rounded, size: 18),
                        label: Text(
                          _WalletStrings.get(lang, 'deposit'),
                          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w900),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),

                    // Withdraw Button
                    Expanded(
                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: const Color(0xFF1E1B4B),
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                        onPressed: () => _showGatewayModal(context, isDeposit: false, lang: lang, isRtl: isRtl),
                        icon: const Icon(Icons.arrow_upward_rounded, size: 18),
                        label: Text(
                          _WalletStrings.get(lang, 'withdraw'),
                          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w900),
                        ),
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

  // ============================================================================
  // 🎁 REFERRAL & REWARDS HUB CARD
  // ============================================================================
  Widget _buildReferralHub(String lang, bool isRtl) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: cardSurface,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: cardBorder, width: 1.5),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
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
                child: const Icon(Icons.card_giftcard_rounded, color: Colors.white, size: 20),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _WalletStrings.get(lang, 'referralHub'),
                      style: const TextStyle(
                        color: textDark,
                        fontSize: 15,
                        fontWeight: FontWeight.w900,
                        letterSpacing: -0.3,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      _WalletStrings.get(lang, 'referralSubtitle'),
                      style: const TextStyle(
                        color: textMuted,
                        fontSize: 10.5,
                        fontWeight: FontWeight.w500,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Total Rewards Counter Badge
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: emeraldGreen.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: emeraldGreen.withValues(alpha: 0.25)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    const Icon(Icons.monetization_on_rounded, color: emeraldGreen, size: 20),
                    const SizedBox(width: 8),
                    Text(
                      _WalletStrings.get(lang, 'totalCommission'),
                      style: const TextStyle(
                        color: textDark,
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
                Text(
                  "+\$${wallet['totalRewards'].toStringAsFixed(2)}",
                  style: const TextStyle(
                    color: emeraldGreen,
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                    fontFamily: 'monospace',
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),

          // Referral Code Box
          Text(
            _WalletStrings.get(lang, 'yourReferralCode').toUpperCase(),
            style: const TextStyle(
              color: textMuted,
              fontSize: 9.5,
              fontWeight: FontWeight.w900,
              letterSpacing: 0.8,
            ),
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
                  decoration: BoxDecoration(
                    color: surfaceWhite,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: cardBorder, width: 1.5),
                  ),
                  child: Text(
                    wallet['referralCode'].toString(),
                    style: const TextStyle(
                      color: textDark,
                      fontWeight: FontWeight.w900,
                      fontSize: 14,
                      fontFamily: 'monospace',
                      letterSpacing: 1.2,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: isCodeCopied ? emeraldGreen : brandPrimary,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                ),
                icon: Icon(isCodeCopied ? Icons.check_rounded : Icons.copy_rounded, size: 16),
                label: Text(
                  _WalletStrings.get(lang, 'copyCode'),
                  style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w900),
                ),
                onPressed: () => _copyCode(lang),
              ),
            ],
          ),
          const SizedBox(height: 14),

          // Direct Invitation Link Box
          Text(
            _WalletStrings.get(lang, 'yourReferralLink').toUpperCase(),
            style: const TextStyle(
              color: textMuted,
              fontSize: 9.5,
              fontWeight: FontWeight.w900,
              letterSpacing: 0.8,
            ),
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
                  decoration: BoxDecoration(
                    color: surfaceWhite,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: cardBorder, width: 1.5),
                  ),
                  child: Text(
                    "safiacademy.org/en/register?ref=${wallet['referralCode']}",
                    style: const TextStyle(
                      color: textMuted,
                      fontSize: 11.5,
                      fontWeight: FontWeight.w600,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: isLinkCopied ? emeraldGreen : cardBorder,
                  foregroundColor: isLinkCopied ? Colors.white : textDark,
                  elevation: 0,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                ),
                icon: Icon(isLinkCopied ? Icons.check_rounded : Icons.link_rounded, size: 16),
                label: Text(
                  _WalletStrings.get(lang, 'copyLink'),
                  style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w900),
                ),
                onPressed: () => _copyLink(lang),
              ),
            ],
          ),

          if (wallet['invitedBy'].toString().isNotEmpty) ...[
            const SizedBox(height: 16),
            const Divider(color: cardBorder, height: 1),
            const SizedBox(height: 12),
            Row(
              children: [
                const Icon(Icons.person_pin_rounded, color: textMuted, size: 16),
                const SizedBox(width: 6),
                Text(
                  "${_WalletStrings.get(lang, 'invitedBy')}: ",
                  style: const TextStyle(color: textMuted, fontSize: 11, fontWeight: FontWeight.w600),
                ),
                Text(
                  wallet['invitedBy'].toString(),
                  style: const TextStyle(color: textDark, fontSize: 11, fontWeight: FontWeight.w900),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  // ============================================================================
  // 🔘 SEGMENTED TAB TOGGLE (NETWORK vs TRANSACTIONS)
  // ============================================================================
  Widget _buildSegmentedTabToggle(String lang) {
    return Container(
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: cardBorder.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () => setState(() => activeTab = "referrals"),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(vertical: 12),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: activeTab == "referrals" ? Colors.white : Colors.transparent,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: activeTab == "referrals"
                      ? [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.05),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ]
                      : [],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.group_rounded,
                      size: 16,
                      color: activeTab == "referrals" ? brandPrimary : textMuted,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      _WalletStrings.get(lang, 'networkTab'),
                      style: TextStyle(
                        color: activeTab == "referrals" ? brandPrimary : textMuted,
                        fontSize: 12,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    if (referrals.isNotEmpty) ...[
                      const SizedBox(width: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: activeTab == "referrals"
                              ? brandPrimary.withValues(alpha: 0.12)
                              : cardBorder,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          "${referrals.length}",
                          style: TextStyle(
                            color: activeTab == "referrals" ? brandPrimary : textMuted,
                            fontSize: 9.5,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(width: 6),
          Expanded(
            child: GestureDetector(
              onTap: () => setState(() => activeTab = "transactions"),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(vertical: 12),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: activeTab == "transactions" ? Colors.white : Colors.transparent,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: activeTab == "transactions"
                      ? [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.05),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ]
                      : [],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.receipt_long_rounded,
                      size: 16,
                      color: activeTab == "transactions" ? brandPrimary : textMuted,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      _WalletStrings.get(lang, 'transactionsTab'),
                      style: TextStyle(
                        color: activeTab == "transactions" ? brandPrimary : textMuted,
                        fontSize: 12,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    if (transactions.isNotEmpty) ...[
                      const SizedBox(width: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: activeTab == "transactions"
                              ? brandPrimary.withValues(alpha: 0.12)
                              : cardBorder,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          "${transactions.length}",
                          style: TextStyle(
                            color: activeTab == "transactions" ? brandPrimary : textMuted,
                            fontSize: 9.5,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================================
  // 👥 REFERRALS LIST VIEW
  // ============================================================================
  Widget _buildReferralsList(String lang) {
    if (referrals.isEmpty) {
      return _buildEmptyState(
        icon: Icons.people_outline_rounded,
        title: _WalletStrings.get(lang, 'noReferrals'),
        description: _WalletStrings.get(lang, 'noReferralsDesc'),
      );
    }

    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: referrals.length,
      separatorBuilder: (_, _) => const SizedBox(height: 10),
      itemBuilder: (context, index) {
        final ref = referrals[index];
        return Container(
          padding: const EdgeInsets.all(16),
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
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 20,
                      backgroundColor: brandPrimary.withValues(alpha: 0.12),
                      child: Text(
                        ref.referredName.isNotEmpty ? ref.referredName[0].toUpperCase() : "S",
                        style: const TextStyle(
                          color: brandPrimary,
                          fontWeight: FontWeight.w900,
                          fontSize: 15,
                        ),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            ref.referredName,
                            style: const TextStyle(
                              color: textDark,
                              fontWeight: FontWeight.w900,
                              fontSize: 13.5,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 3),
                          Text(
                            ref.createdAt.split('T')[0],
                            style: const TextStyle(
                              color: textMuted,
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    "+\$${ref.rewardAmount.toStringAsFixed(2)}",
                    style: TextStyle(
                      color: ref.isPaid ? emeraldGreen : textMuted,
                      fontWeight: FontWeight.w900,
                      fontSize: 15,
                      fontFamily: 'monospace',
                    ),
                  ),
                  const SizedBox(height: 4),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: ref.isPaid
                          ? emeraldGreen.withValues(alpha: 0.12)
                          : amberWarning.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      ref.isPaid
                          ? _WalletStrings.get(lang, 'enrolledActive')
                          : _WalletStrings.get(lang, 'pendingEnrollment'),
                      style: TextStyle(
                        color: ref.isPaid ? emeraldGreen : amberWarning,
                        fontSize: 8.5,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  // ============================================================================
  // 🧾 TRANSACTIONS LIST VIEW
  // ============================================================================
  Widget _buildTransactionsList(String lang) {
    if (transactions.isEmpty) {
      return _buildEmptyState(
        icon: Icons.receipt_long_outlined,
        title: _WalletStrings.get(lang, 'noTransactions'),
        description: _WalletStrings.get(lang, 'noTransactionsDesc'),
      );
    }

    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: transactions.length,
      separatorBuilder: (_, _) => const SizedBox(height: 10),
      itemBuilder: (context, index) {
        final tx = transactions[index];
        final typeUpper = tx.transactionType.toUpperCase();
        final bool isPositive = typeUpper == 'DEPOSIT' ||
            typeUpper == 'REFERRAL_REWARD' ||
            typeUpper == 'REWARD' ||
            typeUpper == 'CREDIT';
        final Color statusColor = _getStatusColor(tx.status);

        return Container(
          padding: const EdgeInsets.all(16),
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
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: isPositive
                            ? emeraldGreen.withValues(alpha: 0.12)
                            : roseRed.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Icon(
                        isPositive ? Icons.arrow_downward_rounded : Icons.arrow_upward_rounded,
                        color: isPositive ? emeraldGreen : roseRed,
                        size: 18,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            tx.transactionType.replaceAll('_', ' '),
                            style: const TextStyle(
                              color: textDark,
                              fontWeight: FontWeight.w900,
                              fontSize: 13,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 3),
                          Text(
                            tx.createdAt.split('T')[0],
                            style: const TextStyle(
                              color: textMuted,
                              fontSize: 10.5,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    "${isPositive ? '+' : '-'}\$${tx.amount.toStringAsFixed(2)}",
                    style: TextStyle(
                      color: isPositive ? emeraldGreen : roseRed,
                      fontWeight: FontWeight.w900,
                      fontSize: 15,
                      fontFamily: 'monospace',
                    ),
                  ),
                  const SizedBox(height: 4),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: statusColor.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      tx.status.toUpperCase(),
                      style: TextStyle(
                        color: statusColor,
                        fontSize: 8.5,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  // Empty State Widget
  Widget _buildEmptyState({
    required IconData icon,
    required String title,
    required String description,
  }) {
    return Container(
      padding: const EdgeInsets.all(36),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: cardSurface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: cardBorder, width: 1.5),
      ),
      child: Column(
        children: [
          Icon(icon, size: 44, color: textMuted.withValues(alpha: 0.4)),
          const SizedBox(height: 14),
          Text(
            title,
            style: const TextStyle(
              color: textDark,
              fontSize: 14,
              fontWeight: FontWeight.w900,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 6),
          Text(
            description,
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
}