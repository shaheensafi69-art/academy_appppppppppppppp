import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../core/services/language_service.dart';
import 'student_class_detail_screen.dart';
import 'student_courses_screen.dart';

// ============================================================================
// 🌍 MULTILINGUAL STRINGS FOR COMMUNITY & GROUPS (19 LANGUAGES)
// ============================================================================

class _GroupsStrings {
  static const Map<String, Map<String, String>> _dict = {
    'en': {
      'communityTitle': 'Safi Community & Discussion Hub',
      'communityDesc': 'Direct peer discussions, class announcements & encrypted Signal groups',
      'searchChannels': 'Search channels or instructors...',
      'allTab': 'All Channels',
      'liveTab': 'Live Now',
      'signalTab': 'Signal Groups',
      'faculty': 'Faculty Instructor',
      'members': 'students',
      'enterSignal': 'Join Signal Group',
      'signalPending': 'Signal invite link pending',
      'openClassroom': 'Classroom & Archive',
      'copySignalLink': 'Copy Invite Link',
      'signalLinkCopied': 'Signal link copied to clipboard!',
      'signalModalTitle': 'Signal Encrypted Community',
      'signalModalDesc': 'Connect with your instructor and classmates in our official private Signal group. All messages are protected with end-to-end encryption.',
      'launchSignal': 'Open Signal App',
      'dismiss': 'Close',
      'noEnrolledChannels': 'No Active Discussion Channels',
      'noEnrolledChannelsDesc': 'When you enroll in a course or live class, its official group channel and Signal community will appear here.',
      'exploreCourses': 'Browse Available Courses',
      'loading': 'Syncing discussion channels...',
      'channelsCount': 'Group Channels',
      'liveClassesCount': 'Live Broadcasts',
      'mentorsCount': 'Instructors',
      'justNow': 'Just now',
      'yesterday': 'Yesterday',
      'noMessagesYet': 'Tap to open channel & join conversation',
      'externalLaunchError': 'Could not open Signal automatically. Link copied.',
    },
    'fa': {
      'communityTitle': 'جامعه صافی و کانال‌های گفت‌وگو',
      'communityDesc': 'تبادل نظر با هم‌صنفی‌ها، اعلانات درسی و گروه‌های امن سیگنال',
      'searchChannels': 'جستجوی کانال یا استاد...',
      'allTab': 'همه کانال‌ها',
      'liveTab': 'در حال پخش',
      'signalTab': 'گروه‌های سیگنال',
      'faculty': 'استاد صنف',
      'members': 'دانشجو',
      'enterSignal': 'ورود به گروه سیگنال',
      'signalPending': 'لینک سیگنال به‌زودی قرار می‌گیرد',
      'openClassroom': 'مشاهده صنف و آرشیو',
      'copySignalLink': 'کپی لینک دعوت',
      'signalLinkCopied': 'لینک سیگنال در حافظه کپی شد!',
      'signalModalTitle': 'جامعه امن سیگنال آکادمی',
      'signalModalDesc': 'با استاد و هم‌صنفی‌های خود در گروه رسمی سیگنال در ارتباط باشید. تمامی پیام‌ها رمزنگاری سرتاسری و ایمن هستند.',
      'launchSignal': 'باز کردن اپلیکیشن سیگنال',
      'dismiss': 'بستن',
      'noEnrolledChannels': 'هیچ کانال گفت‌وگویی یافت نشد',
      'noEnrolledChannelsDesc': 'با ثبت‌نام در دوره‌ها و صنف‌های آکادمی، کانال اختصاصی صنف شما در این بخش فعال خواهد شد.',
      'exploreCourses': 'مشاهده دوره‌های آکادمی',
      'loading': 'در حال همگام‌سازی کانال‌ها...',
      'channelsCount': 'کانال‌های صنف',
      'liveClassesCount': 'صنف‌های زنده',
      'mentorsCount': 'اساتید مجرب',
      'justNow': 'هم‌اکنون',
      'yesterday': 'دیروز',
      'noMessagesYet': 'جهت گفت‌وگو و ارتباط کلیک کنید',
      'externalLaunchError': 'امکان اجرای خودکار میسر نشد. لینک کپی شد.',
    },
    'ps': {
      'communityTitle': 'د صافي ټولنه او د بحثونو مرکز',
      'communityDesc': 'له ټولګیوالو سره خبرې اترې، د ټولګي خبرتیاوې او د سیګنال خوندي ګروپونه',
      'searchChannels': 'د چینلونو یا استادانو پلټنه...',
      'allTab': 'ټول چینلونه',
      'liveTab': 'همدا اوس ژوندی',
      'signalTab': 'د سیګنال ګروپونه',
      'faculty': 'استاد',
      'members': 'محصلین',
      'enterSignal': 'سیګنال ګروپ ته داخلېدل',
      'signalPending': 'د سیګنال لېنک ډېر ژر شریکېږي',
      'openClassroom': 'ټولګی او آرشیف',
      'copySignalLink': 'د بلنې لېنک کاپي کول',
      'signalLinkCopied': 'د سیګنال لېنک کاپي شو!',
      'signalModalTitle': 'د سیګنال خوندي ټولنه',
      'signalModalDesc': 'له خپل استاد او ټولګیوالو سره په رسمي ګروپ کې اړیکه ونیسئ. ټول پیغامونه په بشپړ ډول خوندي دي.',
      'launchSignal': 'د سیګنال اپلیکیشن خلاصول',
      'dismiss': 'بندول',
      'noEnrolledChannels': 'هیڅ فعال چینل نشته',
      'noEnrolledChannelsDesc': 'په صنفونو کې په ګډون سره به دلته ستاسو د صنف د بحثونو چینل راښکاره شي.',
      'exploreCourses': 'د کورسونو لټون',
      'loading': 'د چینلونو تازه کول...',
      'channelsCount': 'د صنف چینلونه',
      'liveClassesCount': 'ژوندي صنفونه',
      'mentorsCount': 'استادان',
      'justNow': 'همدا اوس',
      'yesterday': 'پرون',
      'noMessagesYet': 'د خبرو لپاره دلته لمس کړئ',
      'externalLaunchError': 'لېنک خلاص نشو، کاپي شو.',
    },
    'ru': {
      'communityTitle': 'Сообщество Safi и каналы общения',
      'communityDesc': 'Обсуждения с сокурсниками, объявления и закрытые группы Signal',
      'searchChannels': 'Поиск каналов или преподавателей...',
      'allTab': 'Все каналы',
      'liveTab': 'Сейчас в эфире',
      'signalTab': 'Группы Signal',
      'faculty': 'Преподаватель',
      'members': 'студентов',
      'enterSignal': 'Войти в группу Signal',
      'signalPending': 'Ссылка на группу скоро появится',
      'openClassroom': 'Класс и видеоархив',
      'copySignalLink': 'Скопировать ссылку',
      'signalLinkCopied': 'Ссылка на Signal скопирована!',
      'signalModalTitle': 'Защищенное сообщество Signal',
      'signalModalDesc': 'Общайтесь с преподавателем и сокурсниками в официальной группе Signal со сквозным шифрованием.',
      'launchSignal': 'Открыть приложение Signal',
      'dismiss': 'Закрыть',
      'noEnrolledChannels': 'Нет активных каналов',
      'noEnrolledChannelsDesc': 'После записи на курс здесь появится закрытый чат вашего класса.',
      'exploreCourses': 'Выбрать курс в каталоге',
      'loading': 'Синхронизация каналов...',
      'channelsCount': 'Каналы классов',
      'liveClassesCount': 'Прямые эфиры',
      'mentorsCount': 'Преподаватели',
      'justNow': 'Только что',
      'yesterday': 'Вчера',
      'noMessagesYet': 'Нажмите для перехода к обсуждению',
      'externalLaunchError': 'Не удалось открыть приложение, ссылка скопирована.',
    },
    'tr': {
      'communityTitle': 'Safi Topluluğu ve Tartışma Kanalları',
      'communityDesc': 'Sınıf arkadaşlarıyla sohbet, duyurular ve şifreli Signal grupları',
      'searchChannels': 'Kanal veya eğitmen ara...',
      'allTab': 'Tüm Kanallar',
      'liveTab': 'Şu An Canlı',
      'signalTab': 'Signal Grupları',
      'faculty': 'Eğitmen',
      'members': 'öğrenci',
      'enterSignal': 'Signal Grubuna Katıl',
      'signalPending': 'Signal bağlantısı yakında eklenecek',
      'openClassroom': 'Sınıf ve Arşiv',
      'copySignalLink': 'Davet Bağlantısını Kopyala',
      'signalLinkCopied': 'Signal bağlantısı kopyalandı!',
      'signalModalTitle': 'Güvenli Signal Topluluğu',
      'signalModalDesc': 'Eğitmeniniz ve arkadaşlarınızla uçtan uca şifreli resmi Signal grubunda iletişim kurun.',
      'launchSignal': 'Signal Uygulamasını Aç',
      'dismiss': 'Kapat',
      'noEnrolledChannels': 'Aktif kanal bulunamadı',
      'noEnrolledChannelsDesc': 'Bir kursa kaydolduğunuzda resmi tartışma kanalı burada görünecektir.',
      'exploreCourses': 'Kursları Keşfet',
      'loading': 'Kanallar senkronize ediliyor...',
      'channelsCount': 'Grup Kanalları',
      'liveClassesCount': 'Canlı Dersler',
      'mentorsCount': 'Eğitmenler',
      'justNow': 'Az önce',
      'yesterday': 'Dün',
      'noMessagesYet': 'Sohbete katılmak için dokunun',
      'externalLaunchError': 'Bağlantı açılamadı, panoya kopyalandı.',
    },
    'de': {
      'communityTitle': 'Safi Community & Diskussions-Hub',
      'communityDesc': 'Austausch mit Kommilitonen, Ankündigungen & verschlüsselte Signal-Gruppen',
      'searchChannels': 'Kanäle oder Dozenten suchen...',
      'allTab': 'Alle Kanäle',
      'liveTab': 'Jetzt Live',
      'signalTab': 'Signal-Gruppen',
      'faculty': 'Dozent',
      'members': 'Studenten',
      'enterSignal': 'Signal-Gruppe beitreten',
      'signalPending': 'Signal-Link wird bald bereitgestellt',
      'openClassroom': 'Klassenzimmer & Archiv',
      'copySignalLink': 'Einladungslink kopieren',
      'signalLinkCopied': 'Signal-Link in die Zwischenablage kopiert!',
      'signalModalTitle': 'Verschlüsselte Signal-Community',
      'signalModalDesc': 'Vernetzen Sie sich mit Dozenten und Kommilitonen in unserer offiziellen, Ende-zu-Ende verschlüsselten Signal-Gruppe.',
      'launchSignal': 'Signal-App öffnen',
      'dismiss': 'Schließen',
      'noEnrolledChannels': 'Keine aktiven Kanäle',
      'noEnrolledChannelsDesc': 'Sobald Sie sich für einen Kurs einschreiben, erscheint hier die offizielle Diskussionsgruppe.',
      'exploreCourses': 'Kurse entdecken',
      'loading': 'Kanäle werden synchronisiert...',
      'channelsCount': 'Gruppenkanäle',
      'liveClassesCount': 'Live-Sitzungen',
      'mentorsCount': 'Dozenten',
      'justNow': 'Gerade eben',
      'yesterday': 'Gestern',
      'noMessagesYet': 'Tippen, um dem Gespräch beizutreten',
      'externalLaunchError': 'Signal konnte nicht geöffnet werden. Link kopiert.',
    },
    'fr': {
      'communityTitle': 'Communauté Safi & Hub d’Échange',
      'communityDesc': 'Échanges entre pairs, annonces de cours & groupes Signal chiffrés',
      'searchChannels': 'Rechercher des canaux ou instructeurs...',
      'allTab': 'Tous les canaux',
      'liveTab': 'En direct',
      'signalTab': 'Groupes Signal',
      'faculty': 'Professeur',
      'members': 'étudiants',
      'enterSignal': 'Rejoindre le groupe Signal',
      'signalPending': 'Lien d’invitation bientôt disponible',
      'openClassroom': 'Salle de classe & Archives',
      'copySignalLink': 'Copier le lien d’invitation',
      'signalLinkCopied': 'Lien Signal copié !',
      'signalModalTitle': 'Communauté Chiffrée Signal',
      'signalModalDesc': 'Échangez avec votre professeur et vos camarades dans notre groupe officiel Signal avec chiffrement de bout en bout.',
      'launchSignal': 'Ouvrir l’application Signal',
      'dismiss': 'Fermer',
      'noEnrolledChannels': 'Aucun canal actif',
      'noEnrolledChannelsDesc': 'Dès votre inscription à un cours, son canal de discussion apparaîtra ici.',
      'exploreCourses': 'Découvrir les cours',
      'loading': 'Synchronisation des canaux...',
      'channelsCount': 'Canaux de classe',
      'liveClassesCount': 'Sessions en direct',
      'mentorsCount': 'Professeurs',
      'justNow': 'À l’instant',
      'yesterday': 'Hier',
      'noMessagesYet': 'Touchez pour participer à la discussion',
      'externalLaunchError': 'Impossible d’ouvrir Signal, lien copié.',
    },
    'ar': {
      'communityTitle': 'مجتمع صافي وقنوات الحوار',
      'communityDesc': 'نقاشات الزملاء المباشرة، إعلانات الفصول ومجموعات سيجنال المشفرة',
      'searchChannels': 'ابحث عن القنوات أو المحاضرين...',
      'allTab': 'جميع القنوات',
      'liveTab': 'مباشر الآن',
      'signalTab': 'مجموعات سيجنال',
      'faculty': 'المحاضر',
      'members': 'طالب',
      'enterSignal': 'الانضمام لمجموعة سيجنال',
      'signalPending': 'رابط سيجنال سيتوفر قريباً',
      'openClassroom': 'الفصل وأرشيف التسجيلات',
      'copySignalLink': 'نسخ رابط الدعوة',
      'signalLinkCopied': 'تم نسخ رابط سيجنال!',
      'signalModalTitle': 'مجتمع سيجنال المشفر والآمن',
      'signalModalDesc': 'تواصل مع مدرسك وزملائك في مجموعة سيجنال الرسمية المشفرة تماماً من طرف إلى طرف.',
      'launchSignal': 'فتح تطبيق سيجنال',
      'dismiss': 'إغلاق',
      'noEnrolledChannels': 'لا توجد قنوات حوار نشطة',
      'noEnrolledChannelsDesc': 'عند تسجيلك في دورة دراسية، ستظهر قنوات الحوار الخاصة بها هنا.',
      'exploreCourses': 'استكشاف الدورات المتاحة',
      'loading': 'جاري مزامنة القنوات...',
      'channelsCount': 'قنوات الفصول',
      'liveClassesCount': 'محاضرات مباشرة',
      'mentorsCount': 'الأساتذة',
      'justNow': 'الآن',
      'yesterday': 'أمس',
      'noMessagesYet': 'انقر لفتح المحادثة والمشاركة',
      'externalLaunchError': 'تعذر فتح التطبيق، تم نسخ الرابط.',
    },
    'ur': {
      'communityTitle': 'صافی کمیونٹی اور مباحثہ چینلز',
      'communityDesc': 'ساتھی طلباء سے گفتگو، کلاس کے اعلانات اور محفوظ سگنل گروپس',
      'searchChannels': 'چینلز یا اساتذہ تلاش کریں...',
      'allTab': 'تمام چینلز',
      'liveTab': 'ابھی لائیو',
      'signalTab': 'سگنل گروپس',
      'faculty': 'استاد',
      'members': 'طلباء',
      'enterSignal': 'سگنل گروپ میں شامل ہوں',
      'signalPending': 'سگنل لنک جلد دستیاب ہوگا',
      'openClassroom': 'کلاس اور آرکائیو دیکھیں',
      'copySignalLink': 'دعوت نامہ لنک کاپی کریں',
      'signalLinkCopied': 'سگنل لنک کاپی ہو گیا!',
      'signalModalTitle': 'محفوظ سگنل کمیونٹی',
      'signalModalDesc': 'اپنے استاد اور کلاس فیلوز کے ساتھ مکمل محفوظ سگنل گروپ میں رابطہ قائم کریں۔',
      'launchSignal': 'سگنل ایپ کھولیں',
      'dismiss': 'بند کریں',
      'noEnrolledChannels': 'کوئی فعال چینل نہیں ملا',
      'noEnrolledChannelsDesc': 'کورس میں شمولیت کے بعد اس کا مباحثہ چینل یہاں نظر آئے گا۔',
      'exploreCourses': 'کورسز دریافت کریں',
      'loading': 'چینلز مطابقت پذیر ہو رہے ہیں...',
      'channelsCount': 'کلاس چینلز',
      'liveClassesCount': 'لائیو سیشنز',
      'mentorsCount': 'اساتذہ',
      'justNow': 'ابھی ابھی',
      'yesterday': 'کل',
      'noMessagesYet': 'گفتگو میں شامل ہونے کے لیے کلک کریں',
      'externalLaunchError': 'ایپ خودکار نہ کھل سکی، لنک کاپی ہو گیا۔',
    },
    'es': {
      'communityTitle': 'Comunidad Safi y Canales de Debate',
      'communityDesc': 'Debates entre compañeros, avisos de clase y grupos de Signal cifrados',
      'searchChannels': 'Buscar canales o profesores...',
      'allTab': 'Todos los Canales',
      'liveTab': 'En Vivo',
      'signalTab': 'Grupos Signal',
      'faculty': 'Profesor',
      'members': 'alumnos',
      'enterSignal': 'Unirse al Grupo de Signal',
      'signalPending': 'Enlace de Signal disponible pronto',
      'openClassroom': 'Aula y Grabaciones',
      'copySignalLink': 'Copiar Enlace de Invitación',
      'signalLinkCopied': '¡Enlace de Signal copiado!',
      'signalModalTitle': 'Comunidad Cifrada de Signal',
      'signalModalDesc': 'Conéctate con tu profesor y compañeros en nuestro grupo oficial de Signal con cifrado de extremo a extremo.',
      'launchSignal': 'Abrir App de Signal',
      'dismiss': 'Cerrar',
      'noEnrolledChannels': 'No hay canales activos',
      'noEnrolledChannelsDesc': 'Al inscribirte en un curso, su canal de debate oficial aparecerá aquí.',
      'exploreCourses': 'Explorar Cursos',
      'loading': 'Sincronizando canales...',
      'channelsCount': 'Canales de Clase',
      'liveClassesCount': 'Clases en Vivo',
      'mentorsCount': 'Profesores',
      'justNow': 'Ahora mismo',
      'yesterday': 'Ayer',
      'noMessagesYet': 'Toca para abrir y unirte a la conversación',
      'externalLaunchError': 'No se pudo abrir Signal, enlace copiado.',
    },
    'zh': {
      'communityTitle': 'Safi 学术社区与班级频道',
      'communityDesc': '同学实时互动探讨、官方课程公告与端到端加密 Signal 社群',
      'searchChannels': '搜索频道或主讲导师...',
      'allTab': '全部频道',
      'liveTab': '正在直播',
      'signalTab': 'Signal 群组',
      'faculty': '主讲导师',
      'members': '位学员',
      'enterSignal': '加入 Signal 官方群组',
      'signalPending': 'Signal 入群链接即将公布',
      'openClassroom': '进入班级与录像库',
      'copySignalLink': '复制入群链接',
      'signalLinkCopied': 'Signal 链接已复制到剪贴板！',
      'signalModalTitle': 'Signal 高度加密学习社区',
      'signalModalDesc': '在全程端到端加密的官方 Signal 班级群中与导师和同学交流学术问题。',
      'launchSignal': '打开 Signal 应用',
      'dismiss': '关闭',
      'noEnrolledChannels': '暂无已加入的讨论频道',
      'noEnrolledChannelsDesc': '选课或开通试听后，您所属班级的官方学术频道将在此展示。',
      'exploreCourses': '浏览学院课程',
      'loading': '正在同步社区频道...',
      'channelsCount': '班级频道',
      'liveClassesCount': '正在直播',
      'mentorsCount': '特聘导师',
      'justNow': '刚刚',
      'yesterday': '昨天',
      'noMessagesYet': '点击进入频道参与交流',
      'externalLaunchError': '无法自动启动 Signal，链接已复制。',
    },
    'hi': {
      'communityTitle': 'सफी कम्युनिटी और चर्चा केंद्र',
      'communityDesc': 'साथियों से बातचीत, कक्षा की घोषणाएं और सुरक्षित सिग्नल समूह',
      'searchChannels': 'चैनल या शिक्षक खोजें...',
      'allTab': 'सभी चैनल',
      'liveTab': 'अभी लाइव',
      'signalTab': 'सिग्नल ग्रुप्स',
      'faculty': 'प्रशिक्षक',
      'members': 'छात्र',
      'enterSignal': 'सिग्नल ग्रुप से जुड़ें',
      'signalPending': 'सिग्नल लिंक जल्द उपलब्ध होगा',
      'openClassroom': 'कक्षा और रिकॉर्डिंग्स',
      'copySignalLink': 'लिंक कॉपी करें',
      'signalLinkCopied': 'सिग्नल लिंक कॉपी हो गया!',
      'signalModalTitle': 'सुरक्षित सिग्नल कम्युनिटी',
      'signalModalDesc': 'अपने शिक्षक और सहपाठियों के साथ एंड-टू-एंड एन्क्रिप्टेड सिग्नल ग्रुप में जुड़ें।',
      'launchSignal': 'सिग्नल ऐप खोलें',
      'dismiss': 'बंद करें',
      'noEnrolledChannels': 'कोई सक्रिय चैनल नहीं है',
      'noEnrolledChannelsDesc': 'कोर्स में प्रवेश लेने पर उसका चर्चा चैनल यहां दिखेगा।',
      'exploreCourses': 'पाठ्यक्रम खोजें',
      'loading': 'चैनल लोड हो रहे हैं...',
      'channelsCount': 'कक्षा चैनल',
      'liveClassesCount': 'लाइव कक्षाएं',
      'mentorsCount': 'शिक्षक',
      'justNow': 'अभी',
      'yesterday': 'कल',
      'noMessagesYet': 'बातचीत में शामिल होने के लिए टैप करें',
      'externalLaunchError': 'ऐप नहीं खुला, लिंक कॉपी कर लिया गया है।',
    },
    'it': {
      'communityTitle': 'Community Safi & Canali di Discussione',
      'communityDesc': 'Confronto tra pari, annunci del corso e gruppi Signal crittografati',
      'searchChannels': 'Cerca canali o docenti...',
      'allTab': 'Tutti i Canali',
      'liveTab': 'In Diretta',
      'signalTab': 'Gruppi Signal',
      'faculty': 'Docente',
      'members': 'studenti',
      'enterSignal': 'Entra nel Gruppo Signal',
      'signalPending': 'Link Signal disponibile a breve',
      'openClassroom': 'Classe e Registrazioni',
      'copySignalLink': 'Copia Link di Invito',
      'signalLinkCopied': 'Link di Signal copiato!',
      'signalModalTitle': 'Community Sicura Signal',
      'signalModalDesc': 'Resta in contatto con docenti e compagni nel nostro gruppo ufficiale Signal con crittografia end-to-end.',
      'launchSignal': 'Apri l’App Signal',
      'dismiss': 'Chiudi',
      'noEnrolledChannels': 'Nessun canale attivo',
      'noEnrolledChannelsDesc': 'Iscrivendoti a un corso, il suo canale di discussione apparirà qui.',
      'exploreCourses': 'Esplora i Corsi',
      'loading': 'Sincronizzazione canali...',
      'channelsCount': 'Canali di Classe',
      'liveClassesCount': 'Sessioni Live',
      'mentorsCount': 'Docenti',
      'justNow': 'Proprio ora',
      'yesterday': 'Ieri',
      'noMessagesYet': 'Tocca per aprire e partecipare',
      'externalLaunchError': 'Impossibile aprire Signal, link copiato.',
    },
    'pt': {
      'communityTitle': 'Comunidade Safi & Canais de Discussão',
      'communityDesc': 'Conversas entre colegas, avisos das turmas e grupos Signal criptografados',
      'searchChannels': 'Buscar canais ou professores...',
      'allTab': 'Todos os Canais',
      'liveTab': 'Ao Vivo',
      'signalTab': 'Grupos Signal',
      'faculty': 'Professor',
      'members': 'alunos',
      'enterSignal': 'Entrar no Grupo Signal',
      'signalPending': 'Link do Signal disponível em breve',
      'openClassroom': 'Sala de Aula & Arquivo',
      'copySignalLink': 'Copiar Link de Convite',
      'signalLinkCopied': 'Link do Signal copiado!',
      'signalModalTitle': 'Comunidade Segura no Signal',
      'signalModalDesc': 'Converse com seu professor e colegas no grupo oficial do Signal com criptografia de ponta a ponta.',
      'launchSignal': 'Abrir Aplicativo Signal',
      'dismiss': 'Fechar',
      'noEnrolledChannels': 'Nenhum canal ativo',
      'noEnrolledChannelsDesc': 'Ao se matricular em um curso, seu canal oficial aparecerá aqui.',
      'exploreCourses': 'Explorar Cursos',
      'loading': 'Sincronizando canais...',
      'channelsCount': 'Canais de Turma',
      'liveClassesCount': 'Aulas Ao Vivo',
      'mentorsCount': 'Professores',
      'justNow': 'Agora mesmo',
      'yesterday': 'Ontem',
      'noMessagesYet': 'Toque para conversar e participar',
      'externalLaunchError': 'Não foi possível abrir o Signal, link copiado.',
    },
    'ja': {
      'communityTitle': 'Safi コミュニティ＆学習チャンネル',
      'communityDesc': '受講生同士の交流、講義連絡、完全暗号化Signal公式グループ',
      'searchChannels': 'チャンネルや講師を検索...',
      'allTab': '全チャンネル',
      'liveTab': '配信中',
      'signalTab': 'Signalグループ',
      'faculty': '担当講師',
      'members': '名',
      'enterSignal': 'Signalグループに参加',
      'signalPending': '招待リンクはまもなく掲載されます',
      'openClassroom': '教室＆アーカイブ',
      'copySignalLink': '招待リンクをコピー',
      'signalLinkCopied': 'Signalリンクをコピーしました！',
      'signalModalTitle': '暗号化Signalコミュニティ',
      'signalModalDesc': '講師やクラスメイトとエンドツーエンド暗号化された公式Signalグループで安心して質問・交流できます。',
      'launchSignal': 'Signalアプリを開く',
      'dismiss': '閉じる',
      'noEnrolledChannels': '参加中のチャンネルがありません',
      'noEnrolledChannelsDesc': '講座に申し込むと、そのクラスの公式グループチャンネルがここに表示されます。',
      'exploreCourses': '講座一覧を見る',
      'loading': 'チャンネルを同期中...',
      'channelsCount': 'クラスチャンネル',
      'liveClassesCount': '配信中講義',
      'mentorsCount': '講師陣',
      'justNow': 'たった今',
      'yesterday': '昨日',
      'noMessagesYet': 'タップして会話に参加しましょう',
      'externalLaunchError': 'アプリを開けませんでした。リンクをコピーしました。',
    },
    'ko': {
      'communityTitle': 'Safi 커뮤니티 & 토론 채널',
      'communityDesc': '동료 수강생 간의 소통, 수업 공지 및 종단간 암호화 Signal 그룹',
      'searchChannels': '채널 또는 강사 검색...',
      'allTab': '전체 채널',
      'liveTab': '방송 중',
      'signalTab': '시그널 그룹',
      'faculty': '담당 강사',
      'members': '명',
      'enterSignal': '시그널 그룹 참여하기',
      'signalPending': '시그널 초대 링크 준비 중',
      'openClassroom': '강의실 및 아카이브',
      'copySignalLink': '초대 링크 복사',
      'signalLinkCopied': '시그널 링크가 복사되었습니다!',
      'signalModalTitle': '안전한 시그널 암호화 커뮤니티',
      'signalModalDesc': '강사 및 동료 수강생들과 종단간 암호화된 공식 Signal 그룹에서 안전하게 소통하세요.',
      'launchSignal': 'Signal 앱 열기',
      'dismiss': '닫기',
      'noEnrolledChannels': '참여 중인 채널이 없습니다',
      'noEnrolledChannelsDesc': '수업에 등록하면 해당 클래스의 전용 토론 채널이 여기에 표시됩니다.',
      'exploreCourses': '강좌 둘러보기',
      'loading': '채널 동기화 중...',
      'channelsCount': '수업 채널',
      'liveClassesCount': '실시간 방송',
      'mentorsCount': '강사진',
      'justNow': '방금 전',
      'yesterday': '어제',
      'noMessagesYet': '탭하여 대화에 참여하세요',
      'externalLaunchError': '앱을 열 수 없어 링크가 복사되었습니다.',
    },
    'nl': {
      'communityTitle': 'Safi Community & Discussie Hub',
      'communityDesc': 'Directe uitwisseling met medestudenten, aankondigingen & versleutelde Signal-groepen',
      'searchChannels': 'Zoek kanalen of docenten...',
      'allTab': 'Alle Kanalen',
      'liveTab': 'Nu Live',
      'signalTab': 'Signal Groepen',
      'faculty': 'Docent',
      'members': 'studenten',
      'enterSignal': 'Signal Groep Openen',
      'signalPending': 'Signal-link volgt spoedig',
      'openClassroom': 'Klas & Opnames',
      'copySignalLink': 'Uitnodigingslink Kopiëren',
      'signalLinkCopied': 'Signal-link gekopieerd!',
      'signalModalTitle': 'Versleutelde Signal Community',
      'signalModalDesc': 'Blijf in contact met uw docent en medestudenten in onze officiële Signal-groep met end-to-end encryptie.',
      'launchSignal': 'Signal App Openen',
      'dismiss': 'Sluiten',
      'noEnrolledChannels': 'Geen actieve kanalen gevonden',
      'noEnrolledChannelsDesc': 'Zodra u zich inschrijft, verschijnt hier het officiële discussiekanaal van uw klas.',
      'exploreCourses': 'Cursussen bekijken',
      'loading': 'Kanalen synchroniseren...',
      'channelsCount': 'Klassikanalen',
      'liveClassesCount': 'Live Sessies',
      'mentorsCount': 'Docenten',
      'justNow': 'Zojuist',
      'yesterday': 'Gisteren',
      'noMessagesYet': 'Tik om deel te nemen aan het gesprek',
      'externalLaunchError': 'Kon Signal niet openen, link gekopieerd.',
    },
    'uz': {
      'communityTitle': 'Safi Jamiyati va Muloqot Kanallari',
      'communityDesc': 'Talabalar bilan muloqot, dars e’lonlari va shifrlangan Signal guruhlari',
      'searchChannels': 'Kanal yoki o‘qituvchini qidirish...',
      'allTab': 'Barcha kanallar',
      'liveTab': 'Hozir efirda',
      'signalTab': 'Signal guruhlari',
      'faculty': 'O‘qituvchi',
      'members': 'talaba',
      'enterSignal': 'Signal guruhiga kirish',
      'signalPending': 'Signal havolasi tez orada joylanadi',
      'openClassroom': 'Sinf va Yozuvlar',
      'copySignalLink': 'Havolani nusxalash',
      'signalLinkCopied': 'Signal havolasi nusxalandi!',
      'signalModalTitle': 'Xavfsiz Signal Jamiyati',
      'signalModalDesc': 'O‘qituvchingiz va kursdoshlaringiz bilan shifrlangan rasmiy Signal guruhida muloqot qiling.',
      'launchSignal': 'Signal ilovasini ochish',
      'dismiss': 'Yopish',
      'noEnrolledChannels': 'Faol kanallar topilmadi',
      'noEnrolledChannelsDesc': 'Kursga yozilganingizda bu yerda sinfingizning rasmiy kanali paydo bo‘ladi.',
      'exploreCourses': 'Kurslarni ko‘rish',
      'loading': 'Kanallar yuklanmoqda...',
      'channelsCount': 'Sinf kanallari',
      'liveClassesCount': 'Jonli darslar',
      'mentorsCount': 'O‘qituvchilar',
      'justNow': 'Hozirgina',
      'yesterday': 'Kecha',
      'noMessagesYet': 'Suhbatga qo‘shilish uchun bosing',
      'externalLaunchError': 'Ilovani ochib bo‘lmadi, havola nusxalandi.',
    },
    'id': {
      'communityTitle': 'Komunitas Safi & Pusat Diskusi',
      'communityDesc': 'Diskusi langsung antar siswa, pengumuman kelas & grup Signal terenkripsi',
      'searchChannels': 'Cari saluran atau instruktur...',
      'allTab': 'Semua Saluran',
      'liveTab': 'Sedang Siaran',
      'signalTab': 'Grup Signal',
      'faculty': 'Instruktur',
      'members': 'siswa',
      'enterSignal': 'Gabung Grup Signal',
      'signalPending': 'Tautan Signal segera hadir',
      'openClassroom': 'Ruang Kelas & Arsip',
      'copySignalLink': 'Salin Tautan Undangan',
      'signalLinkCopied': 'Tautan Signal disalin!',
      'signalModalTitle': 'Komunitas Terenkripsi Signal',
      'signalModalDesc': 'Terhubung dengan instruktur dan rekan sekelas di grup Signal resmi kami yang terenkripsi penuh dari ujung ke ujung.',
      'launchSignal': 'Buka Aplikasi Signal',
      'dismiss': 'Tutup',
      'noEnrolledChannels': 'Tidak ada saluran diskusi aktif',
      'noEnrolledChannelsDesc': 'Saat Anda mendaftar kursus, saluran diskusi resminya akan muncul di sini.',
      'exploreCourses': 'Jelajahi Kursus',
      'loading': 'Menyinkronkan saluran...',
      'channelsCount': 'Saluran Kelas',
      'liveClassesCount': 'Siaran Langsung',
      'mentorsCount': 'Instruktur',
      'justNow': 'Baru saja',
      'yesterday': 'Kemarin',
      'noMessagesYet': 'Ketuk untuk membuka dan bergabung dalam obrolan',
      'externalLaunchError': 'Tidak dapat membuka Signal, tautan disalin.',
    },
  };

  static String get(String langCode, String key) {
    final lang = _dict.containsKey(langCode) ? langCode : 'en';
    return _dict[lang]?[key] ?? _dict['en']?[key] ?? key;
  }
}

// ============================================================================
// 📦 GROUP CARD MODEL
// ============================================================================

class GroupCard {
  final String id;
  final String? courseId;
  final String className;
  final String? scheduleInfo;
  final bool isActive;
  final String? meetingLink;
  final String? signalGroupLink;
  final Map<String, dynamic>? teacher;
  final int memberCount;
  Map<String, dynamic>? latestMessage;
  final Map<String, dynamic> rawData;

  GroupCard({
    required this.id,
    this.courseId,
    required this.className,
    this.scheduleInfo,
    required this.isActive,
    this.meetingLink,
    this.signalGroupLink,
    this.teacher,
    this.memberCount = 0,
    this.latestMessage,
    required this.rawData,
  });

  factory GroupCard.fromJson(Map<String, dynamic> json) {
    final teacherObj = json['teacher'];
    final teacherData = teacherObj is List
        ? (teacherObj.isNotEmpty ? teacherObj[0] : null)
        : teacherObj;

    int count = 0;
    if (json['class_students'] != null) {
      if (json['class_students'] is List) {
        final list = json['class_students'] as List;
        if (list.isNotEmpty && list[0] is Map && list[0]['count'] != null) {
          count = list[0]['count'] as int;
        } else {
          count = list.length;
        }
      }
    }

    return GroupCard(
      id: json['id'] ?? '',
      courseId: json['course_id'],
      className: json['class_name'] ?? 'Classroom Channel',
      scheduleInfo: json['schedule_info'],
      isActive: json['is_active'] ?? false,
      meetingLink: json['meeting_link'],
      signalGroupLink: json['signal_group_link'],
      teacher: teacherData is Map<String, dynamic> ? teacherData : null,
      memberCount: count,
      latestMessage: json['latest_message'],
      rawData: json,
    );
  }

  String get instructorName {
    if (teacher == null) return '';
    final first = teacher!['first_name']?.toString() ?? '';
    final last = teacher!['last_name']?.toString() ?? '';
    final full = '$first $last'.trim();
    return full.isNotEmpty ? full : '';
  }

  String? get instructorAvatar => teacher?['avatar_url']?.toString();
  bool get hasSignal =>
      signalGroupLink != null && signalGroupLink!.trim().isNotEmpty;
}

// ============================================================================
// 🌟 STUDENT GROUPS & COMMUNITY SCREEN
// ============================================================================

class StudentGroupsScreen extends StatefulWidget {
  const StudentGroupsScreen({super.key});

  @override
  State<StudentGroupsScreen> createState() => _StudentGroupsScreenState();
}

class _StudentGroupsScreenState extends State<StudentGroupsScreen> {
  final supabase = Supabase.instance.client;
  bool _isLoading = true;
  List<GroupCard> _groups = [];
  String _searchQuery = '';
  String _selectedTab = 'all'; // 'all', 'live', 'signal'
  RealtimeChannel? _realtimeChannel;
  late final TextEditingController _searchController;

  // Coursee Figma Brand Colors
  static const Color brandPrimary = Color(0xFF6C5CE7);
  static const Color brandPrimaryLight = Color(0xFF9066FF);
  static const Color cardSurface = Color(0xFFFFFFFF);
  static const Color surfaceWhite = Color(0xFFF8F9FE);
  static const Color textDark = Color(0xFF0F172A);
  static const Color textMuted = Color(0xFF64748B);
  static const Color cardBorder = Color(0xFFE2E8F0);
  static const Color crimsonLive = Color(0xFFEF4444);
  static const Color emeraldSignal = Color(0xFF10B981);
  static const Color cyanAccent = Color(0xFF06B6D4);

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
    _fetchMyGroups();
    _setupRealtimeSubscription();
  }

  @override
  void dispose() {
    _searchController.dispose();
    if (_realtimeChannel != null) {
      supabase.removeChannel(_realtimeChannel!);
    }
    super.dispose();
  }

  void _setupRealtimeSubscription() {
    _realtimeChannel = supabase
        .channel('public:class_messages_community')
        .onPostgresChanges(
          event: PostgresChangeEvent.insert,
          schema: 'public',
          table: 'class_messages',
          callback: (payload) {
            _updateLatestMessageRealtime(payload.newRecord);
          },
        )
        .subscribe();
  }

  void _updateLatestMessageRealtime(Map<String, dynamic> newMessage) {
    if (!mounted) return;
    setState(() {
      final groupId = newMessage['class_group_id']?.toString();
      for (var group in _groups) {
        if (group.id == groupId) {
          group.latestMessage = {
            'message_text': newMessage['message_text'],
            'created_at': newMessage['created_at'],
            'sender_id': newMessage['sender_id'],
          };
          break;
        }
      }

      // Re-sort groups so most recently active is first
      _groups.sort((a, b) {
        final timeA = a.latestMessage != null
            ? DateTime.tryParse(a.latestMessage!['created_at']?.toString() ?? '')
                    ?.millisecondsSinceEpoch ??
                0
            : 0;
        final timeB = b.latestMessage != null
            ? DateTime.tryParse(b.latestMessage!['created_at']?.toString() ?? '')
                    ?.millisecondsSinceEpoch ??
                0
            : 0;
        return timeB.compareTo(timeA);
      });
    });
  }

  Future<void> _fetchMyGroups() async {
    setState(() => _isLoading = true);
    try {
      final user = supabase.auth.currentUser;
      if (user == null) {
        if (mounted) setState(() => _isLoading = false);
        return;
      }
      final userId = user.id;

      final profile = await supabase
          .from('profiles')
          .select('role')
          .eq('id', userId)
          .maybeSingle();

      final role = profile?['role']?.toString() ?? 'student';
      List<String> groupIds = [];

      if (role == 'student') {
        final enrollments = await supabase
            .from('class_students')
            .select('class_group_id')
            .eq('student_id', userId);

        groupIds = (enrollments as List?)
                ?.map((e) => e['class_group_id']?.toString() ?? '')
                .where((id) => id.isNotEmpty)
                .toList() ??
            [];

        if (groupIds.isEmpty) {
          if (mounted) {
            setState(() {
              _groups = [];
              _isLoading = false;
            });
          }
          return;
        }
      }

      var query = supabase.from('class_groups').select('''
        id,
        course_id,
        class_name,
        schedule_info,
        is_active,
        meeting_link,
        signal_group_link,
        teacher:profiles!teacher_id(first_name, last_name, avatar_url),
        class_students(count)
      ''');

      if (role == 'student') {
        query = query.inFilter('id', groupIds);
      } else if (role == 'teacher') {
        query = query.eq('teacher_id', userId);
      }

      final classGroups = await query;

      List<GroupCard> loadedGroups = [];
      for (var group in (classGroups as List)) {
        final lastMsg = await supabase
            .from('class_messages')
            .select(
                'message_text, created_at, sender_id, sender:profiles!sender_id(first_name, last_name)')
            .eq('class_group_id', group['id'])
            .order('created_at', ascending: false)
            .limit(1)
            .maybeSingle();

        final card = GroupCard.fromJson(group);
        card.latestMessage = lastMsg;
        loadedGroups.add(card);
      }

      loadedGroups.sort((a, b) {
        final timeA = a.latestMessage != null
            ? DateTime.tryParse(a.latestMessage!['created_at']?.toString() ?? '')
                    ?.millisecondsSinceEpoch ??
                0
            : 0;
        final timeB = b.latestMessage != null
            ? DateTime.tryParse(b.latestMessage!['created_at']?.toString() ?? '')
                    ?.millisecondsSinceEpoch ??
                0
            : 0;
        return timeB.compareTo(timeA);
      });

      if (mounted) {
        setState(() {
          _groups = loadedGroups;
        });
      }
    } catch (e) {
      debugPrint('Error fetching groups: $e');
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  String _formatTime(String? dateString, String lang) {
    if (dateString == null || dateString.isEmpty) return '';
    try {
      final date = DateTime.parse(dateString).toLocal();
      final now = DateTime.now();
      final diff = now.difference(date);

      if (diff.inMinutes < 1) {
        return _GroupsStrings.get(lang, 'justNow');
      } else if (diff.inMinutes < 60) {
        return '${diff.inMinutes}m';
      } else if (diff.inHours < 24 && date.day == now.day) {
        final hour = date.hour.toString().padLeft(2, '0');
        final min = date.minute.toString().padLeft(2, '0');
        return '$hour:$min';
      } else if (diff.inDays < 2) {
        return _GroupsStrings.get(lang, 'yesterday');
      } else {
        return '${date.month}/${date.day}';
      }
    } catch (_) {
      return '';
    }
  }

  Future<void> _launchSignalGroup(String urlString, String lang) async {
    HapticFeedback.lightImpact();
    try {
      final uri = Uri.parse(urlString.trim());
      final ok = await launchUrl(uri, mode: LaunchMode.externalApplication);
      if (!ok) {
        await Clipboard.setData(ClipboardData(text: urlString.trim()));
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content:
                  Text(_GroupsStrings.get(lang, 'externalLaunchError')),
              backgroundColor: brandPrimary,
              behavior: SnackBarBehavior.floating,
            ),
          );
        }
      }
    } catch (e) {
      await Clipboard.setData(ClipboardData(text: urlString.trim()));
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(_GroupsStrings.get(lang, 'signalLinkCopied')),
            backgroundColor: brandPrimary,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    }
  }

  void _showSignalBottomSheet(GroupCard group, String lang, bool isRtl) {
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
                width: 44,
                height: 5,
                decoration: BoxDecoration(
                  color: cardBorder,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              const SizedBox(height: 24),
              Container(
                width: 68,
                height: 68,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF3B82F6), Color(0xFF2563EB)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF3B82F6).withValues(alpha: 0.3),
                      blurRadius: 16,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: const Icon(Icons.chat_bubble_rounded,
                    color: Colors.white, size: 34),
              ),
              const SizedBox(height: 18),
              Text(
                _GroupsStrings.get(lang, 'signalModalTitle'),
                style: const TextStyle(
                  color: textDark,
                  fontSize: 18,
                  fontWeight: FontWeight.w900,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                group.className,
                style: const TextStyle(
                  color: brandPrimary,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              Text(
                _GroupsStrings.get(lang, 'signalModalDesc'),
                style: const TextStyle(
                  color: textMuted,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  height: 1.5,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 26),
              // Button 1: Launch Signal
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2563EB),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    elevation: 0,
                  ),
                  onPressed: () {
                    Navigator.pop(ctx);
                    if (group.signalGroupLink != null) {
                      _launchSignalGroup(group.signalGroupLink!, lang);
                    }
                  },
                  icon: const Icon(Icons.open_in_new_rounded, size: 18),
                  label: Text(
                    _GroupsStrings.get(lang, 'launchSignal'),
                    style: const TextStyle(
                        fontSize: 13, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              // Button 2: Copy Link
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: textDark,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    side: const BorderSide(color: cardBorder, width: 1.5),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  onPressed: () async {
                    if (group.signalGroupLink != null) {
                      await Clipboard.setData(
                          ClipboardData(text: group.signalGroupLink!));
                      if (context.mounted) {
                        Navigator.pop(ctx);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                                _GroupsStrings.get(lang, 'signalLinkCopied')),
                            backgroundColor: emeraldSignal,
                            behavior: SnackBarBehavior.floating,
                          ),
                        );
                      }
                    }
                  },
                  icon: const Icon(Icons.copy_rounded, size: 16),
                  label: Text(
                    _GroupsStrings.get(lang, 'copySignalLink'),
                    style: const TextStyle(
                        fontSize: 12, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: Text(
                  _GroupsStrings.get(lang, 'dismiss'),
                  style: const TextStyle(
                      color: textMuted,
                      fontSize: 12,
                      fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _openClassroom(GroupCard group) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => StudentClassDetailScreen(
          classData: group.rawData,
          isPaid: true,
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

        // Filter groups by query
        final query = _searchQuery.trim().toLowerCase();
        final filtered = _groups.where((g) {
          if (query.isEmpty) return true;
          final nameMatch = g.className.toLowerCase().contains(query);
          final teacherMatch = g.instructorName.toLowerCase().contains(query);
          return nameMatch || teacherMatch;
        }).toList();

        // Categorize tabs
        final liveChannels = filtered.where((g) => g.isActive).toList();
        final signalChannels = filtered.where((g) => g.hasSignal).toList();

        List<GroupCard> displayList;
        if (_selectedTab == 'live') {
          displayList = liveChannels;
        } else if (_selectedTab == 'signal') {
          displayList = signalChannels;
        } else {
          displayList = filtered;
        }

        // Stats
        final totalChannels = _groups.length;
        final liveCount = _groups.where((g) => g.isActive).length;
        final mentorsCount = _groups
            .map((g) => g.instructorName)
            .where((n) => n.isNotEmpty)
            .toSet()
            .length;

        final screenWidth = MediaQuery.of(context).size.width;
        final isTablet = screenWidth >= 750;

        return Directionality(
          textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
          child: Scaffold(
            backgroundColor: surfaceWhite,
            body: SafeArea(
              child: Align(
                alignment: Alignment.topCenter,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1200),
                  child: RefreshIndicator(
                    onRefresh: _fetchMyGroups,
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
                                  _GroupsStrings.get(lang, 'loading'),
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
                              // 👑 HERO HEADER WITH COMMUNITY STATS
                              // ==========================================
                              SliverToBoxAdapter(
                                child: Padding(
                                  padding: const EdgeInsets.fromLTRB(16, 14, 16, 0),
                                  child: _buildHeaderHero(
                                    lang: lang,
                                    isRtl: isRtl,
                                    totalChannels: totalChannels,
                                    liveCount: liveCount,
                                    mentorsCount: mentorsCount,
                                  ),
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
                                        allCount: filtered.length,
                                        liveCount: liveChannels.length,
                                        signalCount: signalChannels.length,
                                      ),
                                    ],
                                  ),
                                ),
                              ),

                              // ==========================================
                              // 💬 CHANNELS LIST OR EMPTY STATE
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
                                          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                            crossAxisCount: screenWidth >= 1100 ? 3 : 2,
                                            mainAxisExtent: 155,
                                            crossAxisSpacing: 14,
                                            mainAxisSpacing: 14,
                                          ),
                                          delegate: SliverChildBuilderDelegate(
                                            (context, index) {
                                              final group = displayList[index];
                                              return _buildGroupItemCard(
                                                  group, lang, isRtl);
                                            },
                                            childCount: displayList.length,
                                          ),
                                        )
                                      : SliverList(
                                          delegate: SliverChildBuilderDelegate(
                                            (context, index) {
                                              final group = displayList[index];
                                              return Padding(
                                                padding: const EdgeInsets.only(bottom: 12),
                                                child: _buildGroupItemCard(
                                                    group, lang, isRtl),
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

  Widget _buildHeaderHero({
    required String lang,
    required bool isRtl,
    required int totalChannels,
    required int liveCount,
    required int mentorsCount,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            cardSurface,
            cardSurface.withValues(alpha: 0.9),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(26),
        border: Border.all(
          color: brandPrimary.withValues(alpha: 0.15),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: brandPrimary.withValues(alpha: 0.07),
            blurRadius: 22,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF9066FF), brandPrimary],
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
                  Icons.forum_rounded,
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
                      _GroupsStrings.get(lang, 'communityTitle'),
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w900,
                        color: textDark,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      _GroupsStrings.get(lang, 'communityDesc'),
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
            ],
          ),
          const SizedBox(height: 18),
          // Stats Row: 3 Modern Glass Indicators
          Row(
            children: [
              Expanded(
                child: _buildMiniStatCard(
                  title: _GroupsStrings.get(lang, 'channelsCount'),
                  value: '$totalChannels',
                  icon: Icons.layers_rounded,
                  color: brandPrimary,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _buildMiniStatCard(
                  title: _GroupsStrings.get(lang, 'liveClassesCount'),
                  value: '$liveCount',
                  icon: Icons.podcasts_rounded,
                  color: liveCount > 0 ? crimsonLive : textMuted,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _buildMiniStatCard(
                  title: _GroupsStrings.get(lang, 'mentorsCount'),
                  value: '$mentorsCount',
                  icon: Icons.supervised_user_circle_rounded,
                  color: cyanAccent,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMiniStatCard({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: BoxDecoration(
        color: surfaceWhite,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: cardBorder, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: color, size: 14),
              const Spacer(),
              Text(
                value,
                style: TextStyle(
                  color: color,
                  fontSize: 14,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: const TextStyle(
              color: textMuted,
              fontSize: 9,
              fontWeight: FontWeight.bold,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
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
                hintText: _GroupsStrings.get(lang, 'searchChannels'),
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
    required int signalCount,
  }) {
    final tabs = [
      {'key': 'all', 'label': '${_GroupsStrings.get(lang, 'allTab')} ($allCount)'},
      if (liveCount > 0)
        {'key': 'live', 'label': '🔴 ${_GroupsStrings.get(lang, 'liveTab')} ($liveCount)'},
      {'key': 'signal', 'label': '💬 ${_GroupsStrings.get(lang, 'signalTab')} ($signalCount)'},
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

  Widget _buildGroupItemCard(GroupCard group, String lang, bool isRtl) {
    final hasLatest = group.latestMessage != null;
    final latestMsgText = group.latestMessage?['message_text']?.toString();
    final latestTimeStr = group.latestMessage?['created_at']?.toString();
    final formattedTime = _formatTime(latestTimeStr, lang);

    return Container(
      decoration: BoxDecoration(
        color: cardSurface,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: group.isActive
              ? crimsonLive.withValues(alpha: 0.35)
              : cardBorder,
          width: group.isActive ? 1.6 : 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.025),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(22),
        child: InkWell(
          onTap: () {
            if (group.hasSignal) {
              _showSignalBottomSheet(group, lang, isRtl);
            } else {
              _openClassroom(group);
            }
          },
          borderRadius: BorderRadius.circular(22),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Channel Squircle Avatar
                    Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                brandPrimaryLight.withValues(alpha: 0.2),
                                brandPrimary.withValues(alpha: 0.08),
                              ],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: brandPrimary.withValues(alpha: 0.25),
                              width: 1.5,
                            ),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            group.className.isNotEmpty
                                ? group.className[0].toUpperCase()
                                : 'G',
                            style: const TextStyle(
                              color: brandPrimary,
                              fontWeight: FontWeight.w900,
                              fontSize: 18,
                            ),
                          ),
                        ),
                        if (group.isActive)
                          Positioned(
                            bottom: -2,
                            right: isRtl ? null : -2,
                            left: isRtl ? -2 : null,
                            child: Container(
                              width: 12,
                              height: 12,
                              decoration: BoxDecoration(
                                color: crimsonLive,
                                shape: BoxShape.circle,
                                border: Border.all(
                                    color: Colors.white, width: 2),
                              ),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(width: 14),

                    // Title & Instructor & Message Preview
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  group.className,
                                  style: const TextStyle(
                                    color: textDark,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w900,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              if (formattedTime.isNotEmpty) ...[
                                const SizedBox(width: 6),
                                Text(
                                  formattedTime,
                                  style: const TextStyle(
                                    color: textMuted,
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ],
                          ),
                          const SizedBox(height: 3),
                          Row(
                            children: [
                              const Icon(
                                Icons.person_rounded,
                                color: brandPrimary,
                                size: 13,
                              ),
                              const SizedBox(width: 4),
                              Expanded(
                                child: Text(
                                  group.instructorName.isNotEmpty
                                      ? group.instructorName
                                      : _GroupsStrings.get(lang, 'faculty'),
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
                          const SizedBox(height: 6),
                          Text(
                            hasLatest && latestMsgText != null && latestMsgText.isNotEmpty
                                ? latestMsgText
                                : (group.hasSignal
                                    ? _GroupsStrings.get(lang, 'enterSignal')
                                    : _GroupsStrings.get(
                                        lang, 'noMessagesYet')),
                            style: TextStyle(
                              color: hasLatest
                                  ? textDark
                                  : (group.hasSignal
                                      ? brandPrimary
                                      : textMuted),
                              fontSize: 12,
                              fontStyle: hasLatest
                                  ? FontStyle.normal
                                  : FontStyle.italic,
                              fontWeight: hasLatest
                                  ? FontWeight.w500
                                  : FontWeight.w600,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                // Bottom Action Strip: Join Signal Pill & Classroom Hub Link
                Row(
                  children: [
                    if (group.hasSignal)
                      InkWell(
                        onTap: () =>
                            _showSignalBottomSheet(group, lang, isRtl),
                        borderRadius: BorderRadius.circular(10),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 5),
                          decoration: BoxDecoration(
                            color: const Color(0xFF2563EB).withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: const Color(0xFF2563EB)
                                  .withValues(alpha: 0.3),
                              width: 1,
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                Icons.chat_bubble_rounded,
                                color: Color(0xFF2563EB),
                                size: 12,
                              ),
                              const SizedBox(width: 5),
                              Text(
                                _GroupsStrings.get(lang, 'enterSignal'),
                                style: const TextStyle(
                                  color: Color(0xFF2563EB),
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                    else
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          color: Colors.amber.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: Colors.amber.withValues(alpha: 0.35),
                            width: 1,
                          ),
                        ),
                        child: Text(
                          _GroupsStrings.get(lang, 'signalPending'),
                          style: TextStyle(
                            color: Colors.amber.shade900,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    const Spacer(),
                    // Classroom Archive Button
                    TextButton.icon(
                      style: TextButton.styleFrom(
                        visualDensity: VisualDensity.compact,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                      ),
                      onPressed: () => _openClassroom(group),
                      icon: const Icon(
                        Icons.meeting_room_rounded,
                        color: brandPrimary,
                        size: 14,
                      ),
                      label: Text(
                        _GroupsStrings.get(lang, 'openClassroom'),
                        style: const TextStyle(
                          color: brandPrimary,
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState(String lang, bool isRtl) {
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
                color: brandPrimary.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.chat_bubble_outline_rounded,
                color: brandPrimary,
                size: 36,
              ),
            ),
            const SizedBox(height: 14),
            Text(
              _GroupsStrings.get(lang, 'noEnrolledChannels'),
              style: const TextStyle(
                color: textDark,
                fontWeight: FontWeight.w900,
                fontSize: 14,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 6),
            Text(
              _GroupsStrings.get(lang, 'noEnrolledChannelsDesc'),
              style: const TextStyle(
                color: textMuted,
                fontSize: 11,
                fontWeight: FontWeight.w500,
                height: 1.4,
              ),
              textAlign: TextAlign.center,
            ),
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
                _GroupsStrings.get(lang, 'exploreCourses'),
                style: const TextStyle(
                    fontSize: 12, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }
}