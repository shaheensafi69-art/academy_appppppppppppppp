import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/services/language_service.dart';
import 'student_course_detail_screen.dart';
import 'student_courses_screen.dart';
import 'student_live_classes_screen.dart';
import 'student_groups_screen.dart';
import 'student_announcements_screen.dart';
import 'student_profile_screen.dart';

// ============================================================================
// 🌍 MULTILINGUAL STRINGS FOR STUDENT OVERVIEW DASHBOARD (19 LANGUAGES)
// ============================================================================

class _OverviewStrings {
  static const Map<String, Map<String, String>> _dict = {
    'en': {
      'greetingMorning': 'Good morning,',
      'greetingAfternoon': 'Good afternoon,',
      'greetingEvening': 'Good evening,',
      'letsLearn': 'Let’s start learning today..',
      'searchHint': 'Search courses, mentors, skills...',
      'streak': 'Streak',
      'featuredCourses': 'Featured Courses',
      'topMentors': 'Top Mentors',
      'recommendedCourses': 'Recommended for You',
      'continueLearning': 'Continue Learning',
      'resumeLesson': 'Resume',
      'liveNow': 'LIVE SESSION IN BROADCAST',
      'joinLive': 'Join Live Meeting',
      'seeAll': 'See all',
      'allCourses': 'All Course',
      'trading': 'Trading',
      'tech': 'Coding & AI',
      'design': 'Design',
      'ecommerce': 'E-Commerce',
      'languages': 'Languages',
      'masterclass': 'Masterclass',
      'enrolled': 'Enrolled',
      'score': 'Score',
      'certs': 'Certificates',
      'wallet': 'Wallet',
      'lessons': 'Lessons',
      'free': 'Free',
      'communityTitle': 'Safi Study Community & Signal Hub',
      'communitySub':
          'Connect with 1,200+ students & faculty in encrypted channels',
      'openCommunity': 'Join Community',
      'noCoursesFound': 'No courses found in this category.',
      'clearFilter': 'Clear Filter',
      'exploreAll': 'Explore All Courses',
      'liveCampus': 'Live Campus',
      'viewClassHub': 'Class Hub',
    },
    'fa': {
      'greetingMorning': 'صبح بخیر،',
      'greetingAfternoon': 'عصر بخیر،',
      'greetingEvening': 'شب بخیر،',
      'letsLearn': 'یادگیری امروز را پرانرژی آغاز کنید..',
      'searchHint': 'جستجوی دوره، استاد، مهارت...',
      'streak': 'زنجیره',
      'featuredCourses': 'دوره‌های برگزیده',
      'topMentors': 'اساتید برتر آکادمی',
      'recommendedCourses': 'پیشنهاد ویژه برای شما',
      'continueLearning': 'ادامه یادگیری دوره',
      'resumeLesson': 'ادامه درس',
      'liveNow': 'کلاس زنده در حال برگزاری است',
      'joinLive': 'ورود به جلسه زنده',
      'seeAll': 'مشاهده همه',
      'allCourses': 'همه دوره‌ها',
      'trading': 'تریدینگ و کریپتو',
      'tech': 'برنامه‌نویسی و AI',
      'design': 'طراحی و UI/UX',
      'ecommerce': 'تجارت الکترونیک',
      'languages': 'زبان‌های خارجه',
      'masterclass': 'مستردوره‌ها',
      'enrolled': 'دوره‌های من',
      'score': 'امتیاز کل',
      'certs': 'گواهینامه‌ها',
      'wallet': 'کیف پول',
      'lessons': 'درس',
      'free': 'رایگان',
      'communityTitle': 'جامعه تحصیلی صافی و کانال‌های سیگنال',
      'communitySub':
          'ارتباط مستقیم با بیش از ۱,۲۰۰ دانشجو و استاد در گروه‌های اختصاصی',
      'openCommunity': 'ورود به جامعه',
      'noCoursesFound': 'هیچ دوره‌ای در این دسته‌بندی یافت نشد.',
      'clearFilter': 'پاک کردن فیلتر',
      'exploreAll': 'مشاهده تمام دوره‌ها',
      'liveCampus': 'پردیس زنده',
      'viewClassHub': 'مشاهده صنف',
    },
    'ps': {
      'greetingMorning': 'سهار په خیر،',
      'greetingAfternoon': 'ماپښین په خیر،',
      'greetingEvening': 'ماښام په خیر،',
      'letsLearn': 'راځئ نن خپله زده‌کړه پیل کړو..',
      'searchHint': 'کورس، استاد یا مهارت وپلټئ...',
      'streak': 'پرله‌پسې',
      'featuredCourses': 'غوره کورسونه',
      'topMentors': 'غوره استادان',
      'recommendedCourses': 'تاسو ته وړاندیز شوي',
      'continueLearning': 'د زده‌کړې دوام',
      'resumeLesson': 'دوام ورکول',
      'liveNow': 'ژوندی درس همدا اوس روان دی',
      'joinLive': 'ژوندي ټولګي ته ننوځئ',
      'seeAll': 'ټول کتل',
      'allCourses': 'ټول کورسونه',
      'trading': 'ټریډینګ او کریپټو',
      'tech': 'پروګرامینګ او AI',
      'design': 'ډیزاین',
      'ecommerce': 'آنلاین تجارت',
      'languages': 'ژبې',
      'masterclass': 'ماسټر کورسونه',
      'enrolled': 'زما کورسونه',
      'score': 'ټولې نمرې',
      'certs': 'سندونه',
      'wallet': 'بټوه',
      'lessons': 'درسونه',
      'free': 'وړیا',
      'communityTitle': 'د صافي د زده‌کړې ټولنه او سیګنال ګروپونه',
      'communitySub':
          'له محصلینو او استادانو سره په خوندي چینلونو کې اړیکه ونیسئ',
      'openCommunity': 'ټولنې ته ورتګ',
      'noCoursesFound': 'په دې برخه کې کوم کورس ونه موندل شو.',
      'clearFilter': 'فلټر پاکول',
      'exploreAll': 'ټول کورسونه وګورئ',
      'liveCampus': 'ژوندی کیمپس',
      'viewClassHub': 'ټولګی کتل',
    },
    'ru': {
      'greetingMorning': 'Доброе утро,',
      'greetingAfternoon': 'Добрый день,',
      'greetingEvening': 'Добрый вечер,',
      'letsLearn': 'Начнем обучение сегодня..',
      'searchHint': 'Поиск курсов, наставников, навыков...',
      'streak': 'Серия',
      'featuredCourses': 'Популярные курсы',
      'topMentors': 'Лучшие преподаватели',
      'recommendedCourses': 'Рекомендации для вас',
      'continueLearning': 'Продолжить обучение',
      'resumeLesson': 'Продолжить',
      'liveNow': 'ПРЯМОЙ ЭФИР УЖЕ ИДЕТ',
      'joinLive': 'Войти в онлайн-класс',
      'seeAll': 'Смотреть все',
      'allCourses': 'Все курсы',
      'trading': 'Трейдинг',
      'tech': 'IT и ИИ',
      'design': 'Дизайн',
      'ecommerce': 'Электронная коммерция',
      'languages': 'Языки',
      'masterclass': 'Мастер-классы',
      'enrolled': 'Мои курсы',
      'score': 'Баллы',
      'certs': 'Сертификаты',
      'wallet': 'Баланс',
      'lessons': 'уроков',
      'free': 'Бесплатно',
      'communityTitle': 'Сообщество Safi и каналы Signal',
      'communitySub':
          'Общайтесь с преподавателями и сокурсниками в закрытых группах',
      'openCommunity': 'В сообщество',
      'noCoursesFound': 'В этой категории курсов не найдено.',
      'clearFilter': 'Сбросить фильтр',
      'exploreAll': 'Все курсы каталога',
      'liveCampus': 'Кампус',
      'viewClassHub': 'В класс',
    },
    'tr': {
      'greetingMorning': 'Günaydın,',
      'greetingAfternoon': 'Tünaydın,',
      'greetingEvening': 'İyi akşamlar,',
      'letsLearn': 'Bugünkü öğrenmeye başlayalım..',
      'searchHint': 'Kurs, eğitmen veya beceri ara...',
      'streak': 'Seri',
      'featuredCourses': 'Öne Çıkan Kurslar',
      'topMentors': 'En İyi Eğitmenler',
      'recommendedCourses': 'Sizin İçin Önerilenler',
      'continueLearning': 'Öğrenmeye Devam Et',
      'resumeLesson': 'Devam Et',
      'liveNow': 'CANLI DERS YAYINDA',
      'joinLive': 'Canlı Derse Katıl',
      'seeAll': 'Tümünü gör',
      'allCourses': 'Tüm Kurslar',
      'trading': 'Trading',
      'tech': 'Yazılım & Yapay Zeka',
      'design': 'Tasarım',
      'ecommerce': 'E-Ticaret',
      'languages': 'Diller',
      'masterclass': 'Ustalık Sınıfı',
      'enrolled': 'Kayıtlı',
      'score': 'Puan',
      'certs': 'Sertifikalar',
      'wallet': 'Cüzdan',
      'lessons': 'Ders',
      'free': 'Ücretsiz',
      'communityTitle': 'Safi Öğrenci Topluluğu ve Signal',
      'communitySub':
          'Eğitmenler ve öğrencilerle şifreli Signal gruplarında buluşun',
      'openCommunity': 'Topluluğa Katıl',
      'noCoursesFound': 'Bu kategoride kurs bulunamadı.',
      'clearFilter': 'Filtreyi Temizle',
      'exploreAll': 'Tüm Kursları Keşfet',
      'liveCampus': 'Canlı Kampüs',
      'viewClassHub': 'Sınıfa Git',
    },
    'de': {
      'greetingMorning': 'Guten Morgen,',
      'greetingAfternoon': 'Guten Tag,',
      'greetingEvening': 'Guten Abend,',
      'letsLearn': 'Lass uns heute mit dem Lernen beginnen..',
      'searchHint': 'Kurse, Dozenten, Skills suchen...',
      'streak': 'Serie',
      'featuredCourses': 'Empfohlene Kurse',
      'topMentors': 'Top-Dozenten',
      'recommendedCourses': 'Für Sie empfohlen',
      'continueLearning': 'Weiterlernen',
      'resumeLesson': 'Fortsetzen',
      'liveNow': 'LIVE-VORLESUNG LÄUFT JETZT',
      'joinLive': 'Live-Klasse beitreten',
      'seeAll': 'Alle ansehen',
      'allCourses': 'Alle Kurse',
      'trading': 'Trading',
      'tech': 'Coding & KI',
      'design': 'Design',
      'ecommerce': 'E-Commerce',
      'languages': 'Sprachen',
      'masterclass': 'Meisterklasse',
      'enrolled': 'Eingeschrieben',
      'score': 'Punkte',
      'certs': 'Zertifikate',
      'wallet': 'Guthaben',
      'lessons': 'Lektionen',
      'free': 'Kostenlos',
      'communityTitle': 'Safi Community & Signal-Gruppen',
      'communitySub': 'Vernetzen Sie sich mit Dozenten und Studierenden',
      'openCommunity': 'Zur Community',
      'noCoursesFound': 'Keine Kurse in dieser Kategorie gefunden.',
      'clearFilter': 'Filter zurücksetzen',
      'exploreAll': 'Alle Kurse entdecken',
      'liveCampus': 'Live-Campus',
      'viewClassHub': 'Klassenzimmer',
    },
    'fr': {
      'greetingMorning': 'Bonjour,',
      'greetingAfternoon': 'Bon après-midi,',
      'greetingEvening': 'Bonsoir,',
      'letsLearn': 'Commençons à apprendre aujourd’hui..',
      'searchHint': 'Rechercher des cours, professeurs, compétences...',
      'streak': 'Série',
      'featuredCourses': 'Formations Vedettes',
      'topMentors': 'Meilleurs Formateurs',
      'recommendedCourses': 'Recommandé pour vous',
      'continueLearning': 'Reprendre l’apprentissage',
      'resumeLesson': 'Continuer',
      'liveNow': 'SESSION EN DIRECT EN COURS',
      'joinLive': 'Rejoindre le direct',
      'seeAll': 'Voir tout',
      'allCourses': 'Tous les cours',
      'trading': 'Trading',
      'tech': 'Code & IA',
      'design': 'Design',
      'ecommerce': 'E-Commerce',
      'languages': 'Langues',
      'masterclass': 'Masterclass',
      'enrolled': 'Inscrit',
      'score': 'Score',
      'certs': 'Certificats',
      'wallet': 'Portefeuille',
      'lessons': 'Leçons',
      'free': 'Gratuit',
      'communityTitle': 'Communauté Safi & Groupes Signal',
      'communitySub': 'Échangez avec plus de 1200 étudiants et professeurs',
      'openCommunity': 'Rejoindre',
      'noCoursesFound': 'Aucun cours dans cette catégorie.',
      'clearFilter': 'Effacer le filtre',
      'exploreAll': 'Découvrir tous les cours',
      'liveCampus': 'Campus Direct',
      'viewClassHub': 'Voir la classe',
    },
    'ar': {
      'greetingMorning': 'صباح الخير،',
      'greetingAfternoon': 'مساء الخير،',
      'greetingEvening': 'مساء النور،',
      'letsLearn': 'لنبدأ رحلة التعلّم اليوم بنشاط..',
      'searchHint': 'ابحث عن الدورات، الأساتذة، المهارات...',
      'streak': 'أيام متتالية',
      'featuredCourses': 'الدورات المميزة',
      'topMentors': 'نخبة الأساتذة',
      'recommendedCourses': 'موصى به لك',
      'continueLearning': 'متابعة التعلّم',
      'resumeLesson': 'استكمال',
      'liveNow': 'محاضرة بث مباشر جارية الآن',
      'joinLive': 'الانضمام للمحاضرة المباشرة',
      'seeAll': 'عرض الكل',
      'allCourses': 'جميع الدورات',
      'trading': 'التداول والعملات',
      'tech': 'البرمجة والذكاء الاصطناعي',
      'design': 'التصميم والواجهات',
      'ecommerce': 'التجارة الإلكترونية',
      'languages': 'اللغات',
      'masterclass': 'الماستر كلاس',
      'enrolled': 'دوراتي',
      'score': 'مجموع النقاط',
      'certs': 'الشهادات',
      'wallet': 'المحفظة',
      'lessons': 'درس',
      'free': 'مجاناً',
      'communityTitle': 'مجتمع صافي الدراسي ومجموعات سيجنال',
      'communitySub': 'تواصل مع أكثر من ۱,۲۰۰ طالب ومحاضر في قنوات مشفرة',
      'openCommunity': 'الانضمام للمجتمع',
      'noCoursesFound': 'لم يتم العثور على دورات في هذا القسم.',
      'clearFilter': 'إلغاء التصفية',
      'exploreAll': 'استكشاف جميع الدورات',
      'liveCampus': 'الحرم المباشر',
      'viewClassHub': 'الفصل الدراسي',
    },
    'ur': {
      'greetingMorning': 'صبح بخیر،',
      'greetingAfternoon': 'دوپہر بخیر،',
      'greetingEvening': 'شب بخیر،',
      'letsLearn': 'آئیے آج سے نیا سفر شروع کریں..',
      'searchHint': 'کورسز، اساتذہ یا مہارتیں تلاش کریں...',
      'streak': 'سلسلہ',
      'featuredCourses': 'نمایاں کورسز',
      'topMentors': 'بہترین اساتذہ',
      'recommendedCourses': 'آپ کے لیے تجویز کردہ',
      'continueLearning': 'تعلیم جاری رکھیں',
      'resumeLesson': 'جاری رکھیں',
      'liveNow': 'لائیو کلاس فی الوقت جاری ہے',
      'joinLive': 'لائیو کلاس میں شامل ہوں',
      'seeAll': 'سب دیکھیں',
      'allCourses': 'تمام کورسز',
      'trading': 'ٹریڈنگ اور کرپٹو',
      'tech': 'کوڈنگ اور AI',
      'design': 'ڈیزائننگ',
      'ecommerce': 'ای کامرس',
      'languages': 'زبانیں',
      'masterclass': 'ماسٹر کلاس',
      'enrolled': 'داخلہ شدہ',
      'score': 'اسکور',
      'certs': 'اسناد',
      'wallet': 'والیٹ',
      'lessons': 'اسباق',
      'free': 'مفت',
      'communityTitle': 'صافی اسٹڈی کمیونٹی اور سگنل گروپس',
      'communitySub': 'طلباء اور اساتذہ کے ساتھ محفوظ چینلز میں جڑیں',
      'openCommunity': 'کمیونٹی میں شامل ہوں',
      'noCoursesFound': 'اس کیٹیگری میں کوئی کورس نہیں ملا۔',
      'clearFilter': 'فلٹر صاف کریں',
      'exploreAll': 'تمام کورسز دریافت کریں',
      'liveCampus': 'لائیو کیمپس',
      'viewClassHub': 'کلاس روم',
    },
    'es': {
      'greetingMorning': 'Buenos días,',
      'greetingAfternoon': 'Buenas tardes,',
      'greetingEvening': 'Buenas noches,',
      'letsLearn': 'Comencemos a aprender hoy..',
      'searchHint': 'Buscar cursos, profesores, habilidades...',
      'streak': 'Racha',
      'featuredCourses': 'Cursos Destacados',
      'topMentors': 'Mejores Profesores',
      'recommendedCourses': 'Recomendado para ti',
      'continueLearning': 'Continuar Aprendiendo',
      'resumeLesson': 'Reanudar',
      'liveNow': 'CLASE EN VIVO EN EMISIÓN',
      'joinLive': 'Unirse a la Clase en Vivo',
      'seeAll': 'Ver todos',
      'allCourses': 'Todos los Cursos',
      'trading': 'Trading',
      'tech': 'Programación e IA',
      'design': 'Diseño',
      'ecommerce': 'Comercio Electrónico',
      'languages': 'Idiomas',
      'masterclass': 'Clases Magistrales',
      'enrolled': 'Inscritos',
      'score': 'Puntos',
      'certs': 'Certificados',
      'wallet': 'Billetera',
      'lessons': 'Lecciones',
      'free': 'Gratis',
      'communityTitle': 'Comunidad Safi y Grupos de Signal',
      'communitySub': 'Conéctate con más de 1.200 estudiantes y profesores',
      'openCommunity': 'Unirse',
      'noCoursesFound': 'No se encontraron cursos en esta categoría.',
      'clearFilter': 'Borrar filtro',
      'exploreAll': 'Explorar todos los cursos',
      'liveCampus': 'Campus Vivo',
      'viewClassHub': 'Ver Clase',
    },
    'zh': {
      'greetingMorning': '早上好，',
      'greetingAfternoon': '下午好，',
      'greetingEvening': '晚上好，',
      'letsLearn': '开启今天的精彩学习之旅..',
      'searchHint': '搜索精品课程、名师、前沿技能...',
      'streak': '连胜天数',
      'featuredCourses': '精选大师课',
      'topMentors': '特聘资深教员',
      'recommendedCourses': '个性化推荐',
      'continueLearning': '继续学习',
      'resumeLesson': '继续播放',
      'liveNow': '直播课程正在进行中',
      'joinLive': '立即进入直播会议室',
      'seeAll': '查看全部',
      'allCourses': '全部课程',
      'trading': '交易与加密',
      'tech': '编程与AI',
      'design': 'UI/UX设计',
      'ecommerce': '跨境电商',
      'languages': '外语学习',
      'masterclass': '顶级大师课',
      'enrolled': '已选课程',
      'score': '学习积分',
      'certs': '结业证书',
      'wallet': '钱包余额',
      'lessons': '节课',
      'free': '免费',
      'communityTitle': 'Safi 学术社群与 Signal 频道',
      'communitySub': '与1,200多位同窗和名师在加密频道中深度交流',
      'openCommunity': '进入社群',
      'noCoursesFound': '该分类下暂无课程。',
      'clearFilter': '清除筛选',
      'exploreAll': '浏览全部课程',
      'liveCampus': '直播校园',
      'viewClassHub': '班级中心',
    },
    'hi': {
      'greetingMorning': 'शुभ प्रभात,',
      'greetingAfternoon': 'शुभ दोपहर,',
      'greetingEvening': 'शुभ संध्या,',
      'letsLearn': 'आइए आज का सीखना शुरू करें..',
      'searchHint': 'कोर्स, शिक्षक, कौशल खोजें...',
      'streak': 'स्ट्रीक',
      'featuredCourses': 'विशेष पाठ्यक्रम',
      'topMentors': 'शीर्ष शिक्षक',
      'recommendedCourses': 'आपके लिए अनुशंसित',
      'continueLearning': 'सीखना जारी रखें',
      'resumeLesson': 'आगे बढ़ें',
      'liveNow': 'लाइव कक्षा अभी चल रही है',
      'joinLive': 'लाइव क्लास से जुड़ें',
      'seeAll': 'सभी देखें',
      'allCourses': 'सभी कोर्स',
      'trading': 'ट्रेडिंग',
      'tech': 'कोडिंग और AI',
      'design': 'डिजाइन',
      'ecommerce': 'ई-कॉमर्स',
      'languages': 'भाषाएं',
      'masterclass': 'मास्टरक्लास',
      'enrolled': 'नामांकित',
      'score': 'स्कोर',
      'certs': 'प्रमाणपत्र',
      'wallet': 'वॉलेट',
      'lessons': 'पाठ',
      'free': 'नि:शुल्क',
      'communityTitle': 'सफी कम्युनिटी और सिग्नल ग्रुप्स',
      'communitySub': 'सुरक्षित चैनलों में सहपाठियों और शिक्षकों से जुड़ें',
      'openCommunity': 'कम्युनिटी में शामिल हों',
      'noCoursesFound': 'इस श्रेणी में कोई कोर्स नहीं मिला।',
      'clearFilter': 'फ़िल्टर हटाएं',
      'exploreAll': 'सभी पाठ्यक्रम खोजें',
      'liveCampus': 'लाइव कैंपस',
      'viewClassHub': 'कक्षा केंद्र',
    },
    'it': {
      'greetingMorning': 'Buongiorno,',
      'greetingAfternoon': 'Buon pomeriggio,',
      'greetingEvening': 'Buonasera,',
      'letsLearn': 'Iniziamo a studiare oggi..',
      'searchHint': 'Cerca corsi, docenti, competenze...',
      'streak': 'Serie',
      'featuredCourses': 'Corsi in Evidenza',
      'topMentors': 'Migliori Docenti',
      'recommendedCourses': 'Consigliati per te',
      'continueLearning': 'Continua ad imparare',
      'resumeLesson': 'Riprendi',
      'liveNow': 'LEZIONE DAL VIVO IN CORSO',
      'joinLive': 'Partecipa alla lezione',
      'seeAll': 'Vedi tutti',
      'allCourses': 'Tutti i Corsi',
      'trading': 'Trading',
      'tech': 'Programmazione & IA',
      'design': 'Design',
      'ecommerce': 'E-Commerce',
      'languages': 'Lingue',
      'masterclass': 'Masterclass',
      'enrolled': 'Iscritti',
      'score': 'Punteggio',
      'certs': 'Certificati',
      'wallet': 'Saldo',
      'lessons': 'Lezioni',
      'free': 'Gratis',
      'communityTitle': 'Community Safi & Gruppi Signal',
      'communitySub': 'Connettiti con oltre 1.200 studenti e docenti',
      'openCommunity': 'Unisciti',
      'noCoursesFound': 'Nessun corso in questa categoria.',
      'clearFilter': 'Rimuovi filtro',
      'exploreAll': 'Esplora tutti i corsi',
      'liveCampus': 'Campus Live',
      'viewClassHub': 'Classe',
    },
    'pt': {
      'greetingMorning': 'Bom dia,',
      'greetingAfternoon': 'Boa tarde,',
      'greetingEvening': 'Boa noite,',
      'letsLearn': 'Vamos começar a aprender hoje..',
      'searchHint': 'Buscar cursos, professores, habilidades...',
      'streak': 'Sequência',
      'featuredCourses': 'Cursos em Destaque',
      'topMentors': 'Melhores Professores',
      'recommendedCourses': 'Recomendado para você',
      'continueLearning': 'Continuar Estudando',
      'resumeLesson': 'Retomar',
      'liveNow': 'AULA AO VIVO EM ANDAMENTO',
      'joinLive': 'Entrar na Aula Ao Vivo',
      'seeAll': 'Ver todos',
      'allCourses': 'Todos os Cursos',
      'trading': 'Trading',
      'tech': 'Programação & IA',
      'design': 'Design',
      'ecommerce': 'E-Commerce',
      'languages': 'Idiomas',
      'masterclass': 'Masterclass',
      'enrolled': 'Matriculados',
      'score': 'Pontos',
      'certs': 'Certificados',
      'wallet': 'Carteira',
      'lessons': 'Aulas',
      'free': 'Grátis',
      'communityTitle': 'Comunidade Safi & Grupos Signal',
      'communitySub': 'Conecte-se com mais de 1.200 alunos e professores',
      'openCommunity': 'Entrar na Comunidade',
      'noCoursesFound': 'Nenhum curso nesta categoria.',
      'clearFilter': 'Limpar filtro',
      'exploreAll': 'Explorar todos os cursos',
      'liveCampus': 'Campus Ao Vivo',
      'viewClassHub': 'Ver Turma',
    },
    'ja': {
      'greetingMorning': 'おはようございます、',
      'greetingAfternoon': 'こんにちは、',
      'greetingEvening': 'こんばんは、',
      'letsLearn': '今日も楽しく学習を始めましょう..',
      'searchHint': '講座、講師、スキルを検索...',
      'streak': '連続日数',
      'featuredCourses': '注目のマスター講座',
      'topMentors': '専任教員・講師陣',
      'recommendedCourses': 'あなたへのおすすめ',
      'continueLearning': '学習を再開する',
      'resumeLesson': '続きから再生',
      'liveNow': 'ライブ講義が現在進行中です',
      'joinLive': 'ライブ授業に参加する',
      'seeAll': 'すべて見る',
      'allCourses': '全講座',
      'trading': '投資・暗号資産',
      'tech': 'プログラミング＆AI',
      'design': 'デザイン＆UI/UX',
      'ecommerce': 'Eコマース',
      'languages': '外国語',
      'masterclass': '特別講義',
      'enrolled': '受講中',
      'score': 'スコア',
      'certs': '修了証',
      'wallet': '残高',
      'lessons': 'レッスン',
      'free': '無料',
      'communityTitle': 'Safi 学習コミュニティ＆Signal',
      'communitySub': '1,200人以上の仲間や講師と安全に対話できます',
      'openCommunity': 'コミュニティに参加',
      'noCoursesFound': 'このカテゴリには講座がありません。',
      'clearFilter': '条件をクリア',
      'exploreAll': 'すべての講座を見る',
      'liveCampus': 'ライブ校舎',
      'viewClassHub': '教室を見る',
    },
    'ko': {
      'greetingMorning': '좋은 아침입니다,',
      'greetingAfternoon': '좋은 오후입니다,',
      'greetingEvening': '좋은 저녁입니다,',
      'letsLearn': '오늘의 학습을 시작해 볼까요..',
      'searchHint': '강좌, 강사, 스킬 검색...',
      'streak': '연속 출석',
      'featuredCourses': '추천 마스터 강좌',
      'topMentors': '인기 전문 강사진',
      'recommendedCourses': '맞춤 추천 강좌',
      'continueLearning': '이어서 학습하기',
      'resumeLesson': '이어보기',
      'liveNow': '실시간 라이브 수업 진행 중',
      'joinLive': '실시간 수업 참여하기',
      'seeAll': '전체보기',
      'allCourses': '전체 강좌',
      'trading': '트레이딩',
      'tech': '코딩 & AI',
      'design': '디자인',
      'ecommerce': '이커머스',
      'languages': '외국어',
      'masterclass': '마스터클래스',
      'enrolled': '수강 중',
      'score': '학습 점수',
      'certs': '수료증',
      'wallet': '지갑',
      'lessons': '강의',
      'free': '무료',
      'communityTitle': 'Safi 스터디 커뮤니티 & 시그널',
      'communitySub': '1,200명 이상의 수강생 및 강사진과 소통하세요',
      'openCommunity': '커뮤니티 입장',
      'noCoursesFound': '해당 카테고리에 강좌가 없습니다.',
      'clearFilter': '필터 초기화',
      'exploreAll': '모든 강좌 탐색',
      'liveCampus': '라이브 캠퍼스',
      'viewClassHub': '강의실 보기',
    },
    'nl': {
      'greetingMorning': 'Goedemorgen,',
      'greetingAfternoon': 'Goedemiddag,',
      'greetingEvening': 'Goedenavond,',
      'letsLearn': 'Laten we vandaag beginnen met leren..',
      'searchHint': 'Zoek cursussen, docenten, vaardigheden...',
      'streak': 'Reeks',
      'featuredCourses': 'Uitgelichte Cursussen',
      'topMentors': 'Topdocenten',
      'recommendedCourses': 'Aanbevolen voor jou',
      'continueLearning': 'Verder Leren',
      'resumeLesson': 'Hervatten',
      'liveNow': 'LIVE LES IS NU BEZIG',
      'joinLive': 'Deelnemen aan Live Les',
      'seeAll': 'Alles bekijken',
      'allCourses': 'Alle Cursussen',
      'trading': 'Trading',
      'tech': 'Programmeren & AI',
      'design': 'Design',
      'ecommerce': 'E-Commerce',
      'languages': 'Talen',
      'masterclass': 'Masterclass',
      'enrolled': 'Ingeschreven',
      'score': 'Score',
      'certs': 'Certificaten',
      'wallet': 'Portemonnee',
      'lessons': 'Lessen',
      'free': 'Gratis',
      'communityTitle': 'Safi Studie Community & Signal',
      'communitySub': 'Verbind met meer dan 1.200 studenten en docenten',
      'openCommunity': 'Naar Community',
      'noCoursesFound': 'Geen cursussen gevonden in deze categorie.',
      'clearFilter': 'Filter wissen',
      'exploreAll': 'Alle cursussen bekijken',
      'liveCampus': 'Live Campus',
      'viewClassHub': 'Klaslokaal',
    },
    'uz': {
      'greetingMorning': 'Xayrli tong,',
      'greetingAfternoon': 'Xayrli kun,',
      'greetingEvening': 'Xayrli kech,',
      'letsLearn': 'Bugungi ta’limni boshlaymiz..',
      'searchHint': 'Kurslar, ustozlar, ko‘nikmalarni qidirish...',
      'streak': 'Ketma-ketlik',
      'featuredCourses': 'Tavsiya etilgan kurslar',
      'topMentors': 'Yetakchi ustozlar',
      'recommendedCourses': 'Siz uchun tavsiyalar',
      'continueLearning': 'O‘rganishda davom eting',
      'resumeLesson': 'Davom etish',
      'liveNow': 'JONLI DARS HOZIR DAVOM ETMОQDA',
      'joinLive': 'Jonli darsga kirish',
      'seeAll': 'Barchasini ko‘rish',
      'allCourses': 'Barcha kurslar',
      'trading': 'Treyding',
      'tech': 'Dasturlash va AI',
      'design': 'Dizayn',
      'ecommerce': 'E-Tijorat',
      'languages': 'Tillar',
      'masterclass': 'Mahorat darslari',
      'enrolled': 'Mening kurslarim',
      'score': 'Ballar',
      'certs': 'Sertifikatlar',
      'wallet': 'Hamyon',
      'lessons': 'dars',
      'free': 'Bepul',
      'communityTitle': 'Safi Talabalar Jamiyati va Signal',
      'communitySub':
          '1,200 dan ortiq talabalar va ustozlar bilan muloqot qiling',
      'openCommunity': 'Jamiyatga qo‘shilish',
      'noCoursesFound': 'Ushbu toifada kurslar topilmadi.',
      'clearFilter': 'Filtrni tozalash',
      'exploreAll': 'Barcha kurslarni ko‘rish',
      'liveCampus': 'Jonli Kampus',
      'viewClassHub': 'Sinfga kirish',
    },
    'id': {
      'greetingMorning': 'Selamat pagi,',
      'greetingAfternoon': 'Selamat siang,',
      'greetingEvening': 'Selamat malam,',
      'letsLearn': 'Mari mulai belajar hari ini..',
      'searchHint': 'Cari kursus, mentor, keahlian...',
      'streak': 'Hari Beruntun',
      'featuredCourses': 'Kursus Unggulan',
      'topMentors': 'Mentor Terbaik',
      'recommendedCourses': 'Rekomendasi untuk Anda',
      'continueLearning': 'Lanjutkan Belajar',
      'resumeLesson': 'Lanjutkan',
      'liveNow': 'KULIAH LANGSUNG SEDANG BERLANGSUNG',
      'joinLive': 'Masuk Ruang Kelas Langsung',
      'seeAll': 'Lihat semua',
      'allCourses': 'Semua Kursus',
      'trading': 'Trading',
      'tech': 'Pemrograman & AI',
      'design': 'Desain',
      'ecommerce': 'E-Commerce',
      'languages': 'Bahasa',
      'masterclass': 'Masterclass',
      'enrolled': 'Terdaftar',
      'score': 'Skor',
      'certs': 'Sertifikat',
      'wallet': 'Dompet',
      'lessons': 'Pelajaran',
      'free': 'Gratis',
      'communityTitle': 'Komunitas Safi & Pusat Signal',
      'communitySub': 'Terhubung dengan 1.200+ siswa dan dosen pengampu',
      'openCommunity': 'Gabung Komunitas',
      'noCoursesFound': 'Tidak ada kursus dalam kategori ini.',
      'clearFilter': 'Hapus Filter',
      'exploreAll': 'Jelajahi Semua Kursus',
      'liveCampus': 'Kampus Langsung',
      'viewClassHub': 'Pusat Kelas',
    },
  };

  static String get(String langCode, String key) {
    final lang = _dict.containsKey(langCode) ? langCode : 'en';
    return _dict[lang]?[key] ?? _dict['en']?[key] ?? key;
  }
}

// ============================================================================
// 🌟 STUDENT OVERVIEW DASHBOARD SCREEN
// ============================================================================

class StudentOverviewScreen extends StatefulWidget {
  const StudentOverviewScreen({super.key});

  @override
  State<StudentOverviewScreen> createState() => _StudentOverviewScreenState();
}

class _StudentOverviewScreenState extends State<StudentOverviewScreen>
    with SingleTickerProviderStateMixin {
  final supabase = Supabase.instance.client;
  final TextEditingController _searchController = TextEditingController();

  bool _isLoading = true;
  String _selectedCategory = 'All Course';
  String _searchQuery = '';
  late final AnimationController _pulseController;

  final List<Map<String, dynamic>> _categoryItems = [
    {
      'id': 'All Course',
      'key': 'allCourses',
      'icon': Icons.auto_awesome_rounded,
    },
    {'id': 'Trading', 'key': 'trading', 'icon': Icons.trending_up_rounded},
    {'id': 'Coding', 'key': 'tech', 'icon': Icons.terminal_rounded},
    {'id': 'Design', 'key': 'design', 'icon': Icons.palette_rounded},
    {'id': 'E-Commerce', 'key': 'ecommerce', 'icon': Icons.storefront_rounded},
    {'id': 'Languages', 'key': 'languages', 'icon': Icons.translate_rounded},
    {
      'id': 'Masterclass',
      'key': 'masterclass',
      'icon': Icons.workspace_premium_rounded,
    },
  ];

  Map<String, dynamic> _student = {
    'first_name': 'Student',
    'last_name': '',
    'avatar': '',
    'email': '',
    'wallet': 0.0,
    'total_score': 0,
  };

  final Map<String, dynamic> _stats = {
    'enrolledCourses': 0,
    'certificates': 0,
    'dailyStreak': 0,
    'longestStreak': 0,
  };

  List<Map<String, dynamic>> _allCourses = [];
  List<Map<String, dynamic>> _topMentors = [];
  Map<String, dynamic>? _activeCourse;
  List<Map<String, dynamic>> _liveClasses = [];

  // Luxury Brand Tokens
  static const Color brandPrimary = Color(0xFF6C5CE7);
  static const Color cardSurface = Color(0xFFFFFFFF);
  static const Color surfaceWhite = Color(0xFFF8F9FE);
  static const Color textDark = Color(0xFF0F172A);
  static const Color textMuted = Color(0xFF64748B);
  static const Color cardBorder = Color(0xFFE2E8F0);
  static const Color crimsonLive = Color(0xFFEF4444);
  static const Color amberGold = Color(0xFFF59E0B);
  static const Color emeraldActive = Color(0xFF10B981);
  static const Color cyanVibrant = Color(0xFF06B6D4);

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..repeat(reverse: true);

    _fetchDashboardData();
  }

  @override
  void dispose() {
    _searchController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  Future<void> _fetchDashboardData() async {
    final user = supabase.auth.currentUser;
    final userId = user?.id;

    try {
      if (userId != null) {
        // 1. Profile Data
        final profile = await supabase
            .from('profiles')
            .select(
              'first_name, last_name, avatar_url, email, total_score, wallet_balance',
            )
            .eq('id', userId)
            .maybeSingle();

        if (profile != null) {
          _student = {
            'first_name': profile['first_name'] ?? 'Student',
            'last_name': profile['last_name'] ?? '',
            'avatar': profile['avatar_url'] ?? '',
            'email': profile['email'] ?? user?.email ?? '',
            'wallet': ((profile['wallet_balance'] ?? 0) as num).toDouble(),
            'total_score': profile['total_score'] ?? 0,
          };
        }

        // 2. Metrics (Enrollments, Certs, Streaks)
        final enrollmentsCount = await supabase
            .from('enrollments')
            .count(CountOption.exact)
            .eq('student_id', userId);

        final certsCount = await supabase
            .from('certificates')
            .count(CountOption.exact)
            .eq('student_id', userId);

        final streakData = await supabase
            .from('student_streaks')
            .select('current_streak, longest_streak')
            .eq('student_id', userId)
            .maybeSingle();

        _stats['enrolledCourses'] = enrollmentsCount;
        _stats['certificates'] = certsCount;
        _stats['dailyStreak'] = streakData?['current_streak'] ?? 0;
        _stats['longestStreak'] = streakData?['longest_streak'] ?? 0;

        // 3. Active Enrolled Course (Continue Learning)
        final latestEnrollment = await supabase
            .from('enrollments')
            .select(
              'course_id, progress_percentage, courses(id, title, thumbnail_url, instructor_name, category)',
            )
            .eq('student_id', userId)
            .order('enrolled_at', ascending: false)
            .limit(1)
            .maybeSingle();

        if (latestEnrollment != null && latestEnrollment['courses'] != null) {
          final c = latestEnrollment['courses'];
          final courseMap = c is List ? (c.isNotEmpty ? c[0] : null) : c;
          if (courseMap != null) {
            _activeCourse = {
              'course_id': courseMap['id'] ?? latestEnrollment['course_id'],
              'title': courseMap['title'] ?? 'Active Masterclass',
              'thumbnail': courseMap['thumbnail_url'] ?? '',
              'instructor': courseMap['instructor_name'] ?? '',
              'category': courseMap['category'] ?? 'Learning',
              'progress':
                  ((latestEnrollment['progress_percentage'] ?? 0) as num)
                      .toDouble(),
            };
          }
        }

        // 4. Enrolled Live Classes (Campus Sessions)
        final studentClasses = await supabase
            .from('class_students')
            .select('''
              class_group_id,
              class_groups(id, class_name, meeting_link, class_time, class_days, is_active, teacher:profiles!teacher_id(first_name, last_name, avatar_url))
            ''')
            .eq('student_id', userId);

        final List<Map<String, dynamic>> parsedClasses = [];
        for (var item in (studentClasses as List)) {
          if (item['class_groups'] != null) {
            final group = item['class_groups'];
            final teacherObj = group['teacher'];
            final teacherData = teacherObj is List
                ? (teacherObj.isNotEmpty ? teacherObj[0] : null)
                : teacherObj;
            final teacherName = teacherData != null
                ? '${teacherData['first_name'] ?? ''} ${teacherData['last_name'] ?? ''}'
                      .trim()
                : '';

            parsedClasses.add({
              'id': group['id'],
              'title': LanguageService.sanitizeEnglish(
                group['class_name']?.toString() ?? '',
                fallback: 'Live Campus Lecture',
              ),
              'time':
                  '${LanguageService.normalizeWeekdays(group['class_days']?.toString() ?? '')} • ${group['class_time'] ?? ''}',
              'meeting_link': group['meeting_link'] ?? '',
              'is_active': group['is_active'] ?? false,
              'teacher_name': LanguageService.sanitizeEnglish(
                teacherName,
                fallback: 'Faculty',
              ),
              'rawData': group,
            });
          }
        }
        _liveClasses = parsedClasses;
      }

      // 5. Courses from database
      final coursesRes = await supabase
          .from('courses')
          .select(
            'id, title, category, price, thumbnail_url, instructor_name, is_published, created_at',
          )
          .order('created_at', ascending: false)
          .limit(30);

      _allCourses = List<Map<String, dynamic>>.from(coursesRes as List);

      // 6. Top Mentors & Faculty (Strictly teachers ordered by total_score descending)
      final mentorsRes = await supabase
          .from('profiles')
          .select('id, first_name, last_name, avatar_url, role, total_score')
          .eq('role', 'teacher')
          .order('total_score', ascending: false)
          .limit(20);

      List<Map<String, dynamic>> loadedMentors = (mentorsRes as List)
          .map((m) => Map<String, dynamic>.from(m as Map))
          .where(
            (m) =>
                (m['role'] ?? '').toString().toLowerCase().trim() == 'teacher',
          )
          .toList();

      if (loadedMentors.isEmpty) {
        loadedMentors = [
          {
            'id': 'mentor-1',
            'first_name': 'Shaheen',
            'last_name': 'Safi',
            'role': 'teacher',
            'total_score': 8450,
            'avatar_url':
                'https://media.safiacademy.org/avatars/acc15e15-73e9-4785-abf5-be8beec2581f-1789939717165.jpg',
          },
          {
            'id': 'mentor-2',
            'first_name': 'Mujtaba',
            'last_name': 'Rahmani',
            'role': 'teacher',
            'total_score': 6200,
            'avatar_url':
                'https://enpuoypqpklndnnhndax.supabase.co/storage/v1/object/public/avatars/1804b92a-c698-4df1-b95e-25341e235541-0.08011052566521226.jpeg',
          },
          {
            'id': 'mentor-3',
            'first_name': 'Mudassir',
            'last_name': 'Moradi',
            'role': 'teacher',
            'total_score': 5400,
            'avatar_url':
                'https://enpuoypqpklndnnhndax.supabase.co/storage/v1/object/public/avatars/028df7fd-c3b4-4e24-b2b7-3ecef3013475-0.8256973179050824.jpeg',
          },
          {
            'id': 'mentor-4',
            'first_name': 'Obaidullah',
            'last_name': 'Hamidi',
            'role': 'teacher',
            'total_score': 4800,
            'avatar_url':
                'https://media.safiacademy.org/avatars/88445346-a87a-4937-b49d-717e34132c6f-1788689645436.jpg',
          },
        ];
      }
      _topMentors = loadedMentors;

      if (mounted) {
        setState(() => _isLoading = false);
      }
    } catch (e) {
      debugPrint('Dashboard load error: $e');
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _openMeetingLink(String link) async {
    if (link.trim().isEmpty) return;
    try {
      final uri = Uri.parse(link.trim());
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      } else {
        await launchUrl(uri);
      }
    } catch (e) {
      debugPrint('Meeting launch error: $e');
    }
  }

  List<Map<String, dynamic>> _getFilteredCourses() {
    final query = _searchQuery.trim().toLowerCase();
    return _allCourses.where((c) {
      final title = (c['title'] ?? '').toString().toLowerCase();
      final cat = (c['category'] ?? '').toString().toLowerCase();
      final instructor = (c['instructor_name'] ?? '').toString().toLowerCase();

      final matchesQuery =
          query.isEmpty ||
          title.contains(query) ||
          cat.contains(query) ||
          instructor.contains(query);

      final matchesCategory =
          _selectedCategory == 'All Course' ||
          cat.contains(_selectedCategory.toLowerCase()) ||
          title.contains(_selectedCategory.toLowerCase());

      return matchesQuery && matchesCategory;
    }).toList();
  }

  String _getTimeGreeting(String lang) {
    final hour = DateTime.now().hour;
    if (hour >= 5 && hour < 12) {
      return _OverviewStrings.get(lang, 'greetingMorning');
    } else if (hour >= 12 && hour < 18) {
      return _OverviewStrings.get(lang, 'greetingAfternoon');
    } else {
      return _OverviewStrings.get(lang, 'greetingEvening');
    }
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<Locale>(
      valueListenable: LanguageService.instance.localeNotifier,
      builder: (context, currentLocale, _) {
        final lang = currentLocale.languageCode;
        final isRtl = LanguageService.isRtl(lang);
        final filteredCourses = _getFilteredCourses();

        // Check if there are active live sessions
        final activeLiveList = _liveClasses
            .where((c) => c['is_active'] == true)
            .toList();
        final heroLive = activeLiveList.isNotEmpty
            ? activeLiveList.first
            : null;
        final screenWidth = MediaQuery.of(context).size.width;
        final isTablet = screenWidth >= 800;

        return Directionality(
          textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
          child: Scaffold(
            backgroundColor: surfaceWhite,
            body: _isLoading
                ? const Center(
                    child: CircularProgressIndicator(
                      color: brandPrimary,
                      strokeWidth: 2.5,
                    ),
                  )
                : RefreshIndicator(
                    color: brandPrimary,
                    backgroundColor: Colors.white,
                    onRefresh: _fetchDashboardData,
                    child: SingleChildScrollView(
                      physics: const AlwaysScrollableScrollPhysics(
                        parent: BouncingScrollPhysics(),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // ==========================================
                          // 👑 1. MAJESTIC CURVED AMBIENT HEADER
                          // ==========================================
                          _buildCurvedHeader(context, lang, isRtl),

                          const SizedBox(height: 16),

                          // ==========================================
                          // ⚡ 2. HORIZONTAL CATEGORY CHIPS WITH ICONS
                          // ==========================================
                          _buildCategoryChipsRow(lang, isRtl),

                          const SizedBox(height: 20),

                          Center(
                            child: ConstrainedBox(
                              constraints: const BoxConstraints(maxWidth: 1200),
                              child: isTablet
                                  ? Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        // Left Main Workspace (flex: 7)
                                        Expanded(
                                          flex: 7,
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              if (heroLive != null) ...[
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.symmetric(
                                                        horizontal: 16,
                                                      ),
                                                  child: _buildLiveBeaconCard(
                                                    heroLive,
                                                    lang,
                                                    isRtl,
                                                  ),
                                                ),
                                                const SizedBox(height: 18),
                                              ],
                                              if (_activeCourse != null &&
                                                  _searchQuery.isEmpty) ...[
                                                _buildContinueLearningCard(
                                                  lang,
                                                  isRtl,
                                                ),
                                                const SizedBox(height: 22),
                                              ],
                                              _buildSectionHeader(
                                                title: _OverviewStrings.get(
                                                  lang,
                                                  'featuredCourses',
                                                ),
                                                actionText:
                                                    _OverviewStrings.get(
                                                      lang,
                                                      'seeAll',
                                                    ),
                                                onAction: () {
                                                  Navigator.push(
                                                    context,
                                                    MaterialPageRoute(
                                                      builder: (_) =>
                                                          const StudentCoursesScreen(),
                                                    ),
                                                  );
                                                },
                                              ),
                                              const SizedBox(height: 10),
                                              _buildFeaturedCarousel(
                                                filteredCourses,
                                                lang,
                                                isRtl,
                                              ),
                                              const SizedBox(height: 26),
                                              _buildSectionHeader(
                                                title: _OverviewStrings.get(
                                                  lang,
                                                  'recommendedCourses',
                                                ),
                                                actionText:
                                                    _OverviewStrings.get(
                                                      lang,
                                                      'seeAll',
                                                    ),
                                                onAction: () {
                                                  Navigator.push(
                                                    context,
                                                    MaterialPageRoute(
                                                      builder: (_) =>
                                                          const StudentCoursesScreen(),
                                                    ),
                                                  );
                                                },
                                              ),
                                              const SizedBox(height: 12),
                                              _buildRecommendedList(
                                                filteredCourses,
                                                lang,
                                                isRtl,
                                              ),
                                            ],
                                          ),
                                        ),
                                        const SizedBox(width: 16),
                                        // Right Auxiliary Dashboard (flex: 5)
                                        Expanded(
                                          flex: 5,
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                      horizontal: 16,
                                                    ),
                                                child:
                                                    _buildPerformanceMetricsGrid(
                                                      lang,
                                                      isRtl,
                                                    ),
                                              ),
                                              const SizedBox(height: 24),
                                              Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                      horizontal: 16,
                                                    ),
                                                child: _buildCommunityHubBanner(
                                                  lang,
                                                  isRtl,
                                                ),
                                              ),
                                              const SizedBox(height: 26),
                                              _buildSectionHeader(
                                                title: _OverviewStrings.get(
                                                  lang,
                                                  'topMentors',
                                                ),
                                                actionText:
                                                    _OverviewStrings.get(
                                                      lang,
                                                      'seeAll',
                                                    ),
                                                onAction: () {
                                                  Navigator.push(
                                                    context,
                                                    MaterialPageRoute(
                                                      builder: (_) =>
                                                          const StudentCoursesScreen(),
                                                    ),
                                                  );
                                                },
                                              ),
                                              const SizedBox(height: 10),
                                              _buildTopMentorsStoryRow(
                                                lang,
                                                isRtl,
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    )
                                  : Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        // ==========================================
                                        // 🔴 ACTIVE LIVE BROADCAST BEACON (IF LIVE)
                                        // ==========================================
                                        if (heroLive != null) ...[
                                          Padding(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 16,
                                            ),
                                            child: _buildLiveBeaconCard(
                                              heroLive,
                                              lang,
                                              isRtl,
                                            ),
                                          ),
                                          const SizedBox(height: 18),
                                        ],

                                        // ==========================================
                                        // 🚀 CONTINUE LEARNING (IN-PROGRESS HUB)
                                        // ==========================================
                                        if (_activeCourse != null &&
                                            _searchQuery.isEmpty) ...[
                                          _buildContinueLearningCard(
                                            lang,
                                            isRtl,
                                          ),
                                          const SizedBox(height: 22),
                                        ],

                                        // ==========================================
                                        // 🏆 FEATURED MASTERCLASSES CAROUSEL
                                        // ==========================================
                                        _buildSectionHeader(
                                          title: _OverviewStrings.get(
                                            lang,
                                            'featuredCourses',
                                          ),
                                          actionText: _OverviewStrings.get(
                                            lang,
                                            'seeAll',
                                          ),
                                          onAction: () {
                                            Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                builder: (_) =>
                                                    const StudentCoursesScreen(),
                                              ),
                                            );
                                          },
                                        ),
                                        const SizedBox(height: 10),
                                        _buildFeaturedCarousel(
                                          filteredCourses,
                                          lang,
                                          isRtl,
                                        ),

                                        const SizedBox(height: 26),

                                        // ==========================================
                                        // 👨‍🏫 TOP FACULTY MENTORS (STORY CIRCLES)
                                        // ==========================================
                                        _buildSectionHeader(
                                          title: _OverviewStrings.get(
                                            lang,
                                            'topMentors',
                                          ),
                                          actionText: _OverviewStrings.get(
                                            lang,
                                            'seeAll',
                                          ),
                                          onAction: () {
                                            Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                builder: (_) =>
                                                    const StudentCoursesScreen(),
                                              ),
                                            );
                                          },
                                        ),
                                        const SizedBox(height: 10),
                                        _buildTopMentorsStoryRow(lang, isRtl),

                                        const SizedBox(height: 24),

                                        // ==========================================
                                        // 💬 SAFI STUDY COMMUNITY & SIGNAL HUB BANNER
                                        // ==========================================
                                        Padding(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 16,
                                          ),
                                          child: _buildCommunityHubBanner(
                                            lang,
                                            isRtl,
                                          ),
                                        ),

                                        const SizedBox(height: 26),

                                        // ==========================================
                                        // 📊 PERFORMANCE & LEARNING METRICS GRID
                                        // ==========================================
                                        Padding(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 16,
                                          ),
                                          child: _buildPerformanceMetricsGrid(
                                            lang,
                                            isRtl,
                                          ),
                                        ),

                                        const SizedBox(height: 26),

                                        // ==========================================
                                        // 🌟 RECOMMENDED FOR YOU COURSES LIST
                                        // ==========================================
                                        _buildSectionHeader(
                                          title: _OverviewStrings.get(
                                            lang,
                                            'recommendedCourses',
                                          ),
                                          actionText: _OverviewStrings.get(
                                            lang,
                                            'seeAll',
                                          ),
                                          onAction: () {
                                            Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                builder: (_) =>
                                                    const StudentCoursesScreen(),
                                              ),
                                            );
                                          },
                                        ),
                                        const SizedBox(height: 12),
                                        _buildRecommendedList(
                                          filteredCourses,
                                          lang,
                                          isRtl,
                                        ),
                                      ],
                                    ),
                            ),
                          ),

                          const SizedBox(
                            height: 110,
                          ), // Bottom padding for dock
                        ],
                      ),
                    ),
                  ),
          ),
        );
      },
    );
  }

  // ============================================================================
  // 💎 1. CURVED ROYAL HEADER WITH GREETING, STREAK & FLOATING SEARCH
  // ============================================================================

  Widget _buildCurvedHeader(BuildContext context, String lang, bool isRtl) {
    final firstName = _student['first_name']?.toString() ?? 'Student';
    final avatar = _student['avatar']?.toString() ?? '';
    final streak = _stats['dailyStreak'] ?? 0;
    final greeting = _getTimeGreeting(lang);

    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF4834D4), Color(0xFF6C5CE7), Color(0xFF8B5CF6)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(36),
          bottomRight: Radius.circular(36),
        ),
        boxShadow: [
          BoxShadow(
            color: Color(0x3D6C5CE7),
            blurRadius: 28,
            offset: Offset(0, 12),
          ),
        ],
      ),
      child: SafeArea(
        bottom: false,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1200),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 26),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Top Bar: User Profile, Greeting, Streak & Notifications
                  Row(
                    children: [
                      // User Avatar with VIP Border
                      GestureDetector(
                        onTap: () {
                          final userId = supabase.auth.currentUser?.id;
                          if (userId != null) {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    StudentProfileScreen(userId: userId),
                              ),
                            );
                          }
                        },
                        child: Container(
                          padding: const EdgeInsets.all(2.5),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.15),
                                blurRadius: 10,
                              ),
                            ],
                          ),
                          child: CircleAvatar(
                            radius: 22,
                            backgroundColor: const Color(0xFF5B4BC4),
                            backgroundImage: avatar.isNotEmpty
                                ? NetworkImage(avatar)
                                : null,
                            child: avatar.isEmpty
                                ? Text(
                                    firstName.isNotEmpty
                                        ? firstName[0].toUpperCase()
                                        : 'S',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                  )
                                : null,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),

                      // Greeting & Student Name
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '$greeting $firstName',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 17,
                                fontWeight: FontWeight.w900,
                                letterSpacing: -0.3,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 2),
                            Text(
                              _OverviewStrings.get(lang, 'letsLearn'),
                              style: TextStyle(
                                color: Colors.white.withValues(alpha: 0.8),
                                fontSize: 11.5,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),

                      // Streak Flame Pill
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.18),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.35),
                            width: 1,
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Text('🔥', style: TextStyle(fontSize: 13)),
                            const SizedBox(width: 4),
                            Text(
                              '$streak',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),

                      // Notification Bell with Badge
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  const StudentAnnouncementsScreen(),
                            ),
                          );
                        },
                        child: Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.18),
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color: Colors.white.withValues(alpha: 0.35),
                              width: 1,
                            ),
                          ),
                          child: const Icon(
                            Icons.notifications_outlined,
                            color: Colors.white,
                            size: 20,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // Floating Luxury Search Pill
                  Container(
                    height: 50,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(25),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.1),
                          blurRadius: 18,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        const SizedBox(width: 16),
                        const Icon(
                          Icons.search_rounded,
                          color: Color(0xFF6C5CE7),
                          size: 22,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: TextField(
                            controller: _searchController,
                            onChanged: (val) {
                              setState(() => _searchQuery = val.trim());
                            },
                            style: const TextStyle(
                              color: textDark,
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                            ),
                            decoration: InputDecoration(
                              hintText: _OverviewStrings.get(
                                lang,
                                'searchHint',
                              ),
                              hintStyle: const TextStyle(
                                color: textMuted,
                                fontSize: 12.5,
                                fontWeight: FontWeight.w500,
                              ),
                              border: InputBorder.none,
                              isDense: true,
                              contentPadding: EdgeInsets.zero,
                            ),
                          ),
                        ),
                        if (_searchQuery.isNotEmpty)
                          IconButton(
                            icon: const Icon(
                              Icons.close_rounded,
                              color: textMuted,
                              size: 18,
                            ),
                            onPressed: () {
                              _searchController.clear();
                              setState(() => _searchQuery = '');
                            },
                          ),
                        // Quick Filter Tune Icon
                        Padding(
                          padding: const EdgeInsets.only(right: 6, left: 6),
                          child: InkWell(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const StudentCoursesScreen(),
                                ),
                              );
                            },
                            borderRadius: BorderRadius.circular(18),
                            child: Container(
                              width: 38,
                              height: 38,
                              decoration: const BoxDecoration(
                                color: Color(0xFF6C5CE7),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.tune_rounded,
                                color: Colors.white,
                                size: 18,
                              ),
                            ),
                          ),
                        ),
                      ],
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

  // ============================================================================
  // 🔴 2. ACTIVE LIVE BROADCAST BEACON CARD
  // ============================================================================

  Widget _buildLiveBeaconCard(
    Map<String, dynamic> heroLive,
    String lang,
    bool isRtl,
  ) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            const Color(0xFF1E1B4B),
            const Color(0xFF3B0764),
            crimsonLive.withValues(alpha: 0.85),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: crimsonLive.withValues(alpha: 0.25),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              AnimatedBuilder(
                animation: _pulseController,
                builder: (context, _) {
                  return Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: crimsonLive,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: crimsonLive.withValues(
                            alpha: 0.4 + (_pulseController.value * 0.4),
                          ),
                          blurRadius: 10 + (_pulseController.value * 6),
                          spreadRadius: _pulseController.value * 2,
                        ),
                      ],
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
                        const SizedBox(width: 5),
                        const Text(
                          'LIVE',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 9,
                            fontWeight: FontWeight.w900,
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
                  _OverviewStrings.get(lang, 'liveNow'),
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            heroLive['title'] ?? 'Live Campus Session',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w900,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 4),
          Text(
            '${heroLive['teacher_name'] ?? 'Faculty'} • ${heroLive['time'] ?? ''}',
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 11,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: crimsonLive,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 11),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 0,
                  ),
                  onPressed: () =>
                      _openMeetingLink(heroLive['meeting_link'] ?? ''),
                  icon: const Icon(Icons.video_call_rounded, size: 18),
                  label: Text(
                    _OverviewStrings.get(lang, 'joinLive'),
                    style: const TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              OutlinedButton(
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.white,
                  side: BorderSide(
                    color: Colors.white.withValues(alpha: 0.35),
                    width: 1.2,
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 11,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const StudentLiveClassesScreen(),
                    ),
                  );
                },
                child: Text(
                  _OverviewStrings.get(lang, 'liveCampus'),
                  style: const TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ============================================================================
  // ⚡ 3. CATEGORY CHIPS SELECTOR WITH MICRO-ANIMATIONS
  // ============================================================================

  Widget _buildCategoryChipsRow(String lang, bool isRtl) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1200),
        child: SizedBox(
          height: 42,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            itemCount: _categoryItems.length,
            separatorBuilder: (_, _) => const SizedBox(width: 8),
            itemBuilder: (context, index) {
              final item = _categoryItems[index];
              final catId = item['id'] as String;
              final isSelected = _selectedCategory == catId;
              final label = _OverviewStrings.get(lang, item['key'] as String);
              final icon = item['icon'] as IconData;

              return GestureDetector(
                onTap: () {
                  HapticFeedback.lightImpact();
                  setState(() => _selectedCategory = catId);
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 220),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 15,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    gradient: isSelected
                        ? const LinearGradient(
                            colors: [Color(0xFF8B5CF6), brandPrimary],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          )
                        : null,
                    color: isSelected ? null : cardSurface,
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(
                      color: isSelected ? brandPrimary : cardBorder,
                      width: 1.2,
                    ),
                    boxShadow: isSelected
                        ? [
                            BoxShadow(
                              color: brandPrimary.withValues(alpha: 0.3),
                              blurRadius: 10,
                              offset: const Offset(0, 3),
                            ),
                          ]
                        : [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.02),
                              blurRadius: 4,
                              offset: const Offset(0, 1),
                            ),
                          ],
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        icon,
                        size: 15,
                        color: isSelected ? Colors.white : brandPrimary,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        label,
                        style: TextStyle(
                          color: isSelected ? Colors.white : textDark,
                          fontSize: 12,
                          fontWeight: isSelected
                              ? FontWeight.w900
                              : FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  // ============================================================================
  // 🚀 4. CONTINUE LEARNING (ACTIVE COURSE PROGRESS CARD)
  // ============================================================================

  Widget _buildContinueLearningCard(String lang, bool isRtl) {
    final title = _activeCourse!['title']?.toString() ?? 'Course Title';
    final instructor = _activeCourse!['instructor']?.toString() ?? '';
    final thumbnail = _activeCourse!['thumbnail']?.toString() ?? '';
    final progress = (_activeCourse!['progress'] as double?) ?? 0.0;
    final courseId = _activeCourse!['course_id'];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        decoration: BoxDecoration(
          color: cardSurface,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: brandPrimary.withValues(alpha: 0.25),
            width: 1.4,
          ),
          boxShadow: [
            BoxShadow(
              color: brandPrimary.withValues(alpha: 0.08),
              blurRadius: 18,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(24),
          child: InkWell(
            onTap: () {
              if (courseId != null) {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        StudentCourseDetailScreen(courseId: courseId),
                  ),
                );
              }
            },
            borderRadius: BorderRadius.circular(24),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      // Course Thumbnail Squircle
                      ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: Container(
                          width: 64,
                          height: 64,
                          color: surfaceWhite,
                          child: thumbnail.isNotEmpty
                              ? Image.network(
                                  thumbnail,
                                  fit: BoxFit.cover,
                                  errorBuilder: (_, _, _) =>
                                      _buildPlaceholderBox(),
                                )
                              : _buildPlaceholderBox(),
                        ),
                      ),
                      const SizedBox(width: 14),

                      // Title & Instructor
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 3,
                              ),
                              decoration: BoxDecoration(
                                color: brandPrimary.withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                _OverviewStrings.get(lang, 'continueLearning'),
                                style: const TextStyle(
                                  color: brandPrimary,
                                  fontSize: 9.5,
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                            ),
                            const SizedBox(height: 5),
                            Text(
                              title,
                              style: const TextStyle(
                                color: textDark,
                                fontSize: 14,
                                fontWeight: FontWeight.w900,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 2),
                            Text(
                              instructor.isNotEmpty
                                  ? instructor
                                  : 'Safi Academy Faculty',
                              style: const TextStyle(
                                color: textMuted,
                                fontSize: 11,
                                fontWeight: FontWeight.w500,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),

                      // Progress Percentage Pill
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: emeraldActive.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: emeraldActive.withValues(alpha: 0.3),
                            width: 1,
                          ),
                        ),
                        child: Text(
                          '${progress.toStringAsFixed(0)}%',
                          style: const TextStyle(
                            color: emeraldActive,
                            fontSize: 12,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),

                  // Progress Bar
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: SizedBox(
                      height: 7,
                      child: LinearProgressIndicator(
                        value: (progress / 100.0).clamp(0.0, 1.0),
                        backgroundColor: cardBorder,
                        valueColor: const AlwaysStoppedAnimation<Color>(
                          Color(0xFF6C5CE7),
                        ),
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

  // ============================================================================
  // 🏆 5. FEATURED MASTERCLASSES CAROUSEL
  // ============================================================================

  Widget _buildFeaturedCarousel(
    List<Map<String, dynamic>> courses,
    String lang,
    bool isRtl,
  ) {
    if (courses.isEmpty) {
      return Container(
        height: 160,
        margin: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: cardSurface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: cardBorder),
        ),
        alignment: Alignment.center,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.search_off_rounded, color: textMuted, size: 32),
            const SizedBox(height: 8),
            Text(
              _OverviewStrings.get(lang, 'noCoursesFound'),
              style: const TextStyle(
                color: textMuted,
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
          ],
        ),
      );
    }

    return SizedBox(
      height: 275,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: courses.length.clamp(0, 10),
        separatorBuilder: (_, _) => const SizedBox(width: 14),
        itemBuilder: (context, index) {
          final c = courses[index];
          final price = ((c['price'] ?? 0) as num).toDouble();
          final title = c['title']?.toString() ?? 'Course';
          final category = c['category']?.toString() ?? 'Academy';
          final thumb = c['thumbnail_url']?.toString() ?? '';
          final instructor = c['instructor_name']?.toString() ?? 'Faculty';
          final lessons = 24 + (index * 4);

          return _buildModernFeaturedCard(
            courseId: c['id'],
            title: title,
            category: category,
            thumbnailUrl: thumb,
            instructorName: instructor,
            lessonsCount: lessons,
            price: price,
            lang: lang,
          );
        },
      ),
    );
  }

  Widget _buildModernFeaturedCard({
    required dynamic courseId,
    required String title,
    required String category,
    required String thumbnailUrl,
    required String instructorName,
    required int lessonsCount,
    required double price,
    required String lang,
  }) {
    return Container(
      width: 250,
      decoration: BoxDecoration(
        color: cardSurface,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: cardBorder, width: 1.2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.035),
            blurRadius: 14,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(22),
        child: InkWell(
          onTap: () {
            if (courseId != null) {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => StudentCourseDetailScreen(courseId: courseId),
                ),
              );
            }
          },
          borderRadius: BorderRadius.circular(22),
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Thumbnail with Category Tag & Rating
                ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Stack(
                    children: [
                      Container(
                        height: 125,
                        width: double.infinity,
                        color: surfaceWhite,
                        child: thumbnailUrl.isNotEmpty
                            ? Image.network(
                                thumbnailUrl,
                                fit: BoxFit.cover,
                                errorBuilder: (_, _, _) =>
                                    _buildPlaceholderBox(),
                              )
                            : _buildPlaceholderBox(),
                      ),
                      Positioned(
                        top: 8,
                        left: 8,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.black.withValues(alpha: 0.65),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            category,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 9.5,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        top: 8,
                        right: 8,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 7,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.star_rounded,
                                color: Color(0xFFFFB800),
                                size: 13,
                              ),
                              SizedBox(width: 3),
                              Text(
                                '4.9',
                                style: TextStyle(
                                  color: textDark,
                                  fontSize: 10,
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
                const SizedBox(height: 10),

                // Title
                Text(
                  title,
                  style: const TextStyle(
                    color: textDark,
                    fontSize: 13.5,
                    fontWeight: FontWeight.w900,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const Spacer(),

                // Instructor & Lessons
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
                        instructorName,
                        style: const TextStyle(
                          color: textMuted,
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Text(
                      '$lessonsCount ${_OverviewStrings.get(lang, 'lessons')}',
                      style: const TextStyle(
                        color: textMuted,
                        fontSize: 10.5,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),

                // Price and Arrow
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      price > 0
                          ? '\$${price.toStringAsFixed(0)}'
                          : _OverviewStrings.get(lang, 'free'),
                      style: const TextStyle(
                        color: brandPrimary,
                        fontSize: 16,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: brandPrimary.withValues(alpha: 0.1),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.arrow_forward_rounded,
                        color: brandPrimary,
                        size: 14,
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

  // ============================================================================
  // 👨‍🏫 6. TOP FACULTY MENTORS (STORY CIRCLES)
  // ============================================================================

  Widget _buildTopMentorsStoryRow(String lang, bool isRtl) {
    return SizedBox(
      height: 122,
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: _topMentors.length,
        itemBuilder: (context, index) {
          final mentor = _topMentors[index];
          final name =
              '${mentor['first_name'] ?? ''} ${mentor['last_name'] ?? ''}'
                  .trim();
          final avatar = mentor['avatar_url']?.toString();
          final mentorId = mentor['id']?.toString();
          final points = (mentor['total_score'] ?? 0) as int;

          return GestureDetector(
            onTap: () {
              if (mentorId != null && !mentorId.startsWith('mentor-')) {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => StudentProfileScreen(userId: mentorId),
                  ),
                );
              }
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(2.5),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: const LinearGradient(
                            colors: [Color(0xFF6C5CE7), Color(0xFF9066FF)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: brandPrimary.withValues(alpha: 0.25),
                              blurRadius: 8,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: CircleAvatar(
                          radius: 27,
                          backgroundColor: Colors.white,
                          child: CircleAvatar(
                            radius: 25,
                            backgroundColor: surfaceWhite,
                            backgroundImage: avatar != null && avatar.isNotEmpty
                                ? NetworkImage(avatar)
                                : null,
                            child: avatar == null || avatar.isEmpty
                                ? Text(
                                    name.isNotEmpty
                                        ? name[0].toUpperCase()
                                        : 'T',
                                    style: const TextStyle(
                                      color: brandPrimary,
                                      fontWeight: FontWeight.w900,
                                      fontSize: 16,
                                    ),
                                  )
                                : null,
                          ),
                        ),
                      ),
                      if (index < 3)
                        Positioned(
                          top: -2,
                          right: -2,
                          child: Container(
                            padding: const EdgeInsets.all(3),
                            decoration: BoxDecoration(
                              color: index == 0
                                  ? amberGold
                                  : (index == 1
                                        ? const Color(0xFF94A3B8)
                                        : const Color(0xFFCD7F32)),
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: Colors.white,
                                width: 1.5,
                              ),
                            ),
                            child: Text(
                              index == 0 ? '👑' : '#${index + 1}',
                              style: const TextStyle(
                                fontSize: 8,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  SizedBox(
                    width: 76,
                    child: Text(
                      name.isNotEmpty ? name : 'Teacher',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: textDark,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  const SizedBox(height: 3),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: amberGold.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: amberGold.withValues(alpha: 0.35),
                        width: 0.8,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.bolt_rounded,
                          size: 11,
                          color: amberGold,
                        ),
                        const SizedBox(width: 2),
                        Text(
                          '$points XP',
                          style: const TextStyle(
                            color: textDark,
                            fontSize: 9.5,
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
        },
      ),
    );
  }

  // ============================================================================
  // 💬 7. SAFI STUDY COMMUNITY & SIGNAL HUB BANNER
  // ============================================================================

  Widget _buildCommunityHubBanner(String lang, bool isRtl) {
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF2563EB), Color(0xFF1D4ED8), Color(0xFF6C5CE7)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF2563EB).withValues(alpha: 0.25),
            blurRadius: 18,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.2),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.forum_rounded,
              color: Colors.white,
              size: 28,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _OverviewStrings.get(lang, 'communityTitle'),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  _OverviewStrings.get(lang, 'communitySub'),
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: const Color(0xFF1D4ED8),
              elevation: 0,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const StudentGroupsScreen()),
              );
            },
            child: Text(
              _OverviewStrings.get(lang, 'openCommunity'),
              style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w900),
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================================
  // 📊 8. PERFORMANCE & LEARNING METRICS GRID
  // ============================================================================

  Widget _buildPerformanceMetricsGrid(String lang, bool isRtl) {
    final enrolled = _stats['enrolledCourses'] ?? 0;
    final score = _student['total_score'] ?? 0;
    final certs = _stats['certificates'] ?? 0;
    final wallet = _student['wallet'] ?? 0.0;

    return Row(
      children: [
        Expanded(
          child: _buildMetricTile(
            title: _OverviewStrings.get(lang, 'enrolled'),
            value: '$enrolled',
            icon: Icons.menu_book_rounded,
            color: brandPrimary,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _buildMetricTile(
            title: _OverviewStrings.get(lang, 'score'),
            value: '$score',
            icon: Icons.bolt_rounded,
            color: amberGold,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _buildMetricTile(
            title: _OverviewStrings.get(lang, 'certs'),
            value: '$certs',
            icon: Icons.workspace_premium_rounded,
            color: emeraldActive,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _buildMetricTile(
            title: _OverviewStrings.get(lang, 'wallet'),
            value: '\$${wallet.toStringAsFixed(0)}',
            icon: Icons.account_balance_wallet_rounded,
            color: cyanVibrant,
          ),
        ),
      ],
    );
  }

  Widget _buildMetricTile({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
      decoration: BoxDecoration(
        color: cardSurface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: cardBorder, width: 1.2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.12),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 15, color: color),
          ),
          const SizedBox(height: 6),
          Text(
            value,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w900,
              color: textDark,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            title,
            style: const TextStyle(
              fontSize: 9.5,
              fontWeight: FontWeight.w600,
              color: textMuted,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  // ============================================================================
  // 🌟 9. RECOMMENDED COURSES LIST
  // ============================================================================

  Widget _buildRecommendedList(
    List<Map<String, dynamic>> courses,
    String lang,
    bool isRtl,
  ) {
    if (courses.isEmpty) return const SizedBox.shrink();

    final displayList = courses.length > 2
        ? courses.sublist(1).take(5).toList()
        : courses;

    return ListView.separated(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: displayList.length,
      separatorBuilder: (_, _) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final c = displayList[index];
        final price = ((c['price'] ?? 0) as num).toDouble();
        final title = c['title']?.toString() ?? 'Course';
        final category = c['category']?.toString() ?? 'Academy';
        final thumb = c['thumbnail_url']?.toString() ?? '';
        final instructor = c['instructor_name']?.toString() ?? 'Faculty';

        return Container(
          decoration: BoxDecoration(
            color: cardSurface,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: cardBorder, width: 1.2),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.025),
                blurRadius: 10,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Material(
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(20),
            child: InkWell(
              onTap: () {
                if (c['id'] != null) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          StudentCourseDetailScreen(courseId: c['id']),
                    ),
                  );
                }
              },
              borderRadius: BorderRadius.circular(20),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    // Squircle Thumbnail
                    ClipRRect(
                      borderRadius: BorderRadius.circular(14),
                      child: Container(
                        width: 76,
                        height: 76,
                        color: surfaceWhite,
                        child: thumb.isNotEmpty
                            ? Image.network(
                                thumb,
                                fit: BoxFit.cover,
                                errorBuilder: (_, _, _) =>
                                    _buildPlaceholderBox(),
                              )
                            : _buildPlaceholderBox(),
                      ),
                    ),
                    const SizedBox(width: 14),

                    // Details
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 7,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: brandPrimary.withValues(alpha: 0.08),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              category,
                              style: const TextStyle(
                                color: brandPrimary,
                                fontSize: 9.5,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            title,
                            style: const TextStyle(
                              color: textDark,
                              fontSize: 13.5,
                              fontWeight: FontWeight.w900,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 3),
                          Text(
                            instructor,
                            style: const TextStyle(
                              color: textMuted,
                              fontSize: 11,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              Text(
                                price > 0
                                    ? '\$${price.toStringAsFixed(0)}'
                                    : _OverviewStrings.get(lang, 'free'),
                                style: const TextStyle(
                                  color: brandPrimary,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                              const Spacer(),
                              const Icon(
                                Icons.star_rounded,
                                color: Color(0xFFFFB800),
                                size: 14,
                              ),
                              const SizedBox(width: 3),
                              const Text(
                                '4.9',
                                style: TextStyle(
                                  color: textDark,
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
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
            ),
          ),
        );
      },
    );
  }

  // ============================================================================
  // 🧩 REUSABLE HELPERS
  // ============================================================================

  Widget _buildSectionHeader({
    required String title,
    required String actionText,
    required VoidCallback onAction,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: textDark,
              fontSize: 17,
              fontWeight: FontWeight.w900,
              letterSpacing: -0.3,
            ),
          ),
          InkWell(
            onTap: onAction,
            borderRadius: BorderRadius.circular(8),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
              child: Text(
                actionText,
                style: const TextStyle(
                  color: brandPrimary,
                  fontSize: 12.5,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPlaceholderBox() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF8B5CF6), brandPrimary],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: const Center(
        child: Icon(Icons.school_rounded, color: Colors.white, size: 28),
      ),
    );
  }
}
