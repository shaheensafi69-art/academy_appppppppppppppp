import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../core/services/language_service.dart';
import '../../../core/services/telegram_academy_service.dart';
import 'student_class_detail_screen.dart';
import 'student_courses_screen.dart';
import 'student_groups_screen.dart';

// ============================================================================
// 🌍 MULTILINGUAL STRINGS FOR LIVE CAMPUS & CLASSES (19 LANGUAGES)
// ============================================================================

class _LiveClassesStrings {
  static const Map<String, Map<String, String>> _dict = {
    'en': {
      'liveCampus': 'Live Campus & Virtual Classrooms',
      'liveCampusDesc': 'Real-time lectures, interactive broadcasts & recorded archives',
      'safiCommunity': 'Safi Community',
      'searchHint': 'Search by class title or instructor...',
      'allTab': 'All Classes',
      'liveTab': 'Live Now',
      'scheduledTab': 'Scheduled',
      'trialTab': 'Free Trial',
      'liveHeroBadge': 'LIVE BROADCAST IN SESSION',
      'livePulse': 'LIVE',
      'joinTeamsMeeting': 'Join Live Meeting',
      'joinTeamsMeetingSub': 'Interactive voice, video & screen share',
      'openClassHub': 'Classroom & Archive',
      'instructor': 'Instructor',
      'facultyMember': 'Lead Faculty Member',
      'schedule': 'Schedule',
      'days': 'Class Days',
      'time': 'Session Time',
      'vipEnrolled': 'VIP Enrolled',
      'trialActive': '7-Day Free Trial',
      'trialCountdown': '{days}d {hours}h left',
      'trialExpired': 'Trial Expired (Locked)',
      'lockedTitle': '7-Day Free Trial Ended',
      'lockedDesc': 'Your 7-day complimentary trial for this class has concluded. Please arrange your course tuition payment to unlock unlimited live broadcasts and video archives.',
      'payTuitionBtn': 'Contact Advisor & Settle Tuition',
      'noLiveNow': 'No Live Lectures Right Now',
      'noLiveNowDesc': 'Classes currently in session will appear here with instant join links. Check upcoming lectures below.',
      'noClasses': 'No Enrolled Classes Found',
      'noClassesDesc': 'You have not joined any classroom groups yet. Explore available courses to enroll or start a 7-day trial.',
      'exploreCourses': 'Explore Academy Courses',
      'meetingLinkCopied': 'Meeting link copied to clipboard!',
      'cannotLaunch': 'Could not open meeting link. Link copied to clipboard.',
      'signalCommunity': 'Signal Group',
      'close': 'Dismiss',
      'refresh': 'Refresh',
      'loading': 'Loading Virtual Campus...',
      'liveSessionsCount': 'Live Sessions',
      'totalEnrolled': 'Enrolled Classes',
      'activeMentors': 'Instructors',
    },
    'fa': {
      'liveCampus': 'پردیس زنده و صنف‌های مجازی',
      'liveCampusDesc': 'جلسات پخش زنده، ارتباط مستقیم با اساتید و آرشیو ویدیوها',
      'safiCommunity': 'جامعه صافی',
      'searchHint': 'جستجوی صنف یا نام استاد...',
      'allTab': 'همه صنف‌ها',
      'liveTab': 'در حال پخش',
      'scheduledTab': 'برنامه‌ریزی‌شده',
      'trialTab': 'دوره آزمایشی',
      'liveHeroBadge': 'کلاس زنده هم‌اکنون در حال برگزاری است',
      'livePulse': 'زنده',
      'joinTeamsMeeting': 'ورود به جلسه زنده',
      'joinTeamsMeetingSub': 'صدا، تصویر و اشتراک‌گذاری صفحه با استاد',
      'openClassHub': 'ورود به صنف و آرشیو',
      'instructor': 'استاد صنف',
      'facultyMember': 'عضو هیئت علمی',
      'schedule': 'برنامه',
      'days': 'روزهای صنف',
      'time': 'ساعت برگزاری',
      'vipEnrolled': 'دانشجوی رسمی (VIP)',
      'trialActive': 'آزمایشی ۷ روزه',
      'trialCountdown': '{days} روز و {hours} ساعت باقی‌مانده',
      'trialExpired': 'آزمایشی پایان‌یافته (قفل)',
      'lockedTitle': 'پایان مهلت آزمایشی ۷ روزه',
      'lockedDesc': 'دوره ۷ روزه آزمایشی شما به پایان رسیده است. جهت دسترسی نامحدود به کلاس‌های زنده و آرشیو ویدیوها، لطفاً شهریه دوره را پرداخت فرمایید.',
      'payTuitionBtn': 'تماس با پشتیبان و واریز شهریه',
      'noLiveNow': 'در حال حاضر کلاسی در حال پخش نیست',
      'noLiveNowDesc': 'به محض آغاز جلسه زنده توسط استاد، لینک ورود در این بخش فعال خواهد شد. صنف‌های آتی را در زیر مشاهده کنید.',
      'noClasses': 'هیچ صنفی برای شما ثبت نشده است',
      'noClassesDesc': 'هنوز در هیچ صنفی عضو نیستید. دوره‌های آکادمی را بررسی کرده و صنف مناسب خود را آغاز کنید.',
      'exploreCourses': 'مشاهده و ثبت‌نام دوره‌ها',
      'meetingLinkCopied': 'لینک صنف در حافظه کپی شد!',
      'cannotLaunch': 'امکان باز کردن مستقیم لینک میسر نشد. لینک کپی گردید.',
      'signalCommunity': 'گروه سیگنال',
      'close': 'بستن',
      'refresh': 'بروزرسانی',
      'loading': 'در حال بارگذاری صنف‌های مجازی...',
      'liveSessionsCount': 'صنف‌های زنده',
      'totalEnrolled': 'کل صنف‌ها',
      'activeMentors': 'اساتید مجرب',
    },
    'ps': {
      'liveCampus': 'ژوندی کيمپس او آنلاین ټولګي',
      'liveCampusDesc': 'مستقیم ژوندي درسونه، د استادانو غږیزې اړیکې او ثبت شوي آرشیفونه',
      'safiCommunity': 'د صافي ټولنه',
      'searchHint': 'د ټولګي نوم یا د استاد نوم وپلټئ...',
      'allTab': 'ټول ټولګي',
      'liveTab': 'همدا اوس ژوندی',
      'scheduledTab': 'پلان شوي',
      'trialTab': 'ازمایښتي موده',
      'liveHeroBadge': 'ژوندی تدریس همدا اوس روان دی',
      'livePulse': 'ژوندی',
      'joinTeamsMeeting': 'ژوندي ټولګي ته ننوځئ',
      'joinTeamsMeetingSub': 'غږ، ویډیو او د پردې شریکول له استاد سره',
      'openClassHub': 'ټولګی او ویډیو آرشیف',
      'instructor': 'استاد',
      'facultyMember': 'د تدریس غړی',
      'schedule': 'مهالوېش',
      'days': 'د ټولګي ورځې',
      'time': 'د ټولګي وخت',
      'vipEnrolled': 'رسمي محصل (VIP)',
      'trialActive': '۷ ورځنۍ ازمایښتي',
      'trialCountdown': '{days} ورځې او {hours} ساعته پاتې',
      'trialExpired': 'ازمایښت ختم (بند شوی)',
      'lockedTitle': 'د ۷ ورځنۍ ازمایښتي دورې پای',
      'lockedDesc': 'ستاسو ۷ ورځنۍ وړیا موده پای ته ورسېده. ژوندیو درسونو او ویډیوګانو ته د لاسرسي لپاره خپله فیس تحویل کړئ.',
      'payTuitionBtn': 'له سلاکار سره اړیکه او د فیس ادا کول',
      'noLiveNow': 'همدا اوس کوم ژوندی درس نشته',
      'noLiveNowDesc': 'کله چې استاد درس پیل کړي، نو سمدستي به دلته ښکاره شي.',
      'noClasses': 'تاسو په هیڅ ټولګي کې نه یاست ثبت شوي',
      'noClassesDesc': 'لا تر اوسه مو کوم ټولګی نه دی پیل کړی. د کورسونو لست وګورئ او ګډون وکړئ.',
      'exploreCourses': 'د کورسونو لټون او نوم‌لیکنه',
      'meetingLinkCopied': 'د صنف لېنک کاپي شو!',
      'cannotLaunch': 'لېنک خلاص نشو، لېنک کاپي کړل شو.',
      'signalCommunity': 'د سیګنال ګروپ',
      'close': 'بندول',
      'refresh': 'تازه کول',
      'loading': 'د آنلاین ټولګیو راوستل...',
      'liveSessionsCount': 'ژوندي صنفونه',
      'totalEnrolled': 'ټول ټولګي',
      'activeMentors': 'استادان',
    },
    'ru': {
      'liveCampus': 'Онлайн-кампус и живые классы',
      'liveCampusDesc': 'Прямые трансляции, интерактивные вебинары и архив записей',
      'safiCommunity': 'Сообщество Safi',
      'searchHint': 'Поиск по классу или преподавателю...',
      'allTab': 'Все классы',
      'liveTab': 'Сейчас в эфире',
      'scheduledTab': 'По расписанию',
      'trialTab': 'Пробный период',
      'liveHeroBadge': 'ПРЯМОЙ ЭФИР УЖЕ ИДЕТ',
      'livePulse': 'В ЭФИРЕ',
      'joinTeamsMeeting': 'Войти в онлайн-класс',
      'joinTeamsMeetingSub': 'Аудио, видео и демонстрация экрана с преподавателем',
      'openClassHub': 'Класс и видеоархив',
      'instructor': 'Преподаватель',
      'facultyMember': 'Преподаватель кафедры',
      'schedule': 'Расписание',
      'days': 'Дни занятий',
      'time': 'Время урока',
      'vipEnrolled': 'Студент VIP',
      'trialActive': 'Пробный период 7 дней',
      'trialCountdown': 'Осталось: {days}д {hours}ч',
      'trialExpired': 'Пробный период истек',
      'lockedTitle': '7-дневный пробный период завершен',
      'lockedDesc': 'Ваш бесплатный доступ завершился. Для продолжения обучения и доступа к архиву оплатите обучение.',
      'payTuitionBtn': 'Связаться с куратором и оплатить',
      'noLiveNow': 'Сейчас нет активных трансляций',
      'noLiveNowDesc': 'Уроки появятся здесь сразу после начала трансляции преподавателем.',
      'noClasses': 'Вы пока не записаны на курсы',
      'noClassesDesc': 'Выберите курс из каталога академии, чтобы присоединиться к занятиям.',
      'exploreCourses': 'Выбрать курс в каталоге',
      'meetingLinkCopied': 'Ссылка скопирована в буфер!',
      'cannotLaunch': 'Не удалось открыть ссылку, она скопирована.',
      'signalCommunity': 'Группа Signal',
      'close': 'Закрыть',
      'refresh': 'Обновить',
      'loading': 'Загрузка кампуса...',
      'liveSessionsCount': 'В эфире',
      'totalEnrolled': 'Всего классов',
      'activeMentors': 'Наставники',
    },
    'tr': {
      'liveCampus': 'Canlı Kampüs ve Sanal Sınıflar',
      'liveCampusDesc': 'Canlı dersler, etkileşimli yayınlar ve kayıtlı arşivler',
      'safiCommunity': 'Safi Topluluğu',
      'searchHint': 'Sınıf veya eğitmen ara...',
      'allTab': 'Tüm Sınıflar',
      'liveTab': 'Şu An Canlı',
      'scheduledTab': 'Planlanan',
      'trialTab': 'Deneme Sürümü',
      'liveHeroBadge': 'CANLI DERS ŞU ANDA YAYINDA',
      'livePulse': 'CANLI',
      'joinTeamsMeeting': 'Canlı Derse Katıl',
      'joinTeamsMeetingSub': 'Sesli, görüntülü ve ekran paylaşımlı ders',
      'openClassHub': 'Sınıf ve Kayıtlar',
      'instructor': 'Eğitmen',
      'facultyMember': 'Akademik Kadro',
      'schedule': 'Program',
      'days': 'Ders Günleri',
      'time': 'Ders Saati',
      'vipEnrolled': 'VIP Kayıtlı',
      'trialActive': '7 Günlük Deneme',
      'trialCountdown': '{days}g {hours}s kaldı',
      'trialExpired': 'Deneme Süresi Doldu',
      'lockedTitle': '7 Günlük Deneme Süresi Bitti',
      'lockedDesc': 'Bu sınıf için ücretsiz deneme süreniz sona erdi. Derslere ve arşivlere erişmek için lütfen harç ödemesini yapın.',
      'payTuitionBtn': 'Danışmanla İletişime Geç ve Öde',
      'noLiveNow': 'Şu anda canlı ders yok',
      'noLiveNowDesc': 'Eğitmen ders başlattığında burada görünecektir.',
      'noClasses': 'Kayıtlı sınıfınız bulunmuyor',
      'noClassesDesc': 'Henüz bir sınıfa katılmadınız. Kurslarımızı inceleyerek başlayabilirsiniz.',
      'exploreCourses': 'Kursları Keşfet',
      'meetingLinkCopied': 'Toplantı bağlantısı kopyalandı!',
      'cannotLaunch': 'Bağlantı açılamadı, panoya kopyalandı.',
      'signalCommunity': 'Signal Grubu',
      'close': 'Kapat',
      'refresh': 'Yenile',
      'loading': 'Sanal kampüs yükleniyor...',
      'liveSessionsCount': 'Canlı Oturumlar',
      'totalEnrolled': 'Kayıtlı Sınıflar',
      'activeMentors': 'Eğitmenler',
    },
    'de': {
      'liveCampus': 'Live-Campus & Virtuelle Klassen',
      'liveCampusDesc': 'Echtzeit-Vorlesungen, Teams-Broadcasts & Videoarchive',
      'safiCommunity': 'Safi Community',
      'searchHint': 'Nach Klasse oder Dozent suchen...',
      'allTab': 'Alle Klassen',
      'liveTab': 'Jetzt Live',
      'scheduledTab': 'Geplant',
      'trialTab': 'Testphase',
      'liveHeroBadge': 'LIVE-VORLESUNG LÄUFT JETZT',
      'livePulse': 'LIVE',
      'joinTeamsMeeting': 'Live-Klasse beitreten',
      'joinTeamsMeetingSub': 'Interaktives Audio, Video & Bildschirmfreigabe',
      'openClassHub': 'Klasse & Videoarchiv',
      'instructor': 'Dozent',
      'facultyMember': 'Lehrkörper',
      'schedule': 'Zeitplan',
      'days': 'Unterrichtstage',
      'time': 'Uhrzeit',
      'vipEnrolled': 'VIP Eingeschrieben',
      'trialActive': '7-Tage-Testversion',
      'trialCountdown': 'Noch {days}T {hours}Std',
      'trialExpired': 'Testphase abgelaufen',
      'lockedTitle': '7-Tage-Testversion beendet',
      'lockedDesc': 'Ihre kostenlose Testphase ist abgelaufen. Bitte begleichen Sie die Studiengebühr für dauerhaften Zugriff.',
      'payTuitionBtn': 'Berater kontaktieren & Gebühr zahlen',
      'noLiveNow': 'Zurzeit keine Live-Vorlesungen',
      'noLiveNowDesc': 'Klassen erscheinen hier, sobald der Dozent die Sitzung startet.',
      'noClasses': 'Keine Klassen gefunden',
      'noClassesDesc': 'Sie sind noch in keiner Klasse eingeschrieben. Entdecken Sie unser Kursangebot.',
      'exploreCourses': 'Kurse entdecken',
      'meetingLinkCopied': 'Link in die Zwischenablage kopiert!',
      'cannotLaunch': 'Link konnte nicht geöffnet werden, wurde kopiert.',
      'signalCommunity': 'Signal-Gruppe',
      'close': 'Schließen',
      'refresh': 'Aktualisieren',
      'loading': 'Virtueller Campus lädt...',
      'liveSessionsCount': 'Live-Sitzungen',
      'totalEnrolled': 'Klassen',
      'activeMentors': 'Dozenten',
    },
    'fr': {
      'liveCampus': 'Campus en Direct & Classes Virtuelles',
      'liveCampusDesc': 'Cours en temps réel, diffusions interactives et archives vidéo',
      'safiCommunity': 'Communauté Safi',
      'searchHint': 'Rechercher par classe ou instructeur...',
      'allTab': 'Toutes les classes',
      'liveTab': 'En direct',
      'scheduledTab': 'Programmés',
      'trialTab': 'Essai gratuit',
      'liveHeroBadge': 'COURS EN DIRECT EN COURS',
      'livePulse': 'EN DIRECT',
      'joinTeamsMeeting': 'Rejoindre le cours',
      'joinTeamsMeetingSub': 'Audio, vidéo et partage d’écran interactifs',
      'openClassHub': 'Classe & Archives',
      'instructor': 'Professeur',
      'facultyMember': 'Membre du corps professoral',
      'schedule': 'Emploi du temps',
      'days': 'Jours de cours',
      'time': 'Heure',
      'vipEnrolled': 'Inscrit VIP',
      'trialActive': 'Essai de 7 jours',
      'trialCountdown': '{days}j {hours}h restants',
      'trialExpired': 'Essai expiré (Verrouillé)',
      'lockedTitle': 'Période d’essai de 7 jours terminée',
      'lockedDesc': 'Votre période d’essai est terminée. Veuillez régler les frais de scolarité pour continuer.',
      'payTuitionBtn': 'Contacter le conseiller & Payer',
      'noLiveNow': 'Aucun cours en direct pour le moment',
      'noLiveNowDesc': 'Les sessions en cours s’afficheront dès que le professeur lancera la diffusion.',
      'noClasses': 'Aucune classe enregistrée',
      'noClassesDesc': 'Vous n’êtes pas encore inscrit. Explorez notre catalogue de formations.',
      'exploreCourses': 'Découvrir les cours',
      'meetingLinkCopied': 'Lien copié dans le presse-papiers !',
      'cannotLaunch': 'Impossible d’ouvrir le lien, copié dans le presse-papiers.',
      'signalCommunity': 'Groupe Signal',
      'close': 'Fermer',
      'refresh': 'Actualiser',
      'loading': 'Chargement du campus virtuel...',
      'liveSessionsCount': 'Sessions en direct',
      'totalEnrolled': 'Classes inscrites',
      'activeMentors': 'Professeurs',
    },
    'ar': {
      'liveCampus': 'الحرم الجامعي المباشر والفصول الافتراضية',
      'liveCampusDesc': 'محاضرات البث المباشر والتفاعل الفوري وأرشيف الدروس المسجلة',
      'safiCommunity': 'مجتمع صافي',
      'searchHint': 'ابحث باسم الفصل أو المحاضر...',
      'allTab': 'جميع الفصول',
      'liveTab': 'مباشر الآن',
      'scheduledTab': 'المجدولة',
      'trialTab': 'فترة تجريبية',
      'liveHeroBadge': 'المحاضرة المباشرة جارية الآن',
      'livePulse': 'مباشر',
      'joinTeamsMeeting': 'الانضمام للمحاضرة المباشرة',
      'joinTeamsMeetingSub': 'صوت وفيديو ومشاركة الشاشة مع المحاضر',
      'openClassHub': 'الفصل وأرشيف التسجيلات',
      'instructor': 'المحاضر',
      'facultyMember': 'عضو هيئة التدريس',
      'schedule': 'الجدول',
      'days': 'أيام المحاضرات',
      'time': 'وقت المحاضرة',
      'vipEnrolled': 'طالب مسجل رسمي (VIP)',
      'trialActive': 'تجربة مجانية 7 أيام',
      'trialCountdown': 'متبقي: {days} يوم و {hours} ساعة',
      'trialExpired': 'انتهت التجربة (مغلق)',
      'lockedTitle': 'انتهت فترة التجربة المجانية',
      'lockedDesc': 'انتهت فترة الـ 7 أيام التجريبية لهذا الفصل. يُرجى سداد الرسوم الدراسية لمواصلة الحضور والوصول للأرشيف.',
      'payTuitionBtn': 'تواصل مع المرشد وسداد الرسوم',
      'noLiveNow': 'لا توجد محاضرات مباشرة حالياً',
      'noLiveNowDesc': 'ستظهر المحاضرات هنا فور بدء البث المباشر من قِبل المحاضر.',
      'noClasses': 'لم يتم تسجيلك في أي فصول دراسية',
      'noClassesDesc': 'لم تنضم إلى فصول دراسية بعد. استكشف دورات الأكاديمية وابدأ التعلم.',
      'exploreCourses': 'استكشاف الدورات المتاحة',
      'meetingLinkCopied': 'تم نسخ رابط المحاضرة!',
      'cannotLaunch': 'تعذر فتح الرابط تلقائياً، تم النسخ.',
      'signalCommunity': 'مجموعة سيجنال',
      'close': 'إغلاق',
      'refresh': 'تحديث',
      'loading': 'جاري تحميل الحرم الافتراضي...',
      'liveSessionsCount': 'محاضرات مباشرة',
      'totalEnrolled': 'الفصول المسجلة',
      'activeMentors': 'الأساتذة',
    },
    'ur': {
      'liveCampus': 'لائیو کیمپس اور ورچوئل کلاس رومز',
      'liveCampusDesc': 'براہ راست لیکچرز، باہمی مکالمہ اور ریکارڈ شدہ ویڈیوز کا محفوظ ذخیرہ',
      'safiCommunity': 'صافی کمیونٹی',
      'searchHint': 'کلاس یا استاد کے نام سے تلاش کریں...',
      'allTab': 'تمام کلاسز',
      'liveTab': 'ابھی لائیو',
      'scheduledTab': 'طے شدہ',
      'trialTab': 'آزمائشی مدت',
      'liveHeroBadge': 'لائیو کلاس فی الوقت جاری ہے',
      'livePulse': 'لائیو',
      'joinTeamsMeeting': 'لائیو کلاس میں شامل ہوں',
      'joinTeamsMeetingSub': 'آواز، ویڈیو اور اسکرین شیئرنگ',
      'openClassHub': 'کلاس اور ریکارڈنگز آرکائیو',
      'instructor': 'استاد',
      'facultyMember': 'فیکلٹی ممبر',
      'schedule': 'شیڈول',
      'days': 'کلاس کے دن',
      'time': 'کلاس کا وقت',
      'vipEnrolled': 'باقاعدہ طالب علم (VIP)',
      'trialActive': '۷ روزہ مفت ٹرائل',
      'trialCountdown': '{days} دن {hours} گھنٹے باقی',
      'trialExpired': 'ٹرائل ختم (لاک شدہ)',
      'lockedTitle': '۷ روزہ ٹرائل کی مدت ختم ہوگئی',
      'lockedDesc': 'آپ کا مفت آزمائشی وقت پورا ہو چکا ہے۔ مکمل کلاس اور ویڈیوز کے لیے برائے مہربانی فیس ادا فرمائیں۔',
      'payTuitionBtn': 'ایڈوائزر سے رابطہ اور فیس کی ادائیگی',
      'noLiveNow': 'اس وقت کوئی لائیو کلاس جاری نہیں',
      'noLiveNowDesc': 'استاد کی طرف سے لائیو سیشن شروع ہوتے ہی یہاں لنک ظاہر ہو جائے گا۔',
      'noClasses': 'آپ کسی کلاس میں رجسٹرڈ نہیں ہیں',
      'noClassesDesc': 'ابھی تک آپ نے کسی کلاس میں داخلہ نہیں لیا۔ ہمارے کورسز دیکھیں اور شروع کریں۔',
      'exploreCourses': 'کورسز دریافت کریں',
      'meetingLinkCopied': 'میٹنگ کا لنک کاپی ہو گیا!',
      'cannotLaunch': 'لنک براہ راست نہیں کھل سکا، کاپی کر دیا گیا۔',
      'signalCommunity': 'سگنل گروپ',
      'close': 'بند کریں',
      'refresh': 'تازہ کریں',
      'loading': 'کیمپس لوڈ ہو رہا ہے...',
      'liveSessionsCount': 'لائیو سیشنز',
      'totalEnrolled': 'کل کلاسز',
      'activeMentors': 'اساتذہ',
    },
    'es': {
      'liveCampus': 'Campus en Vivo y Clases Virtuales',
      'liveCampusDesc': 'Clases en tiempo real, transmisiones interactivas y grabaciones',
      'safiCommunity': 'Comunidad Safi',
      'searchHint': 'Buscar por clase o profesor...',
      'allTab': 'Todas',
      'liveTab': 'En Vivo Ahora',
      'scheduledTab': 'Programadas',
      'trialTab': 'Prueba Gratis',
      'liveHeroBadge': 'CLASE EN VIVO EN EMISIÓN',
      'livePulse': 'EN VIVO',
      'joinTeamsMeeting': 'Unirse a la Clase en Vivo',
      'joinTeamsMeetingSub': 'Voz, vídeo y pantalla compartida',
      'openClassHub': 'Aula y Grabaciones',
      'instructor': 'Profesor',
      'facultyMember': 'Cuerpo Docente',
      'schedule': 'Horario',
      'days': 'Días de Clase',
      'time': 'Hora de Sesión',
      'vipEnrolled': 'Inscrito VIP',
      'trialActive': 'Prueba de 7 Días',
      'trialCountdown': '{days}d {hours}h restantes',
      'trialExpired': 'Prueba Finalizada (Bloqueado)',
      'lockedTitle': 'Periodo de prueba de 7 días finalizado',
      'lockedDesc': 'Tu acceso gratuito ha terminado. Por favor realiza el pago de la matrícula para continuar.',
      'payTuitionBtn': 'Contactar Asesor y Pagar Matrícula',
      'noLiveNow': 'No hay clases en vivo en este momento',
      'noLiveNowDesc': 'Las clases activas aparecerán aquí cuando el profesor inicie la sesión.',
      'noClasses': 'No estás inscrito en ninguna clase',
      'noClassesDesc': 'Explora nuestro catálogo de cursos para comenzar tu aprendizaje.',
      'exploreCourses': 'Explorar Cursos',
      'meetingLinkCopied': '¡Enlace copiado al portapapeles!',
      'cannotLaunch': 'No se pudo abrir el enlace, se copió al portapapeles.',
      'signalCommunity': 'Grupo de Signal',
      'close': 'Cerrar',
      'refresh': 'Actualizar',
      'loading': 'Cargando campus virtual...',
      'liveSessionsCount': 'Sesiones en Vivo',
      'totalEnrolled': 'Clases Inscritas',
      'activeMentors': 'Profesores',
    },
    'zh': {
      'liveCampus': '在线直播校园与虚拟教室',
      'liveCampusDesc': '实时课程互动直播、视频会议与高清录像回放',
      'safiCommunity': 'Safi 学习社区',
      'searchHint': '按班级名称或导师搜索...',
      'allTab': '全部课程班级',
      'liveTab': '正在直播',
      'scheduledTab': '已排期',
      'trialTab': '免费试听',
      'liveHeroBadge': '直播授课正在进行中',
      'livePulse': '直播中',
      'joinTeamsMeeting': '立即进入直播会议室',
      'joinTeamsMeetingSub': '实时互动语音、视频与桌面共享',
      'openClassHub': '班级中心与录像归档',
      'instructor': '主讲导师',
      'facultyMember': '资深教员',
      'schedule': '课程大纲',
      'days': '上课日',
      'time': '上课时间',
      'vipEnrolled': 'VIP正式学员',
      'trialActive': '7天免费试读',
      'trialCountdown': '剩余 {days}天 {hours}小时',
      'trialExpired': '试读已过期（已锁定）',
      'lockedTitle': '7天免费试听期已结束',
      'lockedDesc': '您的7天免费试学权限已到期。请完成学费缴纳以继续尊享全部直播与高清录播归档。',
      'payTuitionBtn': '联系顾问并缴纳学费',
      'noLiveNow': '当前暂无正在直播的课程',
      'noLiveNowDesc': '导师开启直播后将立即在此处显示快捷入会链接。',
      'noClasses': '暂未加入任何课程班级',
      'noClassesDesc': '您还没有加入班级。欢迎查阅学院精品课程并开启学习之旅。',
      'exploreCourses': '浏览学院课程',
      'meetingLinkCopied': '会议链接已复制到剪贴板！',
      'cannotLaunch': '无法直接启动，链接已复制。',
      'signalCommunity': 'Signal 班级群',
      'close': '关闭',
      'refresh': '刷新',
      'loading': '正在加载虚拟校园...',
      'liveSessionsCount': '正在直播',
      'totalEnrolled': '已选班级',
      'activeMentors': '特聘导师',
    },
    'hi': {
      'liveCampus': 'लाइव कैंपस और वर्चुअल क्लासरूम',
      'liveCampusDesc': 'रीयल-टाइम कक्षाएं, इंटरैक्टिव प्रसारण और रिकॉर्डेड वीडियो आर्काइव',
      'safiCommunity': 'सफी कम्युनिटी',
      'searchHint': 'कक्षा या शिक्षक के नाम से खोजें...',
      'allTab': 'सभी कक्षाएं',
      'liveTab': 'अभी लाइव',
      'scheduledTab': 'निर्धारित',
      'trialTab': 'ट्रायल अवधि',
      'liveHeroBadge': 'लाइव कक्षा अभी चल रही है',
      'livePulse': 'लाइव',
      'joinTeamsMeeting': 'लाइव क्लास से जुड़ें',
      'joinTeamsMeetingSub': 'आवाज, वीडियो और स्क्रीन शेयरिंग',
      'openClassHub': 'कक्षा और रिकॉर्डिंग्स',
      'instructor': 'प्रशिक्षक',
      'facultyMember': 'संकाय सदस्य',
      'schedule': 'अनुसूची',
      'days': 'कक्षा के दिन',
      'time': 'कक्षा का समय',
      'vipEnrolled': 'VIP नामांकित',
      'trialActive': '7-दिवसीय नि:शुल्क ट्रायल',
      'trialCountdown': '{days} दिन {hours} घंटे शेष',
      'trialExpired': 'ट्रायल समाप्त (लॉक)',
      'lockedTitle': '7-दिवसीय नि:शुल्क ट्रायल समाप्त',
      'lockedDesc': 'आपकी नि:शुल्क परीक्षण अवधि समाप्त हो गई है। लाइव कक्षाओं और वीडियो के लिए कृपया फीस का भुगतान करें।',
      'payTuitionBtn': 'सलाहकार से संपर्क करें और फीस भरें',
      'noLiveNow': 'अभी कोई लाइव क्लास नहीं है',
      'noLiveNowDesc': 'जैसे ही शिक्षक कक्षा शुरू करेंगे, वह यहां दिखाई देगी।',
      'noClasses': 'आप किसी भी कक्षा में नामांकित नहीं हैं',
      'noClassesDesc': 'अकादमी के कोर्स देखें और सीखना शुरू करें।',
      'exploreCourses': 'पाठ्यक्रम खोजें',
      'meetingLinkCopied': 'मीटिंग लिंक कॉपी हो गया!',
      'cannotLaunch': 'लिंक नहीं खुला, कॉपी कर लिया गया है।',
      'signalCommunity': 'सिग्नल ग्रुप',
      'close': 'बंद करें',
      'refresh': 'रिफ्रेश',
      'loading': 'वर्चुअल कैंपस लोड हो रहा है...',
      'liveSessionsCount': 'लाइव सत्र',
      'totalEnrolled': 'कुल कक्षाएं',
      'activeMentors': 'शिक्षक',
    },
    'it': {
      'liveCampus': 'Campus dal Vivo & Classi Virtuali',
      'liveCampusDesc': 'Lezioni in tempo reale, streaming interattivo e archivio registrazioni',
      'safiCommunity': 'Community Safi',
      'searchHint': 'Cerca per classe o docente...',
      'allTab': 'Tutte le classi',
      'liveTab': 'In diretta ora',
      'scheduledTab': 'Programmate',
      'trialTab': 'Prova gratuita',
      'liveHeroBadge': 'LEZIONE DAL VIVO IN CORSO',
      'livePulse': 'DIRETTA',
      'joinTeamsMeeting': 'Partecipa alla lezione',
      'joinTeamsMeetingSub': 'Audio, video e condivisione schermo',
      'openClassHub': 'Classe e Registrazioni',
      'instructor': 'Docente',
      'facultyMember': 'Membro della Facoltà',
      'schedule': 'Programma',
      'days': 'Giorni',
      'time': 'Orario',
      'vipEnrolled': 'Iscritto VIP',
      'trialActive': 'Prova di 7 giorni',
      'trialCountdown': '{days}g {hours}h rimanenti',
      'trialExpired': 'Prova scaduta (Bloccato)',
      'lockedTitle': 'Periodo di prova di 7 giorni concluso',
      'lockedDesc': 'La tua prova gratuita è terminata. Salda la retta per continuare ad accedere a lezioni e registrazioni.',
      'payTuitionBtn': 'Contatta il consulente e paga',
      'noLiveNow': 'Nessuna lezione in diretta al momento',
      'noLiveNowDesc': 'Le lezioni appariranno qui non appena il docente avvierà la sessione.',
      'noClasses': 'Nessuna classe registrata',
      'noClassesDesc': 'Non sei ancora iscritto. Esplora il catalogo corsi per iniziare.',
      'exploreCourses': 'Esplora i Corsi',
      'meetingLinkCopied': 'Link della riunione copiato!',
      'cannotLaunch': 'Impossibile aprire il link, è stato copiato.',
      'signalCommunity': 'Gruppo Signal',
      'close': 'Chiudi',
      'refresh': 'Aggiorna',
      'loading': 'Caricamento campus virtuale...',
      'liveSessionsCount': 'Sessioni Live',
      'totalEnrolled': 'Classi Totali',
      'activeMentors': 'Docenti',
    },
    'pt': {
      'liveCampus': 'Campus Ao Vivo & Salas Virtuais',
      'liveCampusDesc': 'Aulas em tempo real, transmissões interativas e arquivo de gravações',
      'safiCommunity': 'Comunidade Safi',
      'searchHint': 'Buscar por turma ou professor...',
      'allTab': 'Todas as Turmas',
      'liveTab': 'Ao Vivo Agora',
      'scheduledTab': 'Agendadas',
      'trialTab': 'Período Grátis',
      'liveHeroBadge': 'AULA AO VIVO EM ANDAMENTO',
      'livePulse': 'AO VIVO',
      'joinTeamsMeeting': 'Entrar na Aula Ao Vivo',
      'joinTeamsMeetingSub': 'Áudio, vídeo e compartilhamento de tela',
      'openClassHub': 'Sala de Aula & Arquivo',
      'instructor': 'Professor',
      'facultyMember': 'Corpo Docente',
      'schedule': 'Cronograma',
      'days': 'Dias de Aula',
      'time': 'Horário',
      'vipEnrolled': 'Matriculado VIP',
      'trialActive': '7 Dias de Teste',
      'trialCountdown': '{days}d {hours}h restantes',
      'trialExpired': 'Teste Expirado (Bloqueado)',
      'lockedTitle': 'Período de teste de 7 dias encerrado',
      'lockedDesc': 'Seu período de teste terminou. Efetue o pagamento da matrícula para continuar acessando as aulas.',
      'payTuitionBtn': 'Falar com Consultor & Pagar',
      'noLiveNow': 'Nenhuma aula ao vivo no momento',
      'noLiveNowDesc': 'As aulas aparecerão aqui assim que o professor iniciar a transmissão.',
      'noClasses': 'Nenhuma turma encontrada',
      'noClassesDesc': 'Você ainda não está matriculado. Conheça nossos cursos e comece a estudar.',
      'exploreCourses': 'Explorar Cursos',
      'meetingLinkCopied': 'Link da reunião copiado!',
      'cannotLaunch': 'Não foi possível abrir o link, ele foi copiado.',
      'signalCommunity': 'Grupo Signal',
      'close': 'Fechar',
      'refresh': 'Atualizar',
      'loading': 'Carregando campus virtual...',
      'liveSessionsCount': 'Sessões Ao Vivo',
      'totalEnrolled': 'Total de Turmas',
      'activeMentors': 'Professores',
    },
    'ja': {
      'liveCampus': 'ライブキャンパス＆バーチャル教室',
      'liveCampusDesc': 'リアルタイム講義、対話型ライブ配信、高画質アーカイブ録画',
      'safiCommunity': 'Safi コミュニティ',
      'searchHint': 'クラス名や講師で検索...',
      'allTab': '全クラス',
      'liveTab': '配信中',
      'scheduledTab': '予定講義',
      'trialTab': '無料体験',
      'liveHeroBadge': 'ライブ講義が現在進行中です',
      'livePulse': '生放送中',
      'joinTeamsMeeting': 'ライブ授業に参加する',
      'joinTeamsMeetingSub': '音声・ビデオ・画面共有による対話型講義',
      'openClassHub': '教室＆録画アーカイブ',
      'instructor': '担当講師',
      'facultyMember': '専任教員',
      'schedule': '講義予定',
      'days': '開講曜日',
      'time': '開講時間',
      'vipEnrolled': 'VIP正式受講生',
      'trialActive': '7日間無料トライアル',
      'trialCountdown': '残り {days}日 {hours}時間',
      'trialExpired': '体験終了（ロック）',
      'lockedTitle': '7日間の無料体験期間が終了しました',
      'lockedDesc': '無料体験期間が満了しました。継続して受講するには受講料をお支払いください。',
      'payTuitionBtn': 'アドバイザーに相談して学費を納入',
      'noLiveNow': '現在配信中の講義はありません',
      'noLiveNowDesc': '講師がライブを開始するとここに即時参加リンクが表示されます。',
      'noClasses': '登録されているクラスがありません',
      'noClassesDesc': '受講中のクラスがありません。アカデミーの講座をご覧ください。',
      'exploreCourses': '講座一覧を見る',
      'meetingLinkCopied': '会議リンクをコピーしました！',
      'cannotLaunch': 'リンクを開けませんでした。クリップボードにコピーしました。',
      'signalCommunity': 'Signalグループ',
      'close': '閉じる',
      'refresh': '更新',
      'loading': 'バーチャルキャンパスを読み込み中...',
      'liveSessionsCount': '配信中',
      'totalEnrolled': '受講クラス',
      'activeMentors': '講師陣',
    },
    'ko': {
      'liveCampus': '라이브 캠퍼스 & 가상 강의실',
      'liveCampusDesc': '실시간 라이브 강의, 인터랙티브 화상 수업 및 녹화 아카이브',
      'safiCommunity': 'Safi 커뮤니티',
      'searchHint': '수업명 또는 강사 이름으로 검색...',
      'allTab': '전체 수업',
      'liveTab': '실시간 방송 중',
      'scheduledTab': '예정된 강의',
      'trialTab': '무료 체험',
      'liveHeroBadge': '라이브 수업이 현재 진행 중입니다',
      'livePulse': 'LIVE',
      'joinTeamsMeeting': '실시간 수업 참여하기',
      'joinTeamsMeetingSub': '화상, 음성 및 화면 공유 인터랙티브 수업',
      'openClassHub': '강의실 및 녹화본 아카이브',
      'instructor': '담당 강사',
      'facultyMember': '전문 교수진',
      'schedule': '강의 일정',
      'days': '수업 요일',
      'time': '수업 시간',
      'vipEnrolled': 'VIP 정규 수강생',
      'trialActive': '7일 무료 체험',
      'trialCountdown': '{days}일 {hours}시간 남음',
      'trialExpired': '체험 종료 (잠김)',
      'lockedTitle': '7일 무료 체험 기간이 만료되었습니다',
      'lockedDesc': '무료 체험이 종료되었습니다. 계속해서 강의 및 녹화본을 시청하시려면 수업료를 결제해 주세요.',
      'payTuitionBtn': '상담원 문의 및 수업료 납부',
      'noLiveNow': '현재 방송 중인 강의가 없습니다',
      'noLiveNowDesc': '강사가 실시간 세션을 시작하면 즉시 여기에 표시됩니다.',
      'noClasses': '등록된 수업이 없습니다',
      'noClassesDesc': '아직 수강 중인 수업이 없습니다. 아카데미 강좌를 탐색해 보세요.',
      'exploreCourses': '강좌 둘러보기',
      'meetingLinkCopied': '회의 링크가 복사되었습니다!',
      'cannotLaunch': '링크를 열 수 없어 복사되었습니다.',
      'signalCommunity': '시그널 그룹',
      'close': '닫기',
      'refresh': '새로고침',
      'loading': '캠퍼스 로딩 중...',
      'liveSessionsCount': '라이브 세션',
      'totalEnrolled': '등록된 수업',
      'activeMentors': '강사진',
    },
    'nl': {
      'liveCampus': 'Live Campus & Virtuele Klassen',
      'liveCampusDesc': 'Realtime lezingen, interactieve uitzendingen en opname-archieven',
      'safiCommunity': 'Safi Community',
      'searchHint': 'Zoek op klas of docent...',
      'allTab': 'Alle Klassen',
      'liveTab': 'Nu Live',
      'scheduledTab': 'Gepland',
      'trialTab': 'Proefperiode',
      'liveHeroBadge': 'LIVE LES IS NU BEZIG',
      'livePulse': 'LIVE',
      'joinTeamsMeeting': 'Deelnemen aan Live Les',
      'joinTeamsMeetingSub': 'Interactieve audio, video en scherm delen',
      'openClassHub': 'Klas & Opnames',
      'instructor': 'Docent',
      'facultyMember': 'Faculteitslid',
      'schedule': 'Lesrooster',
      'days': 'Lesdagen',
      'time': 'Tijdstip',
      'vipEnrolled': 'VIP Ingeschreven',
      'trialActive': '7 Dagen Proefperiode',
      'trialCountdown': 'Nog {days}d {hours}u',
      'trialExpired': 'Proefperiode verlopen (Vergrendeld)',
      'lockedTitle': '7-daagse proefperiode afgelopen',
      'lockedDesc': 'Uw gratis proefperiode is beëindigd. Voldoe het lesgeld om toegang te behouden.',
      'payTuitionBtn': 'Contact met Adviseur & Betalen',
      'noLiveNow': 'Momenteel geen live lessen',
      'noLiveNowDesc': 'Lessen verschijnen hier zodra de docent de uitzending start.',
      'noClasses': 'Geen ingeschreven klassen gevonden',
      'noClassesDesc': 'U bent nog niet ingeschreven. Bekijk ons cursusaanbod.',
      'exploreCourses': 'Cursussen bekijken',
      'meetingLinkCopied': 'Vergaderlink gekopieerd!',
      'cannotLaunch': 'Kon link niet openen, gekopieerd naar klembord.',
      'signalCommunity': 'Signal Groep',
      'close': 'Sluiten',
      'refresh': 'Vernieuwen',
      'loading': 'Virtuele campus laden...',
      'liveSessionsCount': 'Live Sessies',
      'totalEnrolled': 'Ingeschreven Klassen',
      'activeMentors': 'Docenten',
    },
    'uz': {
      'liveCampus': 'Jonli Kampus va Virtual Sinflar',
      'liveCampusDesc': 'Jonli darslar, interaktiv translyatsiyalar va darslar arxivi',
      'safiCommunity': 'Safi Jamiyati',
      'searchHint': 'Sinf yoki o‘qituvchi bo‘yicha qidiruv...',
      'allTab': 'Barcha sinflar',
      'liveTab': 'Hozir efirda',
      'scheduledTab': 'Rejalashtirilgan',
      'trialTab': 'Sinov muddati',
      'liveHeroBadge': 'JONLI DARS HOZIR DAVOM ETMОQDA',
      'livePulse': 'JONLI',
      'joinTeamsMeeting': 'Jonli darsga kirish',
      'joinTeamsMeetingSub': 'Ovoz, video va ekran ulashish',
      'openClassHub': 'Sinf va Yozuvlar',
      'instructor': 'O‘qituvchi',
      'facultyMember': 'Katta o‘qituvchi',
      'schedule': 'Dars jadvali',
      'days': 'Dars kunlari',
      'time': 'Dars vaqti',
      'vipEnrolled': 'VIP Talaba',
      'trialActive': '7 kunlik sinov',
      'trialCountdown': '{days} kun {hours} soat qoldi',
      'trialExpired': 'Sinov muddati tugadi',
      'lockedTitle': '7 kunlik bepul sinov muddati tugadi',
      'lockedDesc': 'Bepul sinov muddatingiz tugadi. Darslarga kirish uchun to‘lovni amalga oshiring.',
      'payTuitionBtn': 'Maslahatchi bilan bog‘lanish va to‘lov',
      'noLiveNow': 'Hozircha jonli darslar yo‘q',
      'noLiveNowDesc': 'O‘qituvchi darsni boshlaganda bu yerda havola paydo bo‘ladi.',
      'noClasses': 'Siz hali birorta sinfga a’zo emassiz',
      'noClassesDesc': 'Kurslarimiz bilan tanishib, o‘rganishni boshlang.',
      'exploreCourses': 'Kurslarni ko‘rish',
      'meetingLinkCopied': 'Havola nusxalandi!',
      'cannotLaunch': 'Havolani ochib bo‘lmadi, nusxalandi.',
      'signalCommunity': 'Signal Guruhi',
      'close': 'Yopish',
      'refresh': 'Yangilash',
      'loading': 'Kampus yuklanmoqda...',
      'liveSessionsCount': 'Jonli Darslar',
      'totalEnrolled': 'A’zo Sinflar',
      'activeMentors': 'O‘qituvchilar',
    },
    'id': {
      'liveCampus': 'Kampus Siaran Langsung & Kelas Virtual',
      'liveCampusDesc': 'Kuliah interaktif tatap muka langsung dan arsip rekaman video',
      'safiCommunity': 'Komunitas Safi',
      'searchHint': 'Cari berdasarkan kelas atau instruktur...',
      'allTab': 'Semua Kelas',
      'liveTab': 'Sedang Siaran',
      'scheduledTab': 'Terjadwal',
      'trialTab': 'Uji Coba',
      'liveHeroBadge': 'KULIAH LANGSUNG SEDANG BERLANGSUNG',
      'livePulse': 'LANGSUNG',
      'joinTeamsMeeting': 'Masuk Ruang Kelas Langsung',
      'joinTeamsMeetingSub': 'Audio, video, dan berbagi layar interaktif',
      'openClassHub': 'Ruang Kelas & Arsip',
      'instructor': 'Instruktur',
      'facultyMember': 'Dosen Pengampu',
      'schedule': 'Jadwal',
      'days': 'Hari Kelas',
      'time': 'Waktu Kuliah',
      'vipEnrolled': 'Siswa Terdaftar VIP',
      'trialActive': 'Uji Coba 7 Hari',
      'trialCountdown': 'Sisa {days}h {hours}j',
      'trialExpired': 'Masa Uji Coba Habis',
      'lockedTitle': 'Masa Uji Coba 7 Hari Selesai',
      'lockedDesc': 'Akses uji coba gratis Anda telah berakhir. Silakan lakukan pembayaran uang kuliah untuk melanjutkan.',
      'payTuitionBtn': 'Hubungi Pembimbing & Bayar',
      'noLiveNow': 'Tidak ada siaran langsung saat ini',
      'noLiveNowDesc': 'Kelas akan muncul di sini segera setelah instruktur memulai siaran langsung.',
      'noClasses': 'Anda belum terdaftar di kelas mana pun',
      'noClassesDesc': 'Jelajahi kursus yang tersedia untuk mulai bergabung.',
      'exploreCourses': 'Jelajahi Kursus',
      'meetingLinkCopied': 'Tautan rapat disalin ke papan klip!',
      'cannotLaunch': 'Tidak dapat membuka tautan, disalin ke papan klip.',
      'signalCommunity': 'Grup Signal',
      'close': 'Tutup',
      'refresh': 'Segarkan',
      'loading': 'Memuat kampus virtual...',
      'liveSessionsCount': 'Sesi Langsung',
      'totalEnrolled': 'Kelas Terdaftar',
      'activeMentors': 'Instruktur',
    },
  };

  static String get(String langCode, String key) {
    final lang = _dict.containsKey(langCode) ? langCode : 'en';
    return _dict[lang]?[key] ?? _dict['en']?[key] ?? key;
  }
}

// ============================================================================
// 📦 CLASS GROUP MODEL WITH TRIAL & INSTRUCTOR LOGIC
// ============================================================================

class ClassGroup {
  final String id;
  final String? courseId;
  final String className;
  final String scheduleInfo;
  final bool isActive;
  final String startDate;
  final String? endDate;
  final String? classTime;
  final String? classDays;
  final String? meetingLink;
  final String? signalGroupLink;
  final bool isPaid;
  final bool isTrial;
  final DateTime? trialEndsAt;
  final Map<String, dynamic>? teacher;
  final Map<String, dynamic> rawData;

  ClassGroup({
    required this.id,
    this.courseId,
    required this.className,
    required this.scheduleInfo,
    required this.isActive,
    required this.startDate,
    this.endDate,
    this.classTime,
    this.classDays,
    this.meetingLink,
    this.signalGroupLink,
    required this.isPaid,
    required this.isTrial,
    this.trialEndsAt,
    required this.teacher,
    required this.rawData,
  });

  factory ClassGroup.fromJson(Map<String, dynamic> json, String userId) {
    final studentRelationObj = json['class_students'];
    final studentRelation = studentRelationObj is List
        ? studentRelationObj.firstWhere(
            (cs) => cs != null && cs['student_id'] == userId,
            orElse: () => null,
          )
        : studentRelationObj;

    final teacherObj = json['teacher'];
    final teacherData = teacherObj is List
        ? (teacherObj.isNotEmpty ? teacherObj[0] : null)
        : teacherObj;

    final bool paid = studentRelation?['is_paid'] ?? false;
    final bool isTrialFlag = studentRelation?['is_trial'] ?? false;
    final String? trialEndsAtStr = studentRelation?['trial_ends_at'];
    final DateTime? parsedTrialEndsAt =
        trialEndsAtStr != null ? DateTime.tryParse(trialEndsAtStr) : null;

    return ClassGroup(
      id: json['id'] ?? '',
      courseId: json['course_id'],
      className: json['class_name'] ?? 'Classroom',
      scheduleInfo: json['schedule_info'] ?? '',
      isActive: json['is_active'] ?? false,
      startDate: json['start_date'] ?? '',
      endDate: json['end_date'],
      classTime: json['class_time'],
      classDays: json['class_days'],
      meetingLink: json['meeting_link'],
      signalGroupLink: json['signal_group_link'],
      isPaid: paid,
      isTrial: isTrialFlag,
      trialEndsAt: parsedTrialEndsAt,
      teacher: teacherData is Map<String, dynamic> ? teacherData : null,
      rawData: json,
    );
  }

  bool get hasAccess {
    if (isPaid) return true;
    if (isTrial && trialEndsAt != null && trialEndsAt!.isAfter(DateTime.now())) {
      return true;
    }
    return false;
  }

  bool get isTrialExpired {
    if (isPaid) return false;
    if (isTrial) {
      if (trialEndsAt == null) return true;
      return DateTime.now().isAfter(trialEndsAt!);
    }
    return false;
  }

  int get trialDaysLeft {
    if (trialEndsAt == null) return 0;
    final diff = trialEndsAt!.difference(DateTime.now());
    return diff.inDays.clamp(0, 99);
  }

  int get trialHoursLeft {
    if (trialEndsAt == null) return 0;
    final diff = trialEndsAt!.difference(DateTime.now());
    return (diff.inHours % 24).clamp(0, 23);
  }

  String get instructorName {
    if (teacher == null) return '';
    final first = teacher!['first_name']?.toString() ?? '';
    final last = teacher!['last_name']?.toString() ?? '';
    final full = '$first $last'.trim();
    return full.isNotEmpty ? full : '';
  }

  String? get instructorAvatar => teacher?['avatar_url']?.toString();
}

// ============================================================================
// 🌟 STUDENT LIVE CLASSES SCREEN WIDGET
// ============================================================================

class StudentLiveClassesScreen extends StatefulWidget {
  const StudentLiveClassesScreen({super.key});

  @override
  State<StudentLiveClassesScreen> createState() =>
      _StudentLiveClassesScreenState();
}

class _StudentLiveClassesScreenState extends State<StudentLiveClassesScreen>
    with SingleTickerProviderStateMixin {
  final supabase = Supabase.instance.client;
  bool _isLoading = true;
  List<ClassGroup> _classes = [];
  String _searchQuery = '';
  String _selectedTab = 'all'; // 'all', 'live', 'scheduled', 'trial'
  late final TextEditingController _searchController;
  late final AnimationController _pulseController;

  // Ultra-luxurious Color Tokens (Coursee Figma & Modern Glass)
  static const Color brandPrimary = Color(0xFF6C5CE7);
  static const Color brandPrimaryLight = Color(0xFF9066FF);
  static const Color cardSurface = Color(0xFFFFFFFF);
  static const Color surfaceWhite = Color(0xFFF8F9FE);
  static const Color textDark = Color(0xFF0F172A);
  static const Color textMuted = Color(0xFF64748B);
  static const Color cardBorder = Color(0xFFE2E8F0);
  static const Color emeraldActive = Color(0xFF10B981);
  static const Color amberWarning = Color(0xFFF59E0B);
  static const Color crimsonLive = Color(0xFFEF4444);

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..repeat(reverse: true);

    _fetchClasses();
  }

  @override
  void dispose() {
    _searchController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  Future<void> _fetchClasses() async {
    setState(() => _isLoading = true);
    try {
      final user = supabase.auth.currentUser;
      if (user == null) {
        if (mounted) setState(() => _isLoading = false);
        return;
      }
      final userId = user.id;

      // بررسی بی‌صدا و ثبت هشدارهای تلگرام برای آزمایشی‌های منقضی‌شده
      try {
        await TelegramAcademyService.instance.checkAndExpireTrialsAndNotify();
      } catch (err) {
        debugPrint('Silent trial expiration check error: $err');
      }

      final response = await supabase
          .from('class_groups')
          .select('''
            id,
            course_id,
            class_name,
            schedule_info,
            is_active,
            start_date,
            end_date,
            class_time,
            class_days,
            meeting_link,
            signal_group_link,
            teacher:profiles!teacher_id(first_name, last_name, avatar_url),
            class_students!inner(student_id, is_paid, is_trial, trial_ends_at)
          ''')
          .eq('class_students.student_id', userId)
          .order('is_active', ascending: false)
          .order('start_date', ascending: false);

      if (mounted) {
        setState(() {
          _classes = (response as List)
              .map((cls) => ClassGroup.fromJson(cls, userId))
              .toList();
        });
      }
    } catch (e) {
      debugPrint('Error loading enrolled classes: $e');
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _launchMeetingLink(String? urlString) async {
    if (urlString == null || urlString.trim().isEmpty) return;
    try {
      final uri = Uri.parse(urlString.trim());
      final ok = await launchUrl(uri, mode: LaunchMode.externalApplication);
      if (!ok) {
        await Clipboard.setData(ClipboardData(text: urlString.trim()));
        if (mounted) {
          final lang = LanguageService.instance.currentLanguageCode;
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(_LiveClassesStrings.get(lang, 'cannotLaunch')),
              backgroundColor: brandPrimary,
              behavior: SnackBarBehavior.floating,
            ),
          );
        }
      }
    } catch (e) {
      await Clipboard.setData(ClipboardData(text: urlString.trim()));
      if (mounted) {
        final lang = LanguageService.instance.currentLanguageCode;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(_LiveClassesStrings.get(lang, 'meetingLinkCopied')),
            backgroundColor: brandPrimary,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    }
  }

  void _showTrialExpiredBottomSheet(
      BuildContext context, ClassGroup group, String lang, bool isRtl) {
    HapticFeedback.mediumImpact();
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (ctx) {
        return Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
          ),
          padding: const EdgeInsets.fromLTRB(24, 16, 24, 32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 48,
                height: 5,
                decoration: BoxDecoration(
                  color: cardBorder,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              const SizedBox(height: 24),
              Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  color: crimsonLive.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                  border: Border.all(
                      color: crimsonLive.withValues(alpha: 0.3), width: 2),
                ),
                child: const Icon(Icons.lock_clock_rounded,
                    color: crimsonLive, size: 36),
              ),
              const SizedBox(height: 18),
              Text(
                _LiveClassesStrings.get(lang, 'lockedTitle'),
                style: const TextStyle(
                  color: textDark,
                  fontSize: 18,
                  fontWeight: FontWeight.w900,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 10),
              Text(
                _LiveClassesStrings.get(lang, 'lockedDesc'),
                style: const TextStyle(
                  color: textMuted,
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  height: 1.5,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 26),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: brandPrimary,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    elevation: 0,
                  ),
                  onPressed: () async {
                    Navigator.pop(ctx);
                    final advisorUri =
                        Uri.parse('https://t.me/Shaheen_Safi_001');
                    if (await canLaunchUrl(advisorUri)) {
                      await launchUrl(advisorUri,
                          mode: LaunchMode.externalApplication);
                    }
                  },
                  icon: const Icon(Icons.support_agent_rounded, size: 20),
                  label: Text(
                    _LiveClassesStrings.get(lang, 'payTuitionBtn'),
                    style: const TextStyle(
                        fontSize: 13, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: TextButton(
                  onPressed: () => Navigator.pop(ctx),
                  child: Text(
                    _LiveClassesStrings.get(lang, 'close'),
                    style: const TextStyle(
                        color: textMuted,
                        fontSize: 13,
                        fontWeight: FontWeight.w600),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _onClassTapped(ClassGroup room, String lang, bool isRtl) {
    if (room.isTrialExpired) {
      _showTrialExpiredBottomSheet(context, room, lang, isRtl);
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => StudentClassDetailScreen(
          classData: room.rawData,
          isPaid: room.hasAccess,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<Locale>(
      valueListenable: LanguageService.instance.localeNotifier,
      builder: (context, currentLocale, _) {
        final lang = currentLocale.languageCode;
        final isRtl = LanguageService.isRtl(lang);

        // Filter classes by search query
        final query = _searchQuery.trim().toLowerCase();
        final searched = _classes.where((c) {
          if (query.isEmpty) return true;
          final nameMatch = c.className.toLowerCase().contains(query);
          final teacherMatch = c.instructorName.toLowerCase().contains(query);
          return nameMatch || teacherMatch;
        }).toList();

        // Categorize
        final liveClasses = searched.where((c) => c.isActive).toList();
        final scheduledClasses = searched.where((c) => !c.isActive).toList();
        final trialClasses =
            searched.where((c) => c.isTrial && !c.isPaid).toList();

        List<ClassGroup> displayList;
        if (_selectedTab == 'live') {
          displayList = liveClasses;
        } else if (_selectedTab == 'scheduled') {
          displayList = scheduledClasses;
        } else if (_selectedTab == 'trial') {
          displayList = trialClasses;
        } else {
          displayList = searched;
        }

        // Active live broadcast hero (first live room with meeting link)
        final heroLiveClass = liveClasses.isNotEmpty ? liveClasses.first : null;
        final screenWidth = MediaQuery.of(context).size.width;
        final isTablet = screenWidth >= 750;

        return Directionality(
          textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
          child: Scaffold(
            backgroundColor: surfaceWhite,
            body: SafeArea(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1200),
                  child: RefreshIndicator(
                    onRefresh: _fetchClasses,
                    color: brandPrimary,
                    backgroundColor: cardSurface,
                    child: _isLoading
                        ? Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const CircularProgressIndicator(
                                  color: brandPrimary,
                                  strokeWidth: 2.5,
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  _LiveClassesStrings.get(lang, 'loading'),
                                  style: const TextStyle(
                                    color: textMuted,
                                    fontSize: 11,
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: 1.2,
                                  ),
                                ),
                              ],
                            ),
                          )
                        : CustomScrollView(
                            physics: const AlwaysScrollableScrollPhysics(
                              parent: BouncingScrollPhysics(),
                            ),
                            slivers: [
                              // ==========================================
                              // 👑 LUXURIOUS APP BAR / HERO HEADER
                              // ==========================================
                              SliverToBoxAdapter(
                                child: Padding(
                                  padding: const EdgeInsets.fromLTRB(16, 14, 16, 0),
                                  child: _buildHeaderBanner(lang, isRtl),
                                ),
                              ),

                              // ==========================================
                              // 🔴 BROADCAST HERO (IF ACTIVE LIVE SESSION)
                              // ==========================================
                              if (heroLiveClass != null)
                                SliverToBoxAdapter(
                                  child: Padding(
                                    padding:
                                        const EdgeInsets.fromLTRB(16, 16, 16, 0),
                                    child: _buildActiveLiveHero(
                                        heroLiveClass, lang, isRtl),
                                  ),
                                ),

                              // ==========================================
                              // 🔍 SEARCH BAR & FILTER TABS
                              // ==========================================
                              SliverToBoxAdapter(
                                child: Padding(
                                  padding:
                                      const EdgeInsets.fromLTRB(16, 16, 16, 12),
                                  child: Column(
                                    children: [
                                      _buildSearchBar(lang, isRtl),
                                      const SizedBox(height: 12),
                                      _buildFilterTabs(
                                        lang: lang,
                                        allCount: searched.length,
                                        liveCount: liveClasses.length,
                                        scheduledCount: scheduledClasses.length,
                                        trialCount: trialClasses.length,
                                      ),
                                    ],
                                  ),
                                ),
                              ),

                              // ==========================================
                              // 📋 CLASS CARDS LIST OR EMPTY STATE
                              // ==========================================
                              if (displayList.isEmpty)
                                SliverFillRemaining(
                                  hasScrollBody: false,
                                  child: Padding(
                                    padding: const EdgeInsets.all(24.0),
                                    child: _buildEmptyState(lang, isRtl),
                                  ),
                                )
                              else
                                SliverPadding(
                                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 32),
                                  sliver: isTablet
                                      ? SliverGrid(
                                          gridDelegate:
                                              SliverGridDelegateWithFixedCrossAxisCount(
                                            crossAxisCount:
                                                screenWidth >= 1100 ? 3 : 2,
                                            mainAxisExtent: 220,
                                            crossAxisSpacing: 14,
                                            mainAxisSpacing: 14,
                                          ),
                                          delegate: SliverChildBuilderDelegate(
                                            (context, index) {
                                              final room = displayList[index];
                                              return _buildClassCard(
                                                  room, lang, isRtl);
                                            },
                                            childCount: displayList.length,
                                          ),
                                        )
                                      : SliverList(
                                          delegate: SliverChildBuilderDelegate(
                                            (context, index) {
                                              final room = displayList[index];
                                              return Padding(
                                                padding:
                                                    const EdgeInsets.only(bottom: 14),
                                                child: _buildClassCard(
                                                    room, lang, isRtl),
                                              );
                                            },
                                            childCount: displayList.length,
                                          ),
                                        ),
                                ),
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
  // 💎 WIDGET BUILDERS
  // ============================================================================

  Widget _buildHeaderBanner(String lang, bool isRtl) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            cardSurface,
            cardSurface.withValues(alpha: 0.85),
          ],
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
            color: brandPrimary.withValues(alpha: 0.06),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF8B5CF6), brandPrimary],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: brandPrimary.withValues(alpha: 0.3),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: const Icon(
              Icons.podcasts_rounded,
              color: Colors.white,
              size: 24,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _LiveClassesStrings.get(lang, 'liveCampus'),
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w900,
                    color: textDark,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  _LiveClassesStrings.get(lang, 'liveCampusDesc'),
                  style: const TextStyle(
                    fontSize: 11,
                    color: textMuted,
                    fontWeight: FontWeight.w500,
                    height: 1.3,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const StudentGroupsScreen()),
              );
            },
            borderRadius: BorderRadius.circular(14),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: brandPrimary.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: brandPrimary.withValues(alpha: 0.25),
                  width: 1.2,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.groups_rounded,
                    color: brandPrimary,
                    size: 16,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    _LiveClassesStrings.get(lang, 'safiCommunity'),
                    style: const TextStyle(
                      color: brandPrimary,
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActiveLiveHero(ClassGroup hero, String lang, bool isRtl) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            const Color(0xFF1E1B4B),
            const Color(0xFF311042),
            brandPrimary.withValues(alpha: 0.85),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(26),
        boxShadow: [
          BoxShadow(
            color: crimsonLive.withValues(alpha: 0.25),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            top: -20,
            right: isRtl ? null : -20,
            left: isRtl ? -20 : null,
            child: Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: crimsonLive.withValues(alpha: 0.15),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    // Pulsing Red Live Badge
                    AnimatedBuilder(
                      animation: _pulseController,
                      builder: (context, child) {
                        return Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 5),
                          decoration: BoxDecoration(
                            color: crimsonLive,
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: crimsonLive.withValues(
                                    alpha: 0.4 + (_pulseController.value * 0.4)),
                                blurRadius: 10 + (_pulseController.value * 6),
                                spreadRadius: _pulseController.value * 2,
                              ),
                            ],
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                width: 7,
                                height: 7,
                                decoration: const BoxDecoration(
                                  color: Colors.white,
                                  shape: BoxShape.circle,
                                ),
                              ),
                              const SizedBox(width: 6),
                              Text(
                                _LiveClassesStrings.get(lang, 'livePulse'),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 10,
                                  fontWeight: FontWeight.w900,
                                  letterSpacing: 1.0,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        _LiveClassesStrings.get(lang, 'liveHeroBadge'),
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 0.5,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Text(
                  hero.className,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                    height: 1.25,
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    const Icon(
                      Icons.person_rounded,
                      color: Colors.white60,
                      size: 14,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      hero.instructorName.isNotEmpty
                          ? hero.instructorName
                          : _LiveClassesStrings.get(lang, 'facultyMember'),
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    if (hero.classTime != null && hero.classTime!.isNotEmpty) ...[
                      const SizedBox(width: 10),
                      const Text('•', style: TextStyle(color: Colors.white38)),
                      const SizedBox(width: 10),
                      const Icon(
                        Icons.access_time_filled_rounded,
                        color: Colors.white60,
                        size: 13,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        hero.classTime!,
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 11,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 18),
                Row(
                  children: [
                    // Primary: Join Teams Meeting
                    if (hero.meetingLink != null &&
                        hero.meetingLink!.trim().isNotEmpty &&
                        hero.hasAccess)
                      Expanded(
                        child: ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: crimsonLive,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 13),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                            elevation: 0,
                          ),
                          onPressed: () =>
                              _launchMeetingLink(hero.meetingLink),
                          icon: const Icon(Icons.video_call_rounded, size: 20),
                          label: Text(
                            _LiveClassesStrings.get(lang, 'joinTeamsMeeting'),
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ),
                      )
                    else
                      Expanded(
                        child: ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white.withValues(alpha: 0.2),
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 13),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                            elevation: 0,
                          ),
                          onPressed: () => _onClassTapped(hero, lang, isRtl),
                          icon: const Icon(Icons.meeting_room_rounded, size: 18),
                          label: Text(
                            _LiveClassesStrings.get(lang, 'openClassHub'),
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                      ),
                    const SizedBox(width: 10),
                    // Secondary Button: Open Classroom Hub
                    InkWell(
                      onTap: () => _onClassTapped(hero, lang, isRtl),
                      borderRadius: BorderRadius.circular(14),
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.25),
                            width: 1,
                          ),
                        ),
                        child: const Icon(
                          Icons.arrow_forward_rounded,
                          color: Colors.white,
                          size: 20,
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

  Widget _buildSearchBar(String lang, bool isRtl) {
    return Container(
      decoration: BoxDecoration(
        color: cardSurface,
        borderRadius: BorderRadius.circular(16),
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
          const SizedBox(width: 14),
          const Icon(Icons.search_rounded, color: brandPrimary, size: 20),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              controller: _searchController,
              onChanged: (val) => setState(() => _searchQuery = val),
              style: const TextStyle(
                color: textDark,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
              decoration: InputDecoration(
                hintText: _LiveClassesStrings.get(lang, 'searchHint'),
                hintStyle: const TextStyle(color: textMuted, fontSize: 12),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(vertical: 12),
              ),
            ),
          ),
          if (_searchQuery.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.close_rounded, color: textMuted, size: 18),
              onPressed: () {
                _searchController.clear();
                setState(() => _searchQuery = '');
              },
            ),
        ],
      ),
    );
  }

  Widget _buildFilterTabs({
    required String lang,
    required int allCount,
    required int liveCount,
    required int scheduledCount,
    required int trialCount,
  }) {
    final tabs = [
      {'key': 'all', 'label': '${_LiveClassesStrings.get(lang, 'allTab')} ($allCount)'},
      {'key': 'live', 'label': '🔴 ${_LiveClassesStrings.get(lang, 'liveTab')} ($liveCount)'},
      {'key': 'scheduled', 'label': '${_LiveClassesStrings.get(lang, 'scheduledTab')} ($scheduledCount)'},
      if (trialCount > 0)
        {'key': 'trial', 'label': '⏳ ${_LiveClassesStrings.get(lang, 'trialTab')} ($trialCount)'},
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      child: Row(
        children: tabs.map((tab) {
          final isSelected = _selectedTab == tab['key'];
          return Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: InkWell(
              onTap: () => setState(() => _selectedTab = tab['key'] as String),
              borderRadius: BorderRadius.circular(14),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                decoration: BoxDecoration(
                  color: isSelected ? brandPrimary : cardSurface,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: isSelected ? brandPrimary : cardBorder,
                    width: 1.2,
                  ),
                  boxShadow: isSelected
                      ? [
                          BoxShadow(
                            color: brandPrimary.withValues(alpha: 0.25),
                            blurRadius: 8,
                            offset: const Offset(0, 3),
                          ),
                        ]
                      : null,
                ),
                child: Text(
                  tab['label'] as String,
                  style: TextStyle(
                    color: isSelected ? Colors.white : textDark,
                    fontSize: 11,
                    fontWeight:
                        isSelected ? FontWeight.w900 : FontWeight.w600,
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildClassCard(ClassGroup room, String lang, bool isRtl) {
    final hasSignal =
        room.signalGroupLink != null && room.signalGroupLink!.trim().isNotEmpty;
    final hasMeeting =
        room.meetingLink != null && room.meetingLink!.trim().isNotEmpty;

    return Container(
      decoration: BoxDecoration(
        color: cardSurface,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: room.isActive
              ? crimsonLive.withValues(alpha: 0.35)
              : (room.isPaid
                  ? brandPrimary.withValues(alpha: 0.25)
                  : cardBorder),
          width: room.isActive ? 1.8 : 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: room.isActive
                ? crimsonLive.withValues(alpha: 0.08)
                : Colors.black.withValues(alpha: 0.03),
            blurRadius: 14,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(22),
        child: InkWell(
          onTap: () => _onClassTapped(room, lang, isRtl),
          borderRadius: BorderRadius.circular(22),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Top Row: Badges & Details Arrow
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Badge
                    _buildStatusBadge(room, lang),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (hasSignal)
                          IconButton(
                            visualDensity: VisualDensity.compact,
                            icon: const Icon(Icons.chat_bubble_rounded,
                                color: brandPrimary, size: 18),
                            tooltip: _LiveClassesStrings.get(
                                lang, 'signalCommunity'),
                            onPressed: () =>
                                _launchMeetingLink(room.signalGroupLink),
                          ),
                        const Icon(
                          Icons.arrow_forward_ios_rounded,
                          size: 13,
                          color: textMuted,
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                // Class Name & Squircle Avatar
                Row(
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            brandPrimaryLight.withValues(alpha: 0.2),
                            brandPrimary.withValues(alpha: 0.08),
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: brandPrimary.withValues(alpha: 0.25),
                          width: 1.2,
                        ),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        room.className.isNotEmpty
                            ? room.className[0].toUpperCase()
                            : 'C',
                        style: const TextStyle(
                          color: brandPrimary,
                          fontWeight: FontWeight.w900,
                          fontSize: 18,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            room.className,
                            style: const TextStyle(
                              color: textDark,
                              fontSize: 14,
                              fontWeight: FontWeight.w900,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 3),
                          Row(
                            children: [
                              const Icon(
                                Icons.person_outline_rounded,
                                color: textMuted,
                                size: 13,
                              ),
                              const SizedBox(width: 4),
                              Expanded(
                                child: Text(
                                  room.instructorName.isNotEmpty
                                      ? room.instructorName
                                      : _LiveClassesStrings.get(
                                          lang, 'facultyMember'),
                                  style: const TextStyle(
                                    color: textMuted,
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
                const SizedBox(height: 12),

                // Schedule & Days Specs
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: surfaceWhite,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: cardBorder, width: 1),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.calendar_today_rounded,
                        color: brandPrimary,
                        size: 13,
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          room.scheduleInfo.isNotEmpty
                              ? room.scheduleInfo
                              : (room.classDays != null &&
                                      room.classDays!.isNotEmpty
                                  ? '${room.classDays} • ${room.classTime ?? ''}'
                                  : _LiveClassesStrings.get(lang, 'schedule')),
                          style: const TextStyle(
                            color: textDark,
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),

                // Live quick-action if live now
                if (room.isActive &&
                    hasMeeting &&
                    room.hasAccess) ...[
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: crimsonLive,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 0,
                      ),
                      onPressed: () => _launchMeetingLink(room.meetingLink),
                      icon: const Icon(Icons.videocam_rounded, size: 18),
                      label: Text(
                        _LiveClassesStrings.get(lang, 'joinTeamsMeeting'),
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStatusBadge(ClassGroup room, String lang) {
    if (room.isActive) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: crimsonLive,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 6,
              height: 6,
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 6),
            Text(
              _LiveClassesStrings.get(lang, 'livePulse'),
              style: const TextStyle(
                color: Colors.white,
                fontSize: 9,
                fontWeight: FontWeight.w900,
              ),
            ),
          ],
        ),
      );
    }

    if (room.isPaid) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: emeraldActive.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: emeraldActive.withValues(alpha: 0.35),
            width: 1,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.verified_rounded, color: emeraldActive, size: 12),
            const SizedBox(width: 4),
            Text(
              _LiveClassesStrings.get(lang, 'vipEnrolled'),
              style: const TextStyle(
                color: emeraldActive,
                fontSize: 9,
                fontWeight: FontWeight.w900,
              ),
            ),
          ],
        ),
      );
    }

    if (room.isTrialExpired) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: crimsonLive.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: crimsonLive.withValues(alpha: 0.3),
            width: 1,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.lock_rounded, color: crimsonLive, size: 11),
            const SizedBox(width: 4),
            Text(
              _LiveClassesStrings.get(lang, 'trialExpired'),
              style: const TextStyle(
                color: crimsonLive,
                fontSize: 9,
                fontWeight: FontWeight.w900,
              ),
            ),
          ],
        ),
      );
    }

    if (room.isTrial) {
      final days = room.trialDaysLeft;
      final hours = room.trialHoursLeft;
      final countdownStr = _LiveClassesStrings.get(lang, 'trialCountdown')
          .replaceAll('{days}', '$days')
          .replaceAll('{hours}', '$hours');

      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: amberWarning.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: amberWarning.withValues(alpha: 0.35),
            width: 1,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.hourglass_top_rounded,
                color: amberWarning, size: 11),
            const SizedBox(width: 4),
            Text(
              '${_LiveClassesStrings.get(lang, 'trialActive')} ($countdownStr)',
              style: const TextStyle(
                color: amberWarning,
                fontSize: 9,
                fontWeight: FontWeight.w900,
              ),
            ),
          ],
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: surfaceWhite,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: cardBorder, width: 1),
      ),
      child: Text(
        _LiveClassesStrings.get(lang, 'scheduledTab'),
        style: const TextStyle(
          color: textMuted,
          fontSize: 9,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildEmptyState(String lang, bool isRtl) {
    final isLiveTab = _selectedTab == 'live';

    return Center(
      child: Container(
        padding: const EdgeInsets.all(32),
        decoration: BoxDecoration(
          color: cardSurface,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: cardBorder, width: 1.2),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: isLiveTab
                    ? crimsonLive.withValues(alpha: 0.1)
                    : brandPrimary.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                isLiveTab ? Icons.sensors_off_rounded : Icons.school_outlined,
                color: isLiveTab ? crimsonLive : brandPrimary,
                size: 36,
              ),
            ),
            const SizedBox(height: 14),
            Text(
              isLiveTab
                  ? _LiveClassesStrings.get(lang, 'noLiveNow')
                  : _LiveClassesStrings.get(lang, 'noClasses'),
              style: const TextStyle(
                color: textDark,
                fontWeight: FontWeight.w900,
                fontSize: 14,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 6),
            Text(
              isLiveTab
                  ? _LiveClassesStrings.get(lang, 'noLiveNowDesc')
                  : _LiveClassesStrings.get(lang, 'noClassesDesc'),
              style: const TextStyle(
                color: textMuted,
                fontSize: 11,
                fontWeight: FontWeight.w500,
                height: 1.4,
              ),
              textAlign: TextAlign.center,
            ),
            if (!isLiveTab) ...[
              const SizedBox(height: 20),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: brandPrimary,
                  foregroundColor: Colors.white,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  elevation: 0,
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => const StudentCoursesScreen()),
                  );
                },
                icon: const Icon(Icons.explore_rounded, size: 16),
                label: Text(
                  _LiveClassesStrings.get(lang, 'exploreCourses'),
                  style: const TextStyle(
                      fontSize: 12, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}