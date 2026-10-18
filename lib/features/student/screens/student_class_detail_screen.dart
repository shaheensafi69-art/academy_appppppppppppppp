import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:video_player/video_player.dart';
import '../../../core/services/language_service.dart';
import '../../../core/services/telegram_academy_service.dart';

// ==========================================
// 🌍 MULTILINGUAL STRINGS FOR CLASS, TRIAL & VLC PLAYER (19 LANGUAGES)
// ==========================================

class _ClassStrings {
  static const Map<String, Map<String, String>> _dict = {
    'en': {
      'classHubTitle': 'Live Class Hub & Recorded Archive',
      'liveActiveBadge': '🔴 Live Lecture in Session Now!',
      'liveNextBadge': 'Preparing for Next Live Lecture',
      'enrolledBadge': 'Enrolled Student (VIP)',
      'pendingBadge': 'Tuition Pending',
      'trialBadge': '7-Day Free Trial',
      'trialExpiredBadge': 'Trial Expired (Locked)',
      'trialBanner': '✨ Your 7-day free trial is active ({days}d {hours}h remaining). Please arrange tuition payment before the trial concludes.',
      'trialExpiredTitle': '7-Day Free Trial Has Expired',
      'trialExpiredDesc': 'Access to this classroom, live sessions, and video archives is now restricted. Please settle your tuition to unlock permanent VIP access.',
      'payTuitionBtn': 'Contact Support & Pay Tuition (WhatsApp / Telegram)',
      'leadInstructor': 'Lead Faculty Instructor',
      'classSpecs': 'Lecture Specifications & Schedule',
      'scheduleInfo': 'Syllabus & Schedule',
      'duration': 'Term Duration',
      'classTime': 'Session Time',
      'classDays': 'Class Days',
      'accessChannels': 'Live Classroom & Discussion Channels',
      'joinLiveLecture': 'Join Live Lecture Room (Microsoft Teams)',
      'joinLiveLectureSub': 'Interactive voice, video, and screen sharing with instructor',
      'signalCommunity': 'Class Discussion Group (Signal Community)',
      'signalCommunitySub': 'Peer discussions, lesson notes, and instant announcements',
      'classLocked': 'Class access is restricted. Tuition enrollment required.',
      'recordedArchive': 'Recorded Class Lecture Archive',
      'recordedArchiveDesc': 'Missed the live broadcast? All live sessions are recorded daily and archived in high definition.',
      'noRecordings': 'No recorded sessions uploaded yet. Today’s lecture will be posted here after the live session finishes.',
      'watchSession': 'Watch Lecture 🎬',
      'nowPlaying': 'Now Playing 🎵',
      'session': 'Session',
      'minutes': 'min',
      'playbackSpeed': 'Speed',
      'lockScreen': 'Lock',
      'unlockScreen': 'Unlock',
      'screenLocked': 'Player locked to prevent accidental taps.',
      'fullscreen': 'Fullscreen',
      'exitFullscreen': 'Exit Fullscreen',
      'replay10': '10s Back',
      'forward10': '10s Forward',
      'mute': 'Mute',
      'unmute': 'Unmute',
      'aspectFit': 'Fit Screen',
      'aspectFill': 'Fill Screen',
      'watermarkNotice': 'Protected Safi Academy Player • Download Disabled',
      'videoError': 'Failed to load video stream. Please check connection.',
      'retry': 'Retry',
      'connectingStream': 'Connecting to Stream...',
      'dateTo': 'to',
      'fullSession': 'Full Session',
      'defaultSchedule': 'Saturday to Wednesday - 18:30 (Kabul Time)',
      'classReviewsTitle': 'Class Ratings & Student Reviews',
      'writeClassReview': 'Rate & Review Class',
      'noClassReviews': 'No student reviews posted for this class yet.',
      'beFirstClassReview': 'Be the first student to review this class!',
      'reviewsCount': 'verified reviews from class students',
      'reviewSubmitted': 'Thank you! Your review has been published.',
    },
    'fa': {
      'classHubTitle': 'مرکز صنف زنده و آرشیو ویدیوها',
      'liveActiveBadge': '🔴 صنف زنده در حال برگزاری است!',
      'liveNextBadge': 'آماده‌سازی برای جلسه زنده بعدی',
      'enrolledBadge': 'عضویت رسمی (VIP)',
      'pendingBadge': 'در انتظار تایید شهریه',
      'trialBadge': '۷ روز آزمایشی رایگان',
      'trialExpiredBadge': 'پایان دوره آزمایشی (قفل)',
      'trialBanner': '✨ دوره ۷ روزه آزمایشی رایگان شما فعال است ({days} روز و {hours} ساعت باقی‌مانده). لطفاً قبل از اتمام مهلت، شهریه دوره را پرداخت فرمایید.',
      'trialExpiredTitle': 'مهلت دوره ۷ روزه آزمایشی به پایان رسید',
      'trialExpiredDesc': 'دسترسی شما به جلسات زنده، صنف آنلاین و آرشیو ویدیوهای ضبط‌شده مسدود شده است. جهت بازگشایی دائم، لطفاً شهریه دوره را تسویه فرمایید.',
      'payTuitionBtn': 'ارتباط با مدیریت و پرداخت شهریه (واتساپ / تلگرام)',
      'leadInstructor': 'استاد و مدرس دوره',
      'classSpecs': 'مشخصات و زمانبندی برگزاری صنف',
      'scheduleInfo': 'برنامه کلاسی',
      'duration': 'دوره زمانی',
      'classTime': 'ساعت برگزاری',
      'classDays': 'روزهای برگزاری',
      'accessChannels': 'دروازه ورود به صنف زنده و ارتباطات',
      'joinLiveLecture': 'ورود به صنف آنلاین زنده (Microsoft Teams)',
      'joinLiveLectureSub': 'تعامل صوتی و تصویری زنده با استاد و طرح سوالات کلاسی',
      'signalCommunity': 'گروه گفتگوی صنف (Signal VIP Group)',
      'signalCommunitySub': 'ارتباط با همکلاسی‌ها، دریافت فایل‌های تدریس و اطلاعیه‌ها',
      'classLocked': 'دسترسی به این صنف نیازمند ثبت‌نام و پرداخت شهریه است.',
      'recordedArchive': 'آرشیو جلسات ضبط‌شده صنف (Recordings)',
      'recordedArchiveDesc': 'اگر از صنف زنده جا ماندید، تمامی جلسات تدریس هر روز ضبط شده و بدون افت کیفیت در این بخش قرار می‌گیرد.',
      'noRecordings': 'هنوز ویدیوی ضبط‌شده‌ای برای این صنف بارگذاری نشده است. پس از پایان جلسه زنده امروز، ویدیو توسط استاد در این بخش قرار خواهد گرفت.',
      'watchSession': 'تماشای ویدیو 🎬',
      'nowPlaying': 'در حال پخش 🎵',
      'session': 'جلسه',
      'minutes': 'دقیقه',
      'playbackSpeed': 'سرعت پخش',
      'lockScreen': 'قفل صفحه',
      'unlockScreen': 'باز کردن قفل',
      'screenLocked': 'صفحه قفل شد. برای استفاده از کنترل‌ها قفل را باز کنید.',
      'fullscreen': 'تمام‌صفحه',
      'exitFullscreen': 'خروج از تمام‌صفحه',
      'replay10': '۱۰ ثانیه قبل',
      'forward10': '۱۰ ثانیه بعد',
      'mute': 'بی‌صدا',
      'unmute': 'با صدا',
      'aspectFit': 'تناسب تصویر (Fit)',
      'aspectFill': 'پر کردن صفحه (Fill)',
      'watermarkNotice': 'پخش محافظت‌شده آکادمی صافی • دانلود مسدود است',
      'videoError': 'خطا در بارگذاری ویدیو. لطفاً اتصال اینترنت را بررسی فرمایید.',
      'retry': 'تلاش مجدد',
      'connectingStream': 'در حال اتصال به جریان ویدیو...',
      'dateTo': 'تا',
      'fullSession': 'جلسه کامل',
      'defaultSchedule': 'شنبه تا چهارشنبه - ساعت ۱۸:۳۰ به وقت کابل',
      'classReviewsTitle': 'نظرات و ارزیابی واقعی دانشجویان از این صنف',
      'writeClassReview': 'ثبت نظر و امتیاز صنف',
      'noClassReviews': 'هنوز نظری برای این صنف ثبت نشده است.',
      'beFirstClassReview': 'اولین دانشجویی باشید که تجربه تدریس این صنف را به اشتراک می‌گذارد!',
      'reviewsCount': 'نظر واقعی از دانشجویان این صنف',
      'reviewSubmitted': 'نظر و امتیاز شما با موفقیت ثبت شد!',
    },
    'ps': {
      'classHubTitle': 'د ژوندي ټولګي مرکز او د ویډیوګانو آرشیف',
      'liveActiveBadge': '🔴 ژوندی ټولګی روان دی!',
      'liveNextBadge': 'د راتلونکې غونډې لپاره چمتووالی',
      'enrolledBadge': 'رسمي غړیتوب (VIP)',
      'pendingBadge': 'د فیس په تمه',
      'trialBadge': '۷ ورځې وړیا ازموینه',
      'trialExpiredBadge': 'ازمایښتي موده پای ته ورسېده (قفل)',
      'trialBanner': '✨ ستاسو ۷ ورځې وړیا ازمایښتي موده روانه ده ({days} ورځې او {hours} ساعته پاتې دي). مهرباني وکړئ د دورې فیس تحویل کړئ.',
      'trialExpiredTitle': 'د ۷ ورځو وړیا ازمایښت موده پای ته ورسېده',
      'trialExpiredDesc': 'ژوندي ټولګي او ریکارډ شویو ویډیوګانو ته ستاسو لاسرسی بند شو. د خلاصون لپاره مهرباني وکړئ فیس ورکړئ.',
      'payTuitionBtn': 'له ادارې سره اړیکه او د فیس تادیه (واټساپ / ټیلیګرام)',
      'leadInstructor': 'د دورې ښوونکی',
      'classSpecs': 'د ټولګي مشخصات او مهالویش',
      'scheduleInfo': 'د ټولګي پروګرام',
      'duration': 'د دورې موده',
      'classTime': 'د ترسره کېدو وخت',
      'classDays': 'د ټولګي ورځې',
      'accessChannels': 'ژوندي ټولګي ته د ننوتلو لارې',
      'joinLiveLecture': 'آنلاین ژوندي ټولګي ته ننوتل (Teams)',
      'joinLiveLectureSub': 'له ښوونکي سره غږیز او ویډیویي تعامل',
      'signalCommunity': 'د ټولګي سیګنال ګروپ',
      'signalCommunitySub': 'له ټولګیوالو سره اړیکه او د درسي موادو ترلاسه کول',
      'classLocked': 'دې ټولګي ته لاسرسی نوم لیکنې او فیس ته اړتیا لري.',
      'recordedArchive': 'د ثبت شوو غونډو آرشیف (Recordings)',
      'recordedArchiveDesc': 'که تاسو له ژوندي ټولګي پاتې شوي یاست، دلته ټول درسونه په ریکارډ بڼه وګورئ.',
      'noRecordings': 'تر اوسه د دې ټولګي لپاره هیڅ ویډیو نه ده پورته شوې.',
      'watchSession': 'ویډیو کتل 🎬',
      'nowPlaying': 'په خپرېدو دی 🎵',
      'session': 'غونډه',
      'minutes': 'دقیقې',
      'playbackSpeed': 'د چلولو سرعت',
      'lockScreen': 'سکرین قفل کړئ',
      'unlockScreen': 'قفل خلاصول',
      'screenLocked': 'سکرین قفل شو.',
      'fullscreen': 'پوره سکرین',
      'exitFullscreen': 'له بشپړ سکرین وتل',
      'replay10': '۱۰ ثانیې شاته',
      'forward10': '۱۰ ثانیې مخکې',
      'mute': 'بې غږه',
      'unmute': 'په غږ سره',
      'aspectFit': 'برابرول (Fit)',
      'aspectFill': 'ډکول (Fill)',
      'watermarkNotice': 'خوندي خپرونه • ډاونلوډ منع دی',
      'videoError': 'د ویډیو په چلولو کې ستونزه راغله.',
      'retry': 'بیا هڅه وکړئ',
      'connectingStream': 'ویډیو سره نښلېدل روان دي...',
      'dateTo': 'تر',
      'fullSession': 'بشپړه غونډه',
      'defaultSchedule': 'شنبې تر چهارشنبې - ۱۸:۳۰ کابل وخت',
      'classReviewsTitle': 'د ټولګي په اړه د زده کوونکو نظریات',
      'writeClassReview': 'خپل نظر ثبت کړئ',
      'noClassReviews': 'تر اوسه کوم نظر نه دی راغلی.',
      'beFirstClassReview': 'لومړنی زده کوونکی شئ چې نظر ورکوي!',
      'reviewsCount': 'د زده کوونکو تایید شوي نظریات',
      'reviewSubmitted': 'ستاسو نظر ثبت شو!',
    },
    'ru': {
      'classHubTitle': 'Центр онлайн-занятий и видеоархив',
      'liveActiveBadge': '🔴 Прямой эфир идет сейчас!',
      'liveNextBadge': 'Подготовка к следующему занятию',
      'enrolledBadge': 'Зачислен (VIP)',
      'pendingBadge': 'Ожидает оплаты',
      'trialBadge': '7 дней бесплатно',
      'trialExpiredBadge': 'Пробный период завершен (Заблокировано)',
      'trialBanner': '✨ Активен 7-дневный пробный период (осталось {days} дн. {hours} ч.). Пожалуйста, оплатите обучение до его окончания.',
      'trialExpiredTitle': 'Пробный период завершен',
      'trialExpiredDesc': 'Доступ к занятиям и архиву ограничен. Оплатите курс для разблокировки.',
      'payTuitionBtn': 'Связаться с администратором и оплатить (WhatsApp / Telegram)',
      'leadInstructor': 'Преподаватель курса',
      'classSpecs': 'Расписание и параметры курса',
      'scheduleInfo': 'Программа занятий',
      'duration': 'Сроки обучения',
      'classTime': 'Время занятия',
      'classDays': 'Дни занятий',
      'accessChannels': 'Каналы подключения к занятию',
      'joinLiveLecture': 'Войти в онлайн-класс (Microsoft Teams)',
      'joinLiveLectureSub': 'Прямое аудио и видео общение с преподавателем',
      'signalCommunity': 'Группа обсуждения курса (Signal)',
      'signalCommunitySub': 'Чат с одногруппниками и материалы лекций',
      'classLocked': 'Доступ закрыт. Требуется подтверждение оплаты.',
      'recordedArchive': 'Архив видеозаписей прошедших лекций',
      'recordedArchiveDesc': 'Пропустили занятие? Все лекции записываются каждый день и доступны для просмотра.',
      'noRecordings': 'Записей пока нет. Видео появится после окончания сегодняшнего эфира.',
      'watchSession': 'Смотреть 🎬',
      'nowPlaying': 'Воспроизведение 🎵',
      'session': 'Занятие',
      'minutes': 'мин',
      'playbackSpeed': 'Скорость',
      'lockScreen': 'Блокировка',
      'unlockScreen': 'Разблокировать',
      'screenLocked': 'Экран заблокирован от случайных касаний.',
      'fullscreen': 'Во весь экран',
      'exitFullscreen': 'Выйти',
      'replay10': '10с назад',
      'forward10': '10с вперед',
      'mute': 'Без звука',
      'unmute': 'Со звуком',
      'aspectFit': 'По размеру',
      'aspectFill': 'Заполнить',
      'watermarkNotice': 'Защищенный плеер • Скачивание отключено',
      'videoError': 'Не удалось загрузить видео.',
      'retry': 'Повторить',
      'connectingStream': 'Подключение к видеопотоку...',
      'dateTo': 'до',
      'fullSession': 'Полный урок',
      'defaultSchedule': 'С субботы по среду - 18:30 (Кабул)',
      'classReviewsTitle': 'Отзывы студентов о группе',
      'writeClassReview': 'Оставить отзыв',
      'noClassReviews': 'Отзывов пока нет.',
      'beFirstClassReview': 'Будьте первым, кто оставит отзыв!',
      'reviewsCount': 'проверенных отзывов',
      'reviewSubmitted': 'Ваш отзыв успешно опубликован!',
    },
    'tr': {
      'classHubTitle': 'Canlı Ders Merkezi ve Video Arşivi',
      'liveActiveBadge': '🔴 Canlı Ders Şimdi Yayında!',
      'liveNextBadge': 'Bir Sonraki Canlı Derse Hazırlık',
      'enrolledBadge': 'Kayıtlı Öğrenci (VIP)',
      'pendingBadge': 'Ödeme Bekleniyor',
      'trialBadge': '7 Gün Ücretsiz Deneme',
      'trialExpiredBadge': 'Deneme Süresi Bitti (Kilitli)',
      'trialBanner': '✨ 7 günlük ücretsiz deneme süreniz aktif ({days} gün {hours} saat kaldı). Lütfen süre bitmeden öğrenim ücretini tamamlayın.',
      'trialExpiredTitle': '7 Günlük Deneme Süresi Sona Erdi',
      'trialExpiredDesc': 'Canlı derslere ve video arşivine erişim kısıtlandı. Kilidi açmak için lütfen ödemeyi tamamlayınız.',
      'payTuitionBtn': 'Yönetimle İletişime Geç ve Öde (WhatsApp / Telegram)',
      'leadInstructor': 'Baş Eğitmen',
      'classSpecs': 'Ders Özellikleri ve Programı',
      'scheduleInfo': 'Ders Programı',
      'duration': 'Dönem Süresi',
      'classTime': 'Ders Saati',
      'classDays': 'Ders Günleri',
      'accessChannels': 'Canlı Ders ve İletişim Kanalları',
      'joinLiveLecture': 'Canlı Derse Katıl (Microsoft Teams)',
      'joinLiveLectureSub': 'Eğitmenle etkileşimli sesli, görüntülü ve ekran paylaşımı',
      'signalCommunity': 'Sınıf Sohbet Grubu (Signal Grubu)',
      'signalCommunitySub': 'Sınıf arkadaşlarıyla iletişim, ders notları ve duyurular',
      'classLocked': 'Bu sınıfa erişim kayıt ve öğrenim ücreti onayı gerektirir.',
      'recordedArchive': 'Kayıtlı Ders Arşivi',
      'recordedArchiveDesc': 'Canlı dersi kaçırdınız mı? Tüm dersler günlük kaydedilir ve yüksek kalitede arşivlenir.',
      'noRecordings': 'Bu sınıf için henüz kayıtlı video yüklenmedi.',
      'watchSession': 'Dersi İzle 🎬',
      'nowPlaying': 'Şimdi Oynatılıyor 🎵',
      'session': 'Ders',
      'minutes': 'dk',
      'playbackSpeed': 'Hız',
      'lockScreen': 'Kilitle',
      'unlockScreen': 'Kilidi Aç',
      'screenLocked': 'Yanlış dokunmaları önlemek için ekran kilitlendi.',
      'fullscreen': 'Tam Ekran',
      'exitFullscreen': 'Tam Ekrandan Çık',
      'replay10': '10sn Geri',
      'forward10': '10sn İleri',
      'mute': 'Sessiz',
      'unmute': 'Sesli',
      'aspectFit': 'Ekrana Sığdır',
      'aspectFill': 'Ekranı Doldur',
      'watermarkNotice': 'Korumalı Safi Akademi Oynatıcı • İndirme Devre Dışı',
      'videoError': 'Video akışı yüklenemedi. Lütfen bağlantınızı kontrol edin.',
      'retry': 'Yeniden Dene',
      'connectingStream': 'Yayın akışına bağlanıyor...',
      'dateTo': '-',
      'fullSession': 'Tam Ders',
      'defaultSchedule': 'Cumartesi - Çarşamba • 18:30 (Kabil Saati)',
      'classReviewsTitle': 'Sınıf Değerlendirmeleri ve Öğrenci Yorumları',
      'writeClassReview': 'Sınıfı Değerlendir',
      'noClassReviews': 'Bu sınıf için henüz değerlendirme yapılmamış.',
      'beFirstClassReview': 'İlk değerlendirmeyi yapan siz olun!',
      'reviewsCount': 'öğrenci değerlendirmesi',
      'reviewSubmitted': 'Değerlendirmeniz başarıyla kaydedildi!',
    },
    'de': {
      'classHubTitle': 'Live-Kursbereich & Videoarchiv',
      'liveActiveBadge': '🔴 Live-Vorlesung läuft gerade!',
      'liveNextBadge': 'Vorbereitung auf die nächste Sitzung',
      'enrolledBadge': 'Eingeschrieben (VIP)',
      'pendingBadge': 'Zahlung ausstehend',
      'trialBadge': '7 Tage Testphase',
      'trialExpiredBadge': 'Testphase abgelaufen (Gesperrt)',
      'trialBanner': '✨ Ihre 7-tägige Testphase ist aktiv ({days}T {hours}Std verbleibend). Bitte begleichen Sie die Kursgebühr vor Ablauf.',
      'trialExpiredTitle': 'Die 7-tägige Testphase ist abgelaufen',
      'trialExpiredDesc': 'Der Zugang zu den Live-Veranstaltungen und Aufzeichnungen ist gesperrt. Bitte zahlen Sie die Gebühr.',
      'payTuitionBtn': 'Support kontaktieren & Gebühr zahlen (WhatsApp / Telegram)',
      'leadInstructor': 'Kursleiter & Dozent',
      'classSpecs': 'Vorlesungsdetails & Zeitplan',
      'scheduleInfo': 'Lehrplan & Zeiten',
      'duration': 'Kursdauer',
      'classTime': 'Uhrzeit',
      'classDays': 'Vorlesungstage',
      'accessChannels': 'Zugangskanäle zur Live-Vorlesung',
      'joinLiveLecture': 'Live-Vorlesungsraum beitreten (Teams)',
      'joinLiveLectureSub': 'Interaktives Audio- und Video-Meeting mit dem Dozenten',
      'signalCommunity': 'Klassengruppe (Signal Community)',
      'signalCommunitySub': 'Austausch mit Kommilitonen und Vorlesungsunterlagen',
      'classLocked': 'Zugang gesperrt. Studiengebühr erforderlich.',
      'recordedArchive': 'Archiv der aufgezeichneten Vorlesungen',
      'recordedArchiveDesc': 'Live-Vorlesung verpasst? Alle Sitzungen werden täglich aufgezeichnet und hier bereitgestellt.',
      'noRecordings': 'Bislang keine Aufzeichnungen vorhanden.',
      'watchSession': 'Video ansehen 🎬',
      'nowPlaying': 'Wird abgespielt 🎵',
      'session': 'Lektion',
      'minutes': 'Min.',
      'playbackSpeed': 'Geschwindigkeit',
      'lockScreen': 'Sperren',
      'unlockScreen': 'Entsperren',
      'screenLocked': 'Bildschirm gesperrt.',
      'fullscreen': 'Vollbild',
      'exitFullscreen': 'Beenden',
      'replay10': '10s zurück',
      'forward10': '10s vor',
      'mute': 'Stumm',
      'unmute': 'Laut',
      'aspectFit': 'Einpassen',
      'aspectFill': 'Ausfüllen',
      'watermarkNotice': 'Geschützter Player • Download deaktiviert',
      'videoError': 'Fehler beim Laden des Videos.',
      'retry': 'Wiederholen',
      'connectingStream': 'Verbindung zum Stream wird hergestellt...',
      'dateTo': 'bis',
      'fullSession': 'Komplette Sitzung',
      'defaultSchedule': 'Samstag bis Mittwoch - 18:30 Uhr (Kabul)',
      'classReviewsTitle': 'Bewertungen für diese Klasse',
      'writeClassReview': 'Bewertung abgeben',
      'noClassReviews': 'Bislang keine Bewertungen vorhanden.',
      'beFirstClassReview': 'Seien Sie der Erste!',
      'reviewsCount': 'verifizierte Bewertungen',
      'reviewSubmitted': 'Bewertung erfolgreich abgegeben!',
    },
    'fr': {
      'classHubTitle': 'Espace Cours en Direct et Archives Vidéo',
      'liveActiveBadge': '🔴 Cours en direct en cours !',
      'liveNextBadge': 'Préparation du prochain cours en direct',
      'enrolledBadge': 'Étudiant inscrit (VIP)',
      'pendingBadge': 'Paiement en attente',
      'trialBadge': 'Essai 7 jours',
      'trialExpiredBadge': 'Essai expiré (Verrouillé)',
      'trialBanner': '✨ Essai gratuit de 7 jours actif ({days}j {hours}h restants). Veuillez régler les frais avant expiration.',
      'trialExpiredTitle': 'La période d\'essai de 7 jours est expirée',
      'trialExpiredDesc': 'L\'accès aux cours en direct et aux archives est désormais restreint. Veuillez régler les frais de scolarité.',
      'payTuitionBtn': 'Contacter l\'administration et régler les frais (WhatsApp / Telegram)',
      'leadInstructor': 'Professeur principal',
      'classSpecs': 'Spécifications et calendrier du cours',
      'scheduleInfo': 'Programme et horaires',
      'duration': 'Durée de la session',
      'classTime': 'Heure du cours',
      'classDays': 'Jours de cours',
      'accessChannels': 'Canaux d\'accès et de discussion',
      'joinLiveLecture': 'Rejoindre le cours en direct (Teams)',
      'joinLiveLectureSub': 'Échange audio et vidéo interactif avec le professeur',
      'signalCommunity': 'Groupe de classe (Communauté Signal)',
      'signalCommunitySub': 'Échanges entre étudiants, supports de cours et annonces',
      'classLocked': 'Accès restreint. Inscription et validation des frais requises.',
      'recordedArchive': 'Archives des cours enregistrés',
      'recordedArchiveDesc': 'Vous avez manqué le direct ? Tous les cours sont enregistrés et archivés en haute définition.',
      'noRecordings': 'Aucun enregistrement disponible pour l\'instant.',
      'watchSession': 'Regarder le cours 🎬',
      'nowPlaying': 'Lecture en cours 🎵',
      'session': 'Session',
      'minutes': 'min',
      'playbackSpeed': 'Vitesse',
      'lockScreen': 'Verrouiller',
      'unlockScreen': 'Déverrouiller',
      'screenLocked': 'Écran verrouillé pour éviter les touches accidentelles.',
      'fullscreen': 'Plein écran',
      'exitFullscreen': 'Quitter plein écran',
      'replay10': '10s arrière',
      'forward10': '10s avant',
      'mute': 'Muet',
      'unmute': 'Activer son',
      'aspectFit': 'Ajuster',
      'aspectFill': 'Remplir',
      'watermarkNotice': 'Lecteur Safi Academy sécurisé • Téléchargement désactivé',
      'videoError': 'Échec du chargement du flux vidéo.',
      'retry': 'Réessayer',
      'connectingStream': 'Connexion au flux vidéo...',
      'dateTo': 'au',
      'fullSession': 'Session complète',
      'defaultSchedule': 'Du samedi au mercredi - 18h30 (Heure de Kaboul)',
      'classReviewsTitle': 'Avis des étudiants de cette classe',
      'writeClassReview': 'Donner mon avis',
      'noClassReviews': 'Aucun avis pour le moment.',
      'beFirstClassReview': 'Soyez le premier à donner votre avis !',
      'reviewsCount': 'avis vérifiés',
      'reviewSubmitted': 'Votre avis a été soumis avec succès !',
    },
    'ar': {
      'classHubTitle': 'مركز المحاضرات المباشرة والأرشيف',
      'liveActiveBadge': '🔴 المحاضرة المباشرة جارية الآن!',
      'liveNextBadge': 'الاستعداد للمحاضرة المباشرة القادمة',
      'enrolledBadge': 'طالب مسجل (VIP)',
      'pendingBadge': 'في انتظار تأكيد الرسوم',
      'trialBadge': 'فترة تجريبية ٧ أيام',
      'trialExpiredBadge': 'انتهت الفترة التجريبية (مقفل)',
      'trialBanner': '✨ الفترة التجريبية المجانية مفعلة ({days} يوم و {hours} ساعة متبقية). يرجى سداد الرسوم قبل انتهاء المدة.',
      'trialExpiredTitle': 'انتهت فترة التجربة المجانية (٧ أيام)',
      'trialExpiredDesc': 'تم حظر الوصول إلى المحاضرات المباشرة والأرشيف. يرجى تسوية الرسوم لفتح الفصل بشكل دائم.',
      'payTuitionBtn': 'التواصل مع الإدارة وسداد الرسوم (واتساب / تلغرام)',
      'leadInstructor': 'المحاضر الرئيسي',
      'classSpecs': 'مواصفات وجدول الفصل الدراسي',
      'scheduleInfo': 'المنهج والجدول الزمني',
      'duration': 'مدة الفصل',
      'classTime': 'وقت المحاضرة',
      'classDays': 'أيام الفصل',
      'accessChannels': 'قنوات الدخول للمحاضرة والنقاش',
      'joinLiveLecture': 'الانضمام للمحاضرة المباشرة (Teams)',
      'joinLiveLectureSub': 'تفاعل صوتي ومرئي مباشر ومشاركة الشاشة مع الأستاذ',
      'signalCommunity': 'مجموعة الفصل على سيجنال (Signal)',
      'signalCommunitySub': 'التواصل مع الزملاء وتلقي ملخصات الدروس والإعلانات',
      'classLocked': 'الوصول مقيد. يتطلب دفع الرسوم والتسجيل الرسمي.',
      'recordedArchive': 'أرشيف المحاضرات المسجلة',
      'recordedArchiveDesc': 'فاتتك المحاضرة المباشرة؟ تسجل جميع الدروس يومياً وتتاح بجودة فائقة.',
      'noRecordings': 'لم يتم رفع تسجيلات لهذا الفصل حتى الآن.',
      'watchSession': 'مشاهدة الدرس 🎬',
      'nowPlaying': 'قيد التشغيل الآن 🎵',
      'session': 'الجلسة',
      'minutes': 'دقيقة',
      'playbackSpeed': 'السرعة',
      'lockScreen': 'قفل الشاشة',
      'unlockScreen': 'فتح القفل',
      'screenLocked': 'تم قفل الشاشة لمنع اللمسات غير المقصودة.',
      'fullscreen': 'ملء الشاشة',
      'exitFullscreen': 'إنهاء ملء الشاشة',
      'replay10': '١٠ ثوانٍ للخلف',
      'forward10': '١٠ ثوانٍ للأمام',
      'mute': 'كتم',
      'unmute': 'تشغيل الصوت',
      'aspectFit': 'ملاءمة الشاشة',
      'aspectFill': 'ملء الإطار',
      'watermarkNotice': 'مشغل أكاديمية صافي المحمي • التنزيل معطل',
      'videoError': 'فشل تحميل الفيديو. يرجى التحقق من اتصال الإنترنت.',
      'retry': 'إعادة المحاولة',
      'connectingStream': 'جارٍ الاتصال بالبث المباشر...',
      'dateTo': 'إلى',
      'fullSession': 'جلسة كاملة',
      'defaultSchedule': 'من السبت إلى الأربعاء - ١٨:٣٠ بتوقيت كابول',
      'classReviewsTitle': 'تقييمات وآراء الطلاب في هذا الفصل',
      'writeClassReview': 'أضف تقييمك للفصل',
      'noClassReviews': 'لا توجد تقييمات لهذا الفصل حتى الآن.',
      'beFirstClassReview': 'كن أول طالب يشارك تجربته!',
      'reviewsCount': 'تقييم موثق من طلاب الفصل',
      'reviewSubmitted': 'تم نشر تقييمك بنجاح!',
    },
    'ur': {
      'classHubTitle': 'لائیو کلاس سینٹر اور ویڈیو آرکائیو',
      'liveActiveBadge': '🔴 لائیو کلاس جاری ہے!',
      'liveNextBadge': 'اگلی لائیو کلاس کی تیاری',
      'enrolledBadge': 'باقاعدہ طالب علم (VIP)',
      'pendingBadge': 'فیس کی توثیق زیر التواء',
      'trialBadge': '۷ دن کا مفت ٹرائل',
      'trialExpiredBadge': 'ٹرائل ختم (لاک)',
      'trialBanner': '✨ آپ کا ۷ دن کا مفت ٹرائل فعال ہے ({days} دن {hours} گھنٹے باقی)۔ برائے مہربانی فیس ادا کریں۔',
      'trialExpiredTitle': '۷ دن کا مفت ٹرائل ختم ہو چکا ہے',
      'trialExpiredDesc': 'کلاس روم اور ریکارڈ شدہ ویڈیوز تک رسائی معطل کر دی گئی ہے۔ رسائی بحال کرنے کیلئے فیس ادا کریں۔',
      'payTuitionBtn': 'ایڈمن سے رابطہ کریں اور فیس ادا کریں (واٹس ایپ / ٹیلیگرام)',
      'leadInstructor': 'کورس کے سربراہ استاد',
      'classSpecs': 'کلاس کی تفصیلات اور شیڈول',
      'scheduleInfo': 'کلاس پروگرام',
      'duration': 'کورس کا دورانیہ',
      'classTime': 'کلاس کا وقت',
      'classDays': 'کلاس کے دن',
      'accessChannels': 'لائیو کلاس میں شمولیت کے چینلز',
      'joinLiveLecture': 'آن لائن لائیو کلاس روم میں شامل ہوں (Teams)',
      'joinLiveLectureSub': 'استاد کے ساتھ براہ راست آڈیو، ویڈیو اور اسکرین شیئرنگ',
      'signalCommunity': 'کلاس کا سگنل گروپ (Signal Community)',
      'signalCommunitySub': 'ساتھی طلباء سے رابطہ، نوٹس اور فوری اعلانات',
      'classLocked': 'رسائی محدود ہے۔ فیس کی ادائیگی اور رجسٹریشن درکار ہے۔',
      'recordedArchive': 'ریکارڈ شدہ کلاسز کا آرکائیو',
      'recordedArchiveDesc': 'لائیو کلاس چھوٹ گئی؟ تمام اسباق روزانہ ریکارڈ کیے جاتے ہیں اور یہاں محفوظ ہوتے ہیں۔',
      'noRecordings': 'ابھی تک اس کلاس کی کوئی ریکارڈنگ اپ لوڈ نہیں ہوئی۔',
      'watchSession': 'لیکچر دیکھیں 🎬',
      'nowPlaying': 'اب چل رہا ہے 🎵',
      'session': 'نشست',
      'minutes': 'منٹ',
      'playbackSpeed': 'رفتار',
      'lockScreen': 'لاک کریں',
      'unlockScreen': 'ان لاک کریں',
      'screenLocked': 'اسکرین لاک ہے۔',
      'fullscreen': 'فل اسکرین',
      'exitFullscreen': 'فل اسکرین سے باہر',
      'replay10': '۱۰ سیکنڈ پیچھے',
      'forward10': '۱۰ سیکنڈ آگے',
      'mute': 'خاموش',
      'unmute': 'آواز آن',
      'aspectFit': 'فٹ اسکرین',
      'aspectFill': 'فل اسکرین',
      'watermarkNotice': 'محفوظ صافی اکیڈمی پلیئر • ڈاؤن لوڈ معطل ہے',
      'videoError': 'ویڈیو لوڈ کرنے میں ناکامی۔ انٹرنیٹ چیک کریں۔',
      'retry': 'دوبارہ کوشش کریں',
      'connectingStream': 'ویڈیو اسٹریم سے رابطہ کیا جا رہا ہے...',
      'dateTo': 'تا',
      'fullSession': 'مکمل کلاس',
      'defaultSchedule': 'ہفتہ تا بدھ - ۱۸:۳۰ کابل ٹائم',
      'classReviewsTitle': 'اس کلاس کے بارے میں طلباء کی آراء',
      'writeClassReview': 'رائے دیں',
      'noClassReviews': 'اس کلاس پر ابھی کوئی رائے نہیں ہے۔',
      'beFirstClassReview': 'پہلے طالب علم بنیں جو رائے دیتا ہے!',
      'reviewsCount': 'طلباء کی تصدیق شدہ آراء',
      'reviewSubmitted': 'آپ کی رائے درج کر لی گئی ہے!',
    },
    'es': {
      'classHubTitle': 'Centro de Clases en Vivo y Archivo de Video',
      'liveActiveBadge': '🔴 ¡Clase en vivo en sesión ahora!',
      'liveNextBadge': 'Preparándose para la próxima sesión en vivo',
      'enrolledBadge': 'Estudiante Matriculado (VIP)',
      'pendingBadge': 'Pago de Matrícula Pendiente',
      'trialBadge': 'Prueba Gratuita 7 Días',
      'trialExpiredBadge': 'Prueba Expirada (Bloqueado)',
      'trialBanner': '✨ Prueba gratuita de 7 días activa ({days}d {hours}h restantes). Por favor salde su matrícula antes del vencimiento.',
      'trialExpiredTitle': 'La Prueba Gratuita de 7 Días ha Terminado',
      'trialExpiredDesc': 'El acceso a las clases en vivo y grabaciones ha sido restringido. Pague su matrícula para desbloquear el acceso permanente.',
      'payTuitionBtn': 'Contactar Soporte y Pagar Matrícula (WhatsApp / Telegram)',
      'leadInstructor': 'Profesor Titular',
      'classSpecs': 'Especificaciones y Horario de la Clase',
      'scheduleInfo': 'Plan de Estudios y Horarios',
      'duration': 'Duración del Curso',
      'classTime': 'Hora de Clase',
      'classDays': 'Días de Clase',
      'accessChannels': 'Canales de Acceso en Vivo y Debate',
      'joinLiveLecture': 'Unirse al Aula en Vivo (Microsoft Teams)',
      'joinLiveLectureSub': 'Audio, video interactivo y pantalla compartida con el profesor',
      'signalCommunity': 'Grupo de Debate (Comunidad Signal)',
      'signalCommunitySub': 'Compañeros de clase, apuntes y anuncios importantes',
      'classLocked': 'Acceso restringido. Se requiere el pago de la matrícula.',
      'recordedArchive': 'Archivo de Clases Grabadas',
      'recordedArchiveDesc': '¿Te perdiste la transmisión en vivo? Todas las clases se graban diariamente en alta definición.',
      'noRecordings': 'Aún no se han subido grabaciones para esta clase.',
      'watchSession': 'Ver Clase 🎬',
      'nowPlaying': 'Reproduciendo 🎵',
      'session': 'Sesión',
      'minutes': 'min',
      'playbackSpeed': 'Velocidad',
      'lockScreen': 'Bloquear',
      'unlockScreen': 'Desbloquear',
      'screenLocked': 'Pantalla bloqueada para evitar toques accidentales.',
      'fullscreen': 'Pantalla Completa',
      'exitFullscreen': 'Salir de Pantalla Completa',
      'replay10': '10s Atrás',
      'forward10': '10s Adelante',
      'mute': 'Silenciar',
      'unmute': 'Sonido',
      'aspectFit': 'Ajustar',
      'aspectFill': 'Rellenar',
      'watermarkNotice': 'Reproductor Protegido Safi Academy • Descarga Deshabilitada',
      'videoError': 'Error al cargar la transmisión del video.',
      'retry': 'Reintentar',
      'connectingStream': 'Conectando a la transmisión...',
      'dateTo': 'a',
      'fullSession': 'Sesión Completa',
      'defaultSchedule': 'De sábado a miércoles - 18:30 (Hora de Kabul)',
      'classReviewsTitle': 'Evaluaciones y Reseñas de los Alumnos',
      'writeClassReview': 'Evaluar esta Clase',
      'noClassReviews': 'Aún no hay reseñas para esta clase.',
      'beFirstClassReview': '¡Sé el primero en calificar esta clase!',
      'reviewsCount': 'reseñas verificadas de alumnos',
      'reviewSubmitted': '¡Tu reseña ha sido publicada!',
    },
    'zh': {
      'classHubTitle': '直播课堂中心与录播档案',
      'liveActiveBadge': '🔴 直播授课进行中！',
      'liveNextBadge': '正在准备下一次直播课程',
      'enrolledBadge': '正式注册学员 (VIP)',
      'pendingBadge': '待确认学费',
      'trialBadge': '7天免费试听',
      'trialExpiredBadge': '试听已到期 (已锁定)',
      'trialBanner': '✨ 您的7天免费试听期正在生效中 (剩余 {days}天 {hours}小时)。请在到期前缴纳学费以永久开通。',
      'trialExpiredTitle': '7天免费试听已结束',
      'trialExpiredDesc': '直播教室和录播课程档案现已被限制访问。请缴纳学费以解锁VIP完整权限。',
      'payTuitionBtn': '联系客服并缴纳学费 (WhatsApp / Telegram)',
      'leadInstructor': '主讲首席导师',
      'classSpecs': '课程规格与排期',
      'scheduleInfo': '教学大纲与时间表',
      'duration': '课程周期',
      'classTime': '上课时间',
      'classDays': '上课日',
      'accessChannels': '直播课堂通道与交流群',
      'joinLiveLecture': '进入在线直播课室 (Microsoft Teams)',
      'joinLiveLectureSub': '与导师进行语音、视频互动及屏幕共享',
      'signalCommunity': '班级讨论群 (Signal Community)',
      'signalCommunitySub': '同学交流、讲义资料获取及最新通知',
      'classLocked': '此课程访问受限，需要缴费注册。',
      'recordedArchive': '录播课程档案 (Recordings)',
      'recordedArchiveDesc': '错过了直播授课？每天的课程均已高清录制并存档，随时点播复习。',
      'noRecordings': '该课程暂未上传录播视频。',
      'watchSession': '观看课程 🎬',
      'nowPlaying': '正在播放 🎵',
      'session': '课时',
      'minutes': '分钟',
      'playbackSpeed': '倍速',
      'lockScreen': '锁定屏幕',
      'unlockScreen': '解锁屏幕',
      'screenLocked': '屏幕已锁定，防止误触。',
      'fullscreen': '全屏',
      'exitFullscreen': '退出全屏',
      'replay10': '后退10秒',
      'forward10': '快进10秒',
      'mute': '静音',
      'unmute': '开启声音',
      'aspectFit': '适应屏幕',
      'aspectFill': '填满画面',
      'watermarkNotice': 'Safi Academy 受保护播放器 • 禁止下载',
      'videoError': '视频流加载失败，请检查网络。',
      'retry': '重试',
      'connectingStream': '正在连接视频流...',
      'dateTo': '至',
      'fullSession': '完整课时',
      'defaultSchedule': '周六至周三 - 18:30 (喀布尔时间)',
      'classReviewsTitle': '班级学员真实评价与评分',
      'writeClassReview': '评价本班级',
      'noClassReviews': '本班级暂无学员评价。',
      'beFirstClassReview': '成为第一个留下评价的学员吧！',
      'reviewsCount': '条学员真实认证评价',
      'reviewSubmitted': '您的评价已成功提交！',
    },
    'hi': {
      'classHubTitle': 'लाइव क्लास हब और रिकॉर्डेड आर्काइव',
      'liveActiveBadge': '🔴 लाइव क्लास अभी चल रही है!',
      'liveNextBadge': 'अगले लाइव सत्र की तैयारी',
      'enrolledBadge': 'नामांकित छात्र (VIP)',
      'pendingBadge': 'शुल्क सत्यापन लंबित',
      'trialBadge': '7-दिवसीय निःशुल्क ट्रायल',
      'trialExpiredBadge': 'ट्रायल समाप्त (लॉक्ड)',
      'trialBanner': '✨ आपका 7-दिवसीय निःशुल्क ट्रायल सक्रिय है ({days} दिन {hours} घंटे शेष)। कृपया समय समाप्त होने से पहले शुल्क का भुगतान करें।',
      'trialExpiredTitle': '7-दिवसीय निःशुल्क ट्रायल समाप्त हो गया है',
      'trialExpiredDesc': 'लाइव क्लास और रिकॉर्डिंग तक पहुंच प्रतिबंधित है। कृपया वीआईपी पहुंच अनलॉक करने के लिए शुल्क का भुगतान करें।',
      'payTuitionBtn': 'प्रशासन से संपर्क करें और शुल्क का भुगतान करें (WhatsApp / Telegram)',
      'leadInstructor': 'प्रमुख संकाय प्रशिक्षक',
      'classSpecs': 'कक्षा विनिर्देश और समय सारणी',
      'scheduleInfo': 'पाठ्यक्रम और समय सारणी',
      'duration': 'सत्र अवधि',
      'classTime': 'कक्षा का समय',
      'classDays': 'कक्षा के दिन',
      'accessChannels': 'लाइव क्लास और चर्चा चैनल',
      'joinLiveLecture': 'लाइव क्लासरूम से जुड़ें (Microsoft Teams)',
      'joinLiveLectureSub': 'प्रशिक्षक के साथ लाइव ऑडियो, वीडियो और स्क्रीन साझाकरण',
      'signalCommunity': 'कक्षा चर्चा समूह (Signal Community)',
      'signalCommunitySub': 'सहपाठियों से बातचीत, नोट्स और तत्काल सूचनाएं',
      'classLocked': 'पहुंच प्रतिबंधित है। शुल्क भुगतान आवश्यक है।',
      'recordedArchive': 'रिकॉर्डेड क्लास आर्काइव',
      'recordedArchiveDesc': 'क्या आप लाइव क्लास से चूक गए? सभी सत्र प्रतिदिन रिकॉर्ड और संग्रहीत किए जाते हैं।',
      'noRecordings': 'इस कक्षा के लिए अभी तक कोई रिकॉर्डिंग अपलोड नहीं की गई है।',
      'watchSession': 'लेक्चर देखें 🎬',
      'nowPlaying': 'अब चल रहा है 🎵',
      'session': 'सत्र',
      'minutes': 'मिनट',
      'playbackSpeed': 'गति',
      'lockScreen': 'लॉक करें',
      'unlockScreen': 'अनलॉक करें',
      'screenLocked': 'आकस्मिक स्पर्श रोकने के लिए स्क्रीन लॉक है।',
      'fullscreen': 'फुल स्क्रीन',
      'exitFullscreen': 'फुल स्क्रीन से बाहर',
      'replay10': '10 से. पीछे',
      'forward10': '10 से. आगे',
      'mute': 'म्यूट',
      'unmute': 'अनम्यूट',
      'aspectFit': 'स्क्रीन में फिट',
      'aspectFill': 'स्क्रीन भरें',
      'watermarkNotice': 'सुरक्षित Safi Academy प्लेयर • डाउनलोड अक्षम',
      'videoError': 'वीडियो लोड करने में विफल। कनेक्शन जांचें।',
      'retry': 'पुनः प्रयास',
      'connectingStream': 'स्ट्रीम से कनेक्ट हो रहा है...',
      'dateTo': 'से',
      'fullSession': 'पूरा सत्र',
      'defaultSchedule': 'शनिवार से बुधवार - 18:30 (काबुल समय)',
      'classReviewsTitle': 'कक्षा समीक्षाएं और रेटिंग',
      'writeClassReview': 'समीक्षा लिखें',
      'noClassReviews': 'इस कक्षा के लिए अभी तक कोई समीक्षा नहीं है।',
      'beFirstClassReview': 'समीक्षा लिखने वाले पहले छात्र बनें!',
      'reviewsCount': 'सत्यापित समीक्षाएं',
      'reviewSubmitted': 'आपकी समीक्षा सफलतापूर्वक प्रकाशित हो गई है!',
    },
    'it': {
      'classHubTitle': 'Hub Lezioni dal Vivo e Archivio Video',
      'liveActiveBadge': '🔴 Lezione dal vivo in corso adesso!',
      'liveNextBadge': 'Preparazione per la prossima lezione',
      'enrolledBadge': 'Studente Iscritto (VIP)',
      'pendingBadge': 'Pagamento in sospeso',
      'trialBadge': '7 Giorni di Prova',
      'trialExpiredBadge': 'Prova Scaduta (Bloccato)',
      'trialBanner': '✨ Il tuo periodo di prova di 7 giorni è attivo ({days}g {hours}h rimanenti). Salda la retta prima della scadenza.',
      'trialExpiredTitle': 'Il Periodo di Prova di 7 Giorni è Scaduto',
      'trialExpiredDesc': 'L\'accesso alle lezioni e all\'archivio video è ora bloccato. Salda la retta per ripristinare l\'accesso VIP.',
      'payTuitionBtn': 'Contatta il Supporto e Paga la Quota (WhatsApp / Telegram)',
      'leadInstructor': 'Docente Principale',
      'classSpecs': 'Specifiche e Calendario della Classe',
      'scheduleInfo': 'Programma e Orari',
      'duration': 'Durata del Corso',
      'classTime': 'Orario di Lezione',
      'classDays': 'Giorni di Lezione',
      'accessChannels': 'Canali di Accesso e Discussione',
      'joinLiveLecture': 'Entra nell\'Aula dal Vivo (Teams)',
      'joinLiveLectureSub': 'Audio, video interattivo e condivisione schermo con il docente',
      'signalCommunity': 'Gruppo della Classe (Signal Community)',
      'signalCommunitySub': 'Confronto con i compagni, dispense e comunicazioni',
      'classLocked': 'Accesso riservato. È richiesta l\'iscrizione con quota saldata.',
      'recordedArchive': 'Archivio delle Lezioni Registrate',
      'recordedArchiveDesc': 'Hai perso la diretta? Tutte le lezioni vengono registrate quotidianamente in alta definizione.',
      'noRecordings': 'Nessuna registrazione ancora caricata per questo corso.',
      'watchSession': 'Guarda Lezione 🎬',
      'nowPlaying': 'In Riproduzione 🎵',
      'session': 'Sessione',
      'minutes': 'min',
      'playbackSpeed': 'Velocità',
      'lockScreen': 'Blocca',
      'unlockScreen': 'Sblocca',
      'screenLocked': 'Schermo bloccato per prevenire tocchi accidentali.',
      'fullscreen': 'Schermo Intero',
      'exitFullscreen': 'Esci Schermo Intero',
      'replay10': '10s Indietro',
      'forward10': '10s Avanti',
      'mute': 'Muto',
      'unmute': 'Attiva Audio',
      'aspectFit': 'Adatta',
      'aspectFill': 'Riempi',
      'watermarkNotice': 'Player Protetto Safi Academy • Download Disattivato',
      'videoError': 'Caricamento dello streaming non riuscito.',
      'retry': 'Riprova',
      'connectingStream': 'Connessione allo streaming...',
      'dateTo': 'al',
      'fullSession': 'Sessione Completa',
      'defaultSchedule': 'Da sabato a mercoledì - 18:30 (Ora di Kabul)',
      'classReviewsTitle': 'Recensioni degli Studenti della Classe',
      'writeClassReview': 'Recensisci questa Classe',
      'noClassReviews': 'Nessuna recensione ancora presente.',
      'beFirstClassReview': 'Sii il primo a recensire!',
      'reviewsCount': 'recensioni verificate',
      'reviewSubmitted': 'Recensione pubblicata con successo!',
    },
    'pt': {
      'classHubTitle': 'Centro de Aulas ao Vivo e Arquivo de Vídeo',
      'liveActiveBadge': '🔴 Aula ao vivo em andamento agora!',
      'liveNextBadge': 'Preparando para a próxima aula ao vivo',
      'enrolledBadge': 'Aluno Matriculado (VIP)',
      'pendingBadge': 'Mensalidade Pendente',
      'trialBadge': '7 Dias de Teste Grátis',
      'trialExpiredBadge': 'Teste Expirado (Bloqueado)',
      'trialBanner': '✨ Seu teste gratuito de 7 dias está ativo ({days}d {hours}h restantes). Efetue o pagamento antes do término.',
      'trialExpiredTitle': 'O Teste Gratuito de 7 Dias Expirou',
      'trialExpiredDesc': 'O acesso às aulas ao vivo e aos vídeos gravados foi bloqueado. Pague a mensalidade para reativar o acesso.',
      'payTuitionBtn': 'Falar com Suporte e Pagar Mensalidade (WhatsApp / Telegram)',
      'leadInstructor': 'Professor Titular',
      'classSpecs': 'Especificações e Cronograma da Turma',
      'scheduleInfo': 'Ementa e Horários',
      'duration': 'Duração do Curso',
      'classTime': 'Horário da Aula',
      'classDays': 'Dias de Aula',
      'accessChannels': 'Canais de Acesso ao Vivo e Discussão',
      'joinLiveLecture': 'Entrar na Sala ao Vivo (Teams)',
      'joinLiveLectureSub': 'Áudio e vídeo interativo com compartilhamento de tela',
      'signalCommunity': 'Grupo da Turma (Comunidade Signal)',
      'signalCommunitySub': 'Interação com colegas, materiais de aula e comunicados',
      'classLocked': 'Acesso restrito. Matrícula confirmada necessária.',
      'recordedArchive': 'Arquivo de Aulas Gravadas',
      'recordedArchiveDesc': 'Perdeu a aula ao vivo? Todas as aulas são gravadas diariamente em alta resolução.',
      'noRecordings': 'Nenhuma gravação postada para esta turma ainda.',
      'watchSession': 'Assistir Aula 🎬',
      'nowPlaying': 'Reproduzindo 🎵',
      'session': 'Sessão',
      'minutes': 'min',
      'playbackSpeed': 'Velocidade',
      'lockScreen': 'Bloquear',
      'unlockScreen': 'Desbloquear',
      'screenLocked': 'Tela bloqueada contra toques acidentais.',
      'fullscreen': 'Tela Cheia',
      'exitFullscreen': 'Sair de Tela Cheia',
      'replay10': '10s Voltar',
      'forward10': '10s Avançar',
      'mute': 'Mudo',
      'unmute': 'Som',
      'aspectFit': 'Ajustar',
      'aspectFill': 'Preencher',
      'watermarkNotice': 'Player Protegido Safi Academy • Download Desativado',
      'videoError': 'Falha ao carregar o vídeo. Verifique a conexão.',
      'retry': 'Tentar Novamente',
      'connectingStream': 'Conectando à transmissão...',
      'dateTo': 'a',
      'fullSession': 'Sessão Completa',
      'defaultSchedule': 'De sábado a quarta-feira - 18:30 (Horário de Cabul)',
      'classReviewsTitle': 'Avaliações dos Alunos da Turma',
      'writeClassReview': 'Avaliar esta Turma',
      'noClassReviews': 'Ainda não há avaliações para esta turma.',
      'beFirstClassReview': 'Seja o primeiro a avaliar!',
      'reviewsCount': 'avaliações verificadas',
      'reviewSubmitted': 'Sua avaliação foi publicada!',
    },
    'ja': {
      'classHubTitle': 'ライブ講義ハブ＆録画アーカイブ',
      'liveActiveBadge': '🔴 ライブ講義が現在進行中です！',
      'liveNextBadge': '次回のライブ講義の準備中',
      'enrolledBadge': '受講登録済み (VIP)',
      'pendingBadge': '受講料確認待ち',
      'trialBadge': '7日間無料体験',
      'trialExpiredBadge': '無料体験終了 (ロック中)',
      'trialBanner': '✨ 7日間の無料体験が有効です (残り {days}日 {hours}時間)。体験期間終了前に受講料をお支払いください。',
      'trialExpiredTitle': '7日間の無料体験期間が終了しました',
      'trialExpiredDesc': 'ライブ講義および録画ビデオへのアクセスが制限されました。継続利用には受講料の納入が必要です。',
      'payTuitionBtn': 'サポートに連絡して受講料を支払う (WhatsApp / Telegram)',
      'leadInstructor': '担当主任講師',
      'classSpecs': '講義概要およびスケジュール',
      'scheduleInfo': 'カリキュラム＆日程',
      'duration': '開講期間',
      'classTime': '講義時間',
      'classDays': '受講曜日',
      'accessChannels': 'ライブ教室およびディスカッション窓口',
      'joinLiveLecture': 'ライブ教室に参加 (Microsoft Teams)',
      'joinLiveLectureSub': '講師とのリアルタイム音声・ビデオ・画面共有',
      'signalCommunity': '受講生グループ (Signal Community)',
      'signalCommunitySub': '受講生同士の交流、講義ノート、最新アナウンス',
      'classLocked': '受講料の納入と受講登録が必要です。',
      'recordedArchive': '講義録画アーカイブ (Recordings)',
      'recordedArchiveDesc': 'ライブを見逃しましたか？毎日の講義は高画質で録画保存されています。',
      'noRecordings': '現在、この講義の録画ビデオはありません。',
      'watchSession': '講義を視聴 🎬',
      'nowPlaying': '再生中 🎵',
      'session': '講義',
      'minutes': '分',
      'playbackSpeed': '再生速度',
      'lockScreen': 'ロック',
      'unlockScreen': 'ロック解除',
      'screenLocked': '誤操作防止のため画面がロックされました。',
      'fullscreen': '全画面表示',
      'exitFullscreen': '全画面を終了',
      'replay10': '10秒戻る',
      'forward10': '10秒進む',
      'mute': '消音',
      'unmute': '音声オン',
      'aspectFit': '画面に合わせる',
      'aspectFill': '画面いっぱいに表示',
      'watermarkNotice': '保護された Safi Academy プレイヤー • ダウンロード禁止',
      'videoError': '動画の読み込みに失敗しました。接続をご確認ください。',
      'retry': '再試行',
      'connectingStream': 'ストリームに接続中...',
      'dateTo': '〜',
      'fullSession': '全セッション',
      'defaultSchedule': '土曜日〜水曜日 - 18:30（カブール時間）',
      'classReviewsTitle': '受講生によるクラスの評価とレビュー',
      'writeClassReview': 'クラスのレビューを書く',
      'noClassReviews': 'このクラスのレビューはまだありません。',
      'beFirstClassReview': '最初のレビューを投稿しましょう！',
      'reviewsCount': '件の認証済みレビュー',
      'reviewSubmitted': 'レビューを送信しました！',
    },
    'ko': {
      'classHubTitle': '라이브 클래스 허브 및 녹화 보관소',
      'liveActiveBadge': '🔴 라이브 강의가 지금 진행 중입니다!',
      'liveNextBadge': '다음 라이브 강의 준비 중',
      'enrolledBadge': '등록된 수강생 (VIP)',
      'pendingBadge': '수강료 확인 대기 중',
      'trialBadge': '7일 무료 체험',
      'trialExpiredBadge': '체험 종료 (잠김)',
      'trialBanner': '✨ 7일 무료 체험이 진행 중입니다 (남은 시간: {days}일 {hours}시간). 체험 종료 전 수강료를 납부해 주세요.',
      'trialExpiredTitle': '7일 무료 체험 기간이 만료되었습니다',
      'trialExpiredDesc': '라이브 강의 및 녹화 영상 접근이 제한되었습니다. 영구 VIP 접근을 위해 수강료를 결제해 주세요.',
      'payTuitionBtn': '고객센터 문의 및 수강료 납부 (WhatsApp / Telegram)',
      'leadInstructor': '전담 책임 교수',
      'classSpecs': '강의 상세 및 일정',
      'scheduleInfo': '커리큘럼 및 시간표',
      'duration': '수강 기간',
      'classTime': '수업 시간',
      'classDays': '수업 요일',
      'accessChannels': '라이브 강의실 및 소통 채널',
      'joinLiveLecture': '라이브 강의실 입장 (Microsoft Teams)',
      'joinLiveLectureSub': '강사와 실시간 음성, 화상 및 화면 공유',
      'signalCommunity': '클래스 토론방 (Signal 커뮤니티)',
      'signalCommunitySub': '학우들과의 소통, 수업 자료 및 실시간 공지',
      'classLocked': '수강 권한이 제한되어 있습니다. 수강료 확인이 필요합니다.',
      'recordedArchive': '녹화 강의 보관소 (Recordings)',
      'recordedArchiveDesc': '라이브 방송을 놓치셨나요? 모든 강의는 매일 고화질로 녹화되어 보관됩니다.',
      'noRecordings': '아직 등록된 녹화 영상이 없습니다.',
      'watchSession': '강의 시청 🎬',
      'nowPlaying': '현재 재생 중 🎵',
      'session': '회차',
      'minutes': '분',
      'playbackSpeed': '배속',
      'lockScreen': '화면 잠금',
      'unlockScreen': '잠금 해제',
      'screenLocked': '오작동 방지를 위해 화면이 잠겼습니다.',
      'fullscreen': '전체 화면',
      'exitFullscreen': '전체 화면 해제',
      'replay10': '10초 뒤로',
      'forward10': '10초 앞으로',
      'mute': '음소거',
      'unmute': '소리 켜기',
      'aspectFit': '화면 맞춤',
      'aspectFill': '화면 채우기',
      'watermarkNotice': '보호된 Safi Academy 플레이어 • 다운로드 불가',
      'videoError': '동영상 스트림을 불러오지 못했습니다. 연결을 확인하세요.',
      'retry': '다시 시도',
      'connectingStream': '스트림 연결 중...',
      'dateTo': '~',
      'fullSession': '전체 강의',
      'defaultSchedule': '토요일~수요일 - 18:30 (카불 시간)',
      'classReviewsTitle': '수강생 실제 강의 평가 및 후기',
      'writeClassReview': '수강 후기 작성',
      'noClassReviews': '이 반에 등록된 후기가 아직 없습니다.',
      'beFirstClassReview': '첫 번째 후기를 작성해 보세요!',
      'reviewsCount': '개의 검증된 실제 후기',
      'reviewSubmitted': '후기가 성공적으로 등록되었습니다!',
    },
    'nl': {
      'classHubTitle': 'Live Klas Hub & Opname Archief',
      'liveActiveBadge': '🔴 Live les is nu bezig!',
      'liveNextBadge': 'Voorbereiden op volgende live les',
      'enrolledBadge': 'Ingeschreven Student (VIP)',
      'pendingBadge': 'Betaling In Behandeling',
      'trialBadge': '7 Dagen Proefles',
      'trialExpiredBadge': 'Proefles Verlopen (Vergrendeld)',
      'trialBanner': '✨ Uw 7-daagse proefperiode is actief ({days}d {hours}u resterend). Voldoe het lesgeld vóór afloop.',
      'trialExpiredTitle': '7-daagse Proefperiode is Verlopen',
      'trialExpiredDesc': 'Toegang tot de live lessen en video\'s is geblokkeerd. Voldoe het lesgeld om toegang te herstellen.',
      'payTuitionBtn': 'Contact opnemen & Lesgeld betalen (WhatsApp / Telegram)',
      'leadInstructor': 'Hoofddocent',
      'classSpecs': 'Les Specificaties & Rooster',
      'scheduleInfo': 'Leerplan & Tijden',
      'duration': 'Cursusduur',
      'classTime': 'Lestijd',
      'classDays': 'Lesdagen',
      'accessChannels': 'Toegangskanalen voor Live Les & Discussie',
      'joinLiveLecture': 'Deelnemen aan Live Les (Teams)',
      'joinLiveLectureSub': 'Interactieve audio, video en scherm delen met de docent',
      'signalCommunity': 'Klasgroep (Signal Community)',
      'signalCommunitySub': 'Contact met medestudenten, lesmateriaal en meldingen',
      'classLocked': 'Toegang beperkt. Inschrijving en lesgeld vereist.',
      'recordedArchive': 'Archief van Opgenomen Lessen',
      'recordedArchiveDesc': 'Live les gemist? Alle lessen worden dagelijks opgenomen in hoge resolutie.',
      'noRecordings': 'Er zijn nog geen opnames beschikbaar voor deze klas.',
      'watchSession': 'Les Bekijken 🎬',
      'nowPlaying': 'Nu Spelend 🎵',
      'session': 'Sessie',
      'minutes': 'min',
      'playbackSpeed': 'Snelheid',
      'lockScreen': 'Vergrendelen',
      'unlockScreen': 'Ontgrendelen',
      'screenLocked': 'Scherm vergrendeld tegen onbedoelde aanraking.',
      'fullscreen': 'Volledig Scherm',
      'exitFullscreen': 'Verlaten',
      'replay10': '10s Terug',
      'forward10': '10s Verder',
      'mute': 'Dempen',
      'unmute': 'Geluid Aan',
      'aspectFit': 'Passend Maken',
      'aspectFill': 'Scherm Vullen',
      'watermarkNotice': 'Beveiligde Safi Academy Speler • Download Uitgeschakeld',
      'videoError': 'Kan videostream niet laden. Controleer de verbinding.',
      'retry': 'Opnieuw',
      'connectingStream': 'Verbinden met stream...',
      'dateTo': 'tot',
      'fullSession': 'Volledige Sessie',
      'defaultSchedule': 'Zaterdag t/m Woensdag - 18:30 (Kabul Tijd)',
      'classReviewsTitle': 'Studentenbeoordelingen van deze klas',
      'writeClassReview': 'Schrijf een review',
      'noClassReviews': 'Nog geen reviews voor deze klas.',
      'beFirstClassReview': 'Wees de eerste die een review schrijft!',
      'reviewsCount': 'geverifieerde beoordelingen',
      'reviewSubmitted': 'Uw review is geplaatst!',
    },
    'uz': {
      'classHubTitle': 'Jonli Dars Markazi va Video Arxivi',
      'liveActiveBadge': '🔴 Jonli dars hozir davom etmoqda!',
      'liveNextBadge': 'Keyingi jonli darsga tayyorgarlik',
      'enrolledBadge': 'Rasmiy Talaba (VIP)',
      'pendingBadge': 'Toʻlov kutilmoqda',
      'trialBadge': '7 Kunlik Bepul Sinov',
      'trialExpiredBadge': 'Sinov Muddati Tugadi (Qulflangan)',
      'trialBanner': '✨ 7 kunlik bepul sinov muddati faol ({days} kun {hours} soat qoldi). Muddat tugashidan oldin toʻlovni amalga oshiring.',
      'trialExpiredTitle': '7 Kunlik Sinov Muddati Tugadi',
      'trialExpiredDesc': 'Jonli darslar va video arxiviga kirish cheklandi. Doimiy kirish uchun kurs toʻlovini amalga oshiring.',
      'payTuitionBtn': 'Ma\'muriyat bilan bog\'lanish va to\'lov (WhatsApp / Telegram)',
      'leadInstructor': 'Bosh Oʻqituvchi',
      'classSpecs': 'Dars Tafsilotlari va Jadvali',
      'scheduleInfo': 'Dars Jadvali',
      'duration': 'Kurs Davomiyligi',
      'classTime': 'Dars Vaqti',
      'classDays': 'Dars Kunlari',
      'accessChannels': 'Jonli Dars va Muloqot Kanallari',
      'joinLiveLecture': 'Jonli Darsxonaga Kirish (Teams)',
      'joinLiveLectureSub': 'Oʻqituvchi bilan jonli ovozli, videoli va ekranli muloqot',
      'signalCommunity': 'Sinf Guruhi (Signal Jamiyati)',
      'signalCommunitySub': 'Kursdoshlar bilan muloqot, dars materiallari va eʼlonlar',
      'classLocked': 'Kirish cheklangan. Roʻyxatdan oʻtish va toʻlov tasdigʻi talab qilinadi.',
      'recordedArchive': 'Yozib Olingan Darslar Arxivi',
      'recordedArchiveDesc': 'Jonli darsni oʻtkazib yubordingizmi? Barcha darslar har kuni yuqori sifatda yozib olinadi.',
      'noRecordings': 'Hozircha bu guruh uchun yozuv yuklanmagan.',
      'watchSession': 'Darsni Koʻrish 🎬',
      'nowPlaying': 'Ijro etilmoqda 🎵',
      'session': 'Dars',
      'minutes': 'daq',
      'playbackSpeed': 'Tezlik',
      'lockScreen': 'Qulflash',
      'unlockScreen': 'Qulfdan Chiqarish',
      'screenLocked': 'Tasodifiy bosilishlarning oldini olish uchun ekran qulflandi.',
      'fullscreen': 'Toʻliq Ekran',
      'exitFullscreen': 'Toʻliq Ekranni Yopish',
      'replay10': '10s Orqaga',
      'forward10': '10s Oldinga',
      'mute': 'Ovozsiz',
      'unmute': 'Ovozli',
      'aspectFit': 'Moslashtirish',
      'aspectFill': 'Toʻldirish',
      'watermarkNotice': 'Himoyalangan Safi Academy Pleyeri • Yuklab olish taqiqlangan',
      'videoError': 'Videoni yuklab boʻlmadi. Internetni tekshiring.',
      'retry': 'Qayta urinish',
      'connectingStream': 'Oqimga ulanmoqda...',
      'dateTo': 'dan ... gacha',
      'fullSession': 'Toʻliq dars',
      'defaultSchedule': 'Shanbadan Chorshanbagacha - 18:30 (Kobul vaqti)',
      'classReviewsTitle': 'Guruh bo\'yicha talabalar fikrlari',
      'writeClassReview': 'Fikr bildirish',
      'noClassReviews': 'Hali fikrlar bildirilmagan.',
      'beFirstClassReview': 'Birinchi bo\'lib fikr bildiring!',
      'reviewsCount': 'talaba fikrlari',
      'reviewSubmitted': 'Fikringiz muvaffaqiyatli saqlandi!',
    },
    'id': {
      'classHubTitle': 'Pusat Kelas Langsung & Arsip Rekaman',
      'liveActiveBadge': '🔴 Kuliah Langsung Sedang Berlangsung!',
      'liveNextBadge': 'Mempersiapkan Sesi Langsung Berikutnya',
      'enrolledBadge': 'Siswa Terdaftar (VIP)',
      'pendingBadge': 'Menunggu Konfirmasi Biaya',
      'trialBadge': 'Uji Coba Gratis 7 Hari',
      'trialExpiredBadge': 'Uji Coba Berakhir (Terkunci)',
      'trialBanner': '✨ Uji coba gratis 7 hari Anda aktif (tersisa {days}h {hours}j). Harap bayar biaya kursus sebelum masa uji coba berakhir.',
      'trialExpiredTitle': 'Masa Uji Coba 7 Hari Telah Berakhir',
      'trialExpiredDesc': 'Akses ke ruang kelas langsung dan arsip rekaman dibatasi. Silakan selesaikan biaya untuk membuka akses permanen.',
      'payTuitionBtn': 'Hubungi Admin & Bayar Biaya (WhatsApp / Telegram)',
      'leadInstructor': 'Instruktur Utama',
      'classSpecs': 'Spesifikasi & Jadwal Kelas',
      'scheduleInfo': 'Silabus & Jadwal',
      'duration': 'Durasi Kursus',
      'classTime': 'Waktu Sesi',
      'classDays': 'Hari Kelas',
      'accessChannels': 'Saluran Masuk Kelas Langsung & Diskusi',
      'joinLiveLecture': 'Masuk Ruang Kelas Langsung (Teams)',
      'joinLiveLectureSub': 'Interaksi suara, video, dan berbagi layar langsung dengan pengajar',
      'signalCommunity': 'Grup Diskusi Kelas (Signal Community)',
      'signalCommunitySub': 'Interaksi sesama siswa, materi pelajaran, dan pengumuman',
      'classLocked': 'Akses dibatasi. Pembayaran biaya pendaftaran diperlukan.',
      'recordedArchive': 'Arsip Rekaman Kuliah Kelas',
      'recordedArchiveDesc': 'Ketinggalan siaran langsung? Semua sesi direkam setiap hari dalam resolusi tinggi.',
      'noRecordings': 'Belum ada rekaman sesi yang diunggah untuk kelas ini.',
      'watchSession': 'Tonton Kuliah 🎬',
      'nowPlaying': 'Sedang Diputar 🎵',
      'session': 'Sesi',
      'minutes': 'menit',
      'playbackSpeed': 'Kecepatan',
      'lockScreen': 'Kunci Layar',
      'unlockScreen': 'Buka Kunci',
      'screenLocked': 'Layar dikunci untuk mencegah sentuhan tidak sengaja.',
      'fullscreen': 'Layar Penuh',
      'exitFullscreen': 'Keluar Layar Penuh',
      'replay10': '10 dtk Mundur',
      'forward10': '10 dtk Maju',
      'mute': 'Bisukan',
      'unmute': 'Bunyikan',
      'aspectFit': 'Sesuaikan Layar',
      'aspectFill': 'Penuhi Layar',
      'watermarkNotice': 'Pemutar Safi Academy Terlindungi • Pengunduhan Dinonaktifkan',
      'videoError': 'Gagal memuat streaming video. Periksa koneksi internet.',
      'retry': 'Coba Lagi',
      'connectingStream': 'Menghubungkan ke streaming...',
      'dateTo': 'sampai',
      'fullSession': 'Sesi Penuh',
      'defaultSchedule': 'Sabtu hingga Rabu - 18:30 (Waktu Kabul)',
      'classReviewsTitle': 'Ulasan & Penilaian Siswa untuk Kelas Ini',
      'writeClassReview': 'Beri Penilaian Kelas',
      'noClassReviews': 'Belum ada ulasan untuk kelas ini.',
      'beFirstClassReview': 'Jadilah siswa pertama yang mengulas kelas ini!',
      'reviewsCount': 'ulasan terverifikasi dari siswa kelas',
      'reviewSubmitted': 'Ulasan Anda berhasil dikirim!',
    },
  };

  static String get(String key, [BuildContext? context]) {
    String lang = 'en';
    if (context != null) {
      try {
        lang = Localizations.localeOf(context).languageCode;
      } catch (_) {
        lang = LanguageService.instance.currentLanguageCode;
      }
    } else {
      lang = LanguageService.instance.currentLanguageCode;
    }

    final selected = _dict[lang] ?? _dict['en'] ?? _dict['fa'] ?? {};
    return selected[key] ?? _dict['en']?[key] ?? _dict['fa']?[key] ?? key;
  }
}

// ==========================================
// 📹 CLASS RECORDING MODEL
// ==========================================

class ClassRecordingItem {
  final String id;
  final String classGroupId;
  final String title;
  final String? description;
  final String videoUrl;
  final int? durationMinutes;
  final int? sessionNumber;
  final String? recordedAt;

  ClassRecordingItem({
    required this.id,
    required this.classGroupId,
    required this.title,
    this.description,
    required this.videoUrl,
    this.durationMinutes,
    this.sessionNumber,
    this.recordedAt,
  });

  factory ClassRecordingItem.fromMap(Map<String, dynamic> map) {
    final title = map['title']?.toString();
    final sessionNum = map['session_number'] is int
        ? map['session_number'] as int
        : (int.tryParse(map['session_number']?.toString() ?? '') ?? 1);

    return ClassRecordingItem(
      id: map['id']?.toString() ?? '',
      classGroupId: map['class_group_id']?.toString() ?? '',
      title: title != null && title.isNotEmpty
          ? title
          : "${_ClassStrings.get('session')} $sessionNum",
      description: map['description']?.toString(),
      videoUrl: map['video_url']?.toString() ?? '',
      durationMinutes: map['duration_minutes'] is int
          ? map['duration_minutes'] as int
          : int.tryParse(map['duration_minutes']?.toString() ?? ''),
      sessionNumber: sessionNum,
      recordedAt: map['recorded_at']?.toString(),
    );
  }
}

// ==========================================
// 🚀 STUDENT CLASS DETAIL SCREEN
// ==========================================

class StudentClassDetailScreen extends StatefulWidget {
  final Map<String, dynamic> classData;
  final bool isPaid;

  const StudentClassDetailScreen({
    super.key,
    required this.classData,
    required this.isPaid,
  });

  @override
  State<StudentClassDetailScreen> createState() =>
      _StudentClassDetailScreenState();
}

class _StudentClassDetailScreenState extends State<StudentClassDetailScreen> {
  final supabase = Supabase.instance.client;

  // وضعیت عضویت، پرداخت و تریل ۷ روزه
  late bool _isPaid;
  bool _isTrial = false;
  bool _isTrialExpired = false;
  int _trialDaysLeft = 0;
  int _trialHoursLeft = 0;

  List<ClassRecordingItem> _recordings = [];
  bool _isLoadingRecordings = true;
  ClassRecordingItem? _activeRecording;

  // نظرات واقعی صنف (class_reviews)
  List<Map<String, dynamic>> _classReviews = [];
  double? _classAverageRating;
  bool _isLoadingReviews = true;
  bool _isSubmittingClassReview = false;

  // Ultra-luxurious Color Palette
  static const Color brandPrimary = Color(0xFF6C5CE7);
  static const Color brandDark = Color(0xFF4834D4);
  static const Color cardSurface = Color(0xFFFFFFFF);
  static const Color surfaceWhite = Color(0xFFF8F9FE);
  static const Color textDark = Color(0xFF0F172A);
  static const Color textGrey = Color(0xFF64748B);
  static const Color cardBorder = Color(0xFFE2E8F0);
  static const Color emeraldGreen = Color(0xFF10B981);
  static const Color amberWarning = Color(0xFFF59E0B);
  static const Color roseDanger = Color(0xFFEF4444);

  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _isPaid = widget.isPaid;
    _checkMembershipAndTrial();
    _fetchClassReviews();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  // بررسی وضعیت ۷ روز تریل و ثبت‌نام در جدول class_students
  Future<void> _checkMembershipAndTrial() async {
    final user = supabase.auth.currentUser;
    final classId = widget.classData['id'];
    if (user == null || classId == null) {
      if (_isPaid) {
        _fetchRecordings();
      } else {
        setState(() => _isLoadingRecordings = false);
      }
      return;
    }

    try {
      final membership = await supabase
          .from('class_students')
          .select('id, is_paid, is_trial, trial_ends_at, trial_notified_at')
          .eq('class_group_id', classId)
          .eq('student_id', user.id)
          .maybeSingle();

      if (membership != null) {
        final paid = membership['is_paid'] == true;
        final trial = membership['is_trial'] == true;
        DateTime? trialEnd = membership['trial_ends_at'] != null
            ? DateTime.tryParse(membership['trial_ends_at'].toString())
            : null;

        final now = DateTime.now();
        bool expired = false;
        int days = 0;
        int hours = 0;

        if (!paid && trial && trialEnd != null) {
          if (now.isAfter(trialEnd)) {
            expired = true;
            // ⚠️ تریل ۷ روزه به پایان رسیده است!
            // تابع Postgres را جهت قفل دیتابیس و ارسال پیام انقضا به ادمین در تلگرام فراخوانی می‌کنیم
            TelegramAcademyService.instance.checkAndExpireTrialsAndNotify();
          } else {
            final diff = trialEnd.difference(now);
            days = diff.inDays;
            hours = diff.inHours.remainder(24);
          }
        }

        if (mounted) {
          setState(() {
            _isPaid = paid;
            _isTrial = trial && !expired;
            _isTrialExpired = expired;
            _trialDaysLeft = days;
            _trialHoursLeft = hours;
          });

          if (_isPaid || _isTrial) {
            _fetchRecordings();
          } else {
            setState(() => _isLoadingRecordings = false);
          }
        }
      } else {
        if (_isPaid) {
          _fetchRecordings();
        } else {
          setState(() => _isLoadingRecordings = false);
        }
      }
    } catch (e) {
      debugPrint("Error checking membership & trial: $e");
      if (_isPaid) {
        _fetchRecordings();
      } else {
        setState(() => _isLoadingRecordings = false);
      }
    }
  }

  // واکشی ۱۰۰٪ واقعی نظرات از جدول class_reviews (بدون هیچ داده دمو)
  Future<void> _fetchClassReviews() async {
    final classId = widget.classData['id'];
    if (classId == null) {
      setState(() => _isLoadingReviews = false);
      return;
    }

    try {
      final res = await supabase
          .from('class_reviews')
          .select('id, rating, comment_text, created_at, student_id')
          .eq('class_group_id', classId)
          .eq('is_approved', true)
          .order('created_at', ascending: false);

      final list = List<Map<String, dynamic>>.from(res as List);
      final studentIds = list
          .map((e) => e['student_id']?.toString())
          .whereType<String>()
          .toSet()
          .toList();

      Map<String, Map<String, dynamic>> profilesMap = {};
      if (studentIds.isNotEmpty) {
        try {
          final profilesRes = await supabase
              .from('profiles')
              .select('id, first_name, last_name, avatar_url')
              .filter('id', 'in', studentIds);
          for (var p in profilesRes as List) {
            profilesMap[p['id'].toString()] = p as Map<String, dynamic>;
          }
        } catch (_) {}
      }

      for (var r in list) {
        final sId = r['student_id']?.toString();
        if (sId != null && profilesMap.containsKey(sId)) {
          r['profile'] = profilesMap[sId];
        }
      }

      double? avg;
      if (list.isNotEmpty) {
        final sum = list.fold<num>(
          0,
          (prev, curr) => prev + (curr['rating'] as num? ?? 5),
        );
        avg = sum / list.length;
      }

      if (mounted) {
        setState(() {
          _classReviews = list;
          _classAverageRating = avg;
          _isLoadingReviews = false;
        });
      }
    } catch (e) {
      debugPrint("Class reviews fetch error: $e");
      if (mounted) setState(() => _isLoadingReviews = false);
    }
  }

  void _showAddClassReviewSheet() {
    final user = supabase.auth.currentUser;
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    if (user == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            isRtl
                ? "برای ثبت نظر، لطفاً ابتدا وارد حساب کاربری خود شوید."
                : "Please log in first to write a review.",
          ),
          backgroundColor: roseDanger,
        ),
      );
      return;
    }

    int selectedRating = 5;
    final commentController = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setSheetState) {
            return Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom,
              ),
              child: Container(
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
                ),
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Container(
                        width: 40,
                        height: 4,
                        decoration: BoxDecoration(
                          color: Colors.grey[300],
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: brandPrimary.withValues(alpha: 0.12),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.rate_review_rounded,
                            color: brandPrimary,
                            size: 24,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            _ClassStrings.get('writeClassReview', context),
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w900,
                              color: textDark,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(5, (starIdx) {
                          final ratingValue = starIdx + 1;
                          final isFilled = ratingValue <= selectedRating;
                          return IconButton(
                            iconSize: 36,
                            icon: Icon(
                              isFilled ? Icons.star_rounded : Icons.star_outline_rounded,
                              color: isFilled ? Colors.amber : Colors.grey[300],
                            ),
                            onPressed: () {
                              setSheetState(() => selectedRating = ratingValue);
                            },
                          );
                        }),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      isRtl ? "کیفیت تدریس استاد، نظم جلسات و تعامل صنف:" : "Your feedback on this class:",
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: textGrey,
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: commentController,
                      maxLines: 4,
                      style: const TextStyle(color: textDark, fontSize: 13),
                      decoration: InputDecoration(
                        hintText: isRtl
                            ? "توضیحات و تجارب خود از شرکت در این کلاس را بنویسید..."
                            : "Share your experience about live sessions, instructor clarity...",
                        hintStyle: const TextStyle(color: textGrey, fontSize: 12),
                        filled: true,
                        fillColor: cardBorder.withValues(alpha: 0.6),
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
                          borderSide: const BorderSide(color: brandPrimary, width: 1.5),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: brandPrimary,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          elevation: 0,
                        ),
                        onPressed: _isSubmittingClassReview
                            ? null
                            : () async {
                                if (commentController.text.trim().isEmpty) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        isRtl
                                            ? "لطفاً متن نظر خود را وارد کنید."
                                            : "Please write your review comment.",
                                      ),
                                      backgroundColor: roseDanger,
                                    ),
                                  );
                                  return;
                                }

                                Navigator.pop(ctx);
                                setState(() => _isSubmittingClassReview = true);

                                try {
                                  await supabase.from("class_reviews").upsert({
                                    "class_group_id": widget.classData['id'],
                                    "student_id": user.id,
                                    "rating": selectedRating,
                                    "comment_text": commentController.text.trim(),
                                    "is_approved": true,
                                  });

                                  await _fetchClassReviews();

                                  if (mounted) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(_ClassStrings.get('reviewSubmitted', context)),
                                        backgroundColor: emeraldGreen,
                                      ),
                                    );
                                  }
                                } catch (e) {
                                  debugPrint("Class review submit error: $e");
                                  if (mounted) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text("Error: $e"),
                                        backgroundColor: roseDanger,
                                      ),
                                    );
                                  }
                                } finally {
                                  if (mounted) setState(() => _isSubmittingClassReview = false);
                                }
                              },
                        child: Text(
                          isRtl ? "ارسال و ثبت نظر" : "Submit Class Review",
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  Future<void> _fetchRecordings() async {
    final classId = widget.classData['id'];
    if (classId == null) {
      setState(() => _isLoadingRecordings = false);
      return;
    }

    try {
      final res = await supabase
          .from('class_recordings')
          .select('*')
          .eq('class_group_id', classId)
          .order('session_number', ascending: true);

      if (mounted) {
        final list = (res as List)
            .map((item) => ClassRecordingItem.fromMap(item as Map<String, dynamic>))
            .toList();

        setState(() {
          _recordings = list;
          _isLoadingRecordings = false;
        });
      }
    } catch (e) {
      debugPrint('Error fetching class recordings: $e');
      if (mounted) setState(() => _isLoadingRecordings = false);
    }
  }

  void _selectRecording(ClassRecordingItem recording) {
    HapticFeedback.mediumImpact();
    setState(() {
      _activeRecording = recording;
    });

    if (_scrollController.hasClients) {
      _scrollController.animateTo(
        0,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    }
  }

  void _closePlayer() {
    HapticFeedback.lightImpact();
    setState(() {
      _activeRecording = null;
    });
  }

  Future<void> _launchURL(String urlString) async {
    final Uri url = Uri.parse(urlString);
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      debugPrint('Could not launch $urlString');
    }
  }

  void _openTuitionPaymentSupport() {
    // باز کردن پشتیبانی تلگرام / واتساپ آکادمی جهت پرداخت شهریه دوره
    _launchURL("https://t.me/safiacademy_bot");
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<Locale>(
      valueListenable: LanguageService.instance.localeNotifier,
      builder: (context, currentLocale, _) {
        final className = widget.classData['class_name'] ?? 'Class Details';
        final rawSchedule = widget.classData['schedule_info'];
        final scheduleInfo = (rawSchedule != null && rawSchedule.toString().trim().isNotEmpty)
            ? rawSchedule.toString()
            : _ClassStrings.get('defaultSchedule', context);
        final startDate = widget.classData['start_date'] ?? 'TBD';
        final endDate = widget.classData['end_date'] ?? 'TBD';
        final classTime = widget.classData['class_time'] ?? '';
        final classDays = widget.classData['class_days'] ?? '';
        final meetingLink = widget.classData['meeting_link'];
        final signalLink = widget.classData['signal_group_link'];
        final bool isActive = widget.classData['is_active'] == true;

        final teacherObj = widget.classData['teacher'];
        final teacherName = teacherObj is Map
            ? "${teacherObj['first_name'] ?? ''} ${teacherObj['last_name'] ?? ''}".trim()
            : "Shaheen Safi (${_ClassStrings.get('leadInstructor', context)})";

        final currentUserId = supabase.auth.currentUser?.id ?? 'STUDENT';
        final bool hasAccess = _isPaid || _isTrial;

        final screenWidth = MediaQuery.of(context).size.width;
        final isTablet = screenWidth >= 800;

        final videoOrHero = (hasAccess && _activeRecording != null)
            ? AcademyVlcVideoPlayer(
                key: ValueKey(_activeRecording!.id),
                videoUrl: _activeRecording!.videoUrl,
                title: _activeRecording!.title,
                subtitle: className,
                studentWatermark: currentUserId.substring(0, 8).toUpperCase(),
                onClose: _closePlayer,
              )
            : _buildClassHeroBanner(
                context: context,
                className: className,
                teacherName: teacherName,
                isActive: isActive,
              );

        final liveAccessSection = _buildLiveAccessSection(
          context: context,
          meetingLink: meetingLink,
          signalLink: signalLink,
          isActive: isActive,
          hasAccess: hasAccess,
        );

        final classSpecsSection = _buildClassSpecifications(
          context: context,
          scheduleInfo: scheduleInfo,
          startDate: startDate,
          endDate: endDate,
          classTime: classTime,
          classDays: classDays,
        );

        final recordingsSection = _buildRecordingsArchiveSection(context, hasAccess: hasAccess);
        final reviewsSection = _buildClassReviewsSection(context);

        return Scaffold(
          backgroundColor: surfaceWhite,
          appBar: AppBar(
            backgroundColor: cardSurface,
            elevation: 0,
            scrolledUnderElevation: 1,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 18),
              color: textDark,
              onPressed: () => Navigator.pop(context),
            ),
            title: Text(
              _ClassStrings.get('classHubTitle', context),
              style: const TextStyle(
                color: textDark,
                fontSize: 15,
                fontWeight: FontWeight.w900,
              ),
            ),
            centerTitle: false,
            actions: [
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: (_isPaid
                          ? emeraldGreen
                          : (_isTrial ? brandPrimary : roseDanger))
                      .withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: (_isPaid
                            ? emeraldGreen
                            : (_isTrial ? brandPrimary : roseDanger))
                        .withValues(alpha: 0.3),
                  ),
                ),
                child: Text(
                  _isPaid
                      ? _ClassStrings.get('enrolledBadge', context)
                      : (_isTrial
                          ? "${_ClassStrings.get('trialBadge', context)} ($_trialDaysLeft d)"
                          : (_isTrialExpired
                              ? _ClassStrings.get('trialExpiredBadge', context)
                              : _ClassStrings.get('pendingBadge', context))),
                  style: TextStyle(
                    color: _isPaid
                        ? emeraldGreen
                        : (_isTrial ? brandPrimary : roseDanger),
                    fontSize: 10,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
            ],
          ),
          body: SingleChildScrollView(
            controller: _scrollController,
            padding: EdgeInsets.symmetric(
              horizontal: isTablet ? 24 : 16,
              vertical: isTablet ? 20 : 16,
            ),
            physics: const BouncingScrollPhysics(),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1200),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ==========================================
                    // ⚠️ بنر تریل فعال ۷ روزه یا قفل انقضای تریل
                    // ==========================================
                    if (_isTrialExpired) ...[
                      _buildTrialExpiredCard(context),
                      const SizedBox(height: 20),
                    ] else if (_isTrial) ...[
                      _buildTrialActiveBanner(context),
                      const SizedBox(height: 20),
                    ],

                    if (isTablet)
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // چپ: پلیر یا هیرو، آرشیو ویدیوها، و نظرات
                          Expanded(
                            flex: 6,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                videoOrHero,
                                const SizedBox(height: 24),
                                recordingsSection,
                                const SizedBox(height: 32),
                                reviewsSection,
                              ],
                            ),
                          ),
                          const SizedBox(width: 24),
                          // راست: دسترسی لایو و مشخصات صنف
                          Expanded(
                            flex: 4,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                liveAccessSection,
                                const SizedBox(height: 24),
                                classSpecsSection,
                              ],
                            ),
                          ),
                        ],
                      )
                    else ...[
                      // ==========================================
                      // 🎬 ۱. اختصاصی: پلیر VLC همه‌کاره با استایل سینمایی یا هیرو
                      // ==========================================
                      videoOrHero,
                      const SizedBox(height: 20),

                      // ==========================================
                      // 🚪 ۲. دسترسی به صنف آنلاین زنده (Microsoft Teams / Signal)
                      // ==========================================
                      liveAccessSection,
                      const SizedBox(height: 24),

                      // ==========================================
                      // 📑 ۳. مشخصات کامل و زمانبندی صنف
                      // ==========================================
                      classSpecsSection,
                      const SizedBox(height: 28),

                      // ==========================================
                      // 📹 ۴. آرشیو ویدیوهای ضبط‌شده کلاس (Class Recordings)
                      // ==========================================
                      recordingsSection,
                      const SizedBox(height: 32),

                      // ==========================================
                      // 🌟 ۵. بخش نظرات و ارزیابی ۱۰۰٪ واقعی صنف (class_reviews)
                      // ==========================================
                      reviewsSection,
                    ],
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  // ==========================================
  // ⏳ بنر تریل فعال ۷ روزه
  // ==========================================
  Widget _buildTrialActiveBanner(BuildContext context) {
    final bannerText = _ClassStrings.get('trialBanner', context)
        .replaceAll('{days}', '$_trialDaysLeft')
        .replaceAll('{hours}', '$_trialHoursLeft');

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            brandPrimary.withValues(alpha: 0.12),
            const Color(0xFF6366F1).withValues(alpha: 0.08),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: brandPrimary.withValues(alpha: 0.4), width: 1.5),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: brandPrimary.withValues(alpha: 0.2),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.timer_rounded, color: brandPrimary, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              bannerText,
              style: const TextStyle(
                color: textDark,
                fontSize: 11.5,
                fontWeight: FontWeight.w700,
                height: 1.45,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================
  // ⛔ کارت قفل انقضای تریل ۷ روزه و ارسال هشدار تلگرام
  // ==========================================
  Widget _buildTrialExpiredCard(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: cardSurface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: roseDanger.withValues(alpha: 0.5), width: 1.8),
        boxShadow: [
          BoxShadow(
            color: roseDanger.withValues(alpha: 0.08),
            blurRadius: 18,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: roseDanger.withValues(alpha: 0.12),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.lock_clock_rounded, color: roseDanger, size: 36),
          ),
          const SizedBox(height: 14),
          Text(
            _ClassStrings.get('trialExpiredTitle', context),
            style: const TextStyle(
              color: roseDanger,
              fontSize: 15,
              fontWeight: FontWeight.w900,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            _ClassStrings.get('trialExpiredDesc', context),
            style: const TextStyle(
              color: textGrey,
              fontSize: 11.5,
              fontWeight: FontWeight.w600,
              height: 1.5,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 18),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: roseDanger,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                elevation: 0,
              ),
              icon: const Icon(Icons.payment_rounded, size: 18),
              label: Text(
                _ClassStrings.get('payTuitionBtn', context),
                style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 11.5),
                textAlign: TextAlign.center,
              ),
              onPressed: _openTuitionPaymentSupport,
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================
  // 🌟 CLASS HERO BANNER
  // ==========================================
  Widget _buildClassHeroBanner({
    required BuildContext context,
    required String className,
    required String teacherName,
    required bool isActive,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF1E1B4B), Color(0xFF312E81), Color(0xFF4338CA)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(26),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF312E81).withValues(alpha: 0.35),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: (isActive ? roseDanger : emeraldGreen)
                      .withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: (isActive ? roseDanger : emeraldGreen)
                        .withValues(alpha: 0.4),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 7,
                      height: 7,
                      decoration: BoxDecoration(
                        color: isActive ? roseDanger : emeraldGreen,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      isActive
                          ? _ClassStrings.get('liveActiveBadge', context)
                          : _ClassStrings.get('liveNextBadge', context),
                      style: TextStyle(
                        color: isActive ? Colors.white : emeraldGreen,
                        fontSize: 10,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.12),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.videocam_rounded,
                  color: Colors.white,
                  size: 18,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            className,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w900,
              height: 1.3,
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.18),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.verified_user_rounded,
                  color: Color(0xFF38BDF8),
                  size: 14,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  "${_ClassStrings.get('leadInstructor', context)}: $teacherName",
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.85),
                    fontSize: 11.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ==========================================
  // 🚪 LIVE ACCESS SECTION (TEAMS / SIGNAL)
  // ==========================================
  Widget _buildLiveAccessSection({
    required BuildContext context,
    required dynamic meetingLink,
    required dynamic signalLink,
    required bool isActive,
    required bool hasAccess,
  }) {
    if (!hasAccess) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
          color: cardSurface,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: amberWarning.withValues(alpha: 0.4), width: 1.5),
        ),
        child: Column(
          children: [
            const Icon(Icons.lock_person_rounded, color: amberWarning, size: 32),
            const SizedBox(height: 10),
            Text(
              _ClassStrings.get('classLocked', context),
              style: const TextStyle(
                color: textDark,
                fontSize: 12,
                fontWeight: FontWeight.w800,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 4,
              height: 16,
              decoration: BoxDecoration(
                color: brandPrimary,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            const SizedBox(width: 8),
            Text(
              _ClassStrings.get('accessChannels', context),
              style: const TextStyle(
                color: textDark,
                fontWeight: FontWeight.w900,
                fontSize: 14,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),

        if (meetingLink != null && meetingLink.toString().isNotEmpty) ...[
          _buildActionCard(
            title: _ClassStrings.get('joinLiveLecture', context),
            subtitle: _ClassStrings.get('joinLiveLectureSub', context),
            icon: Icons.video_camera_front_rounded,
            primaryColor: isActive ? roseDanger : brandPrimary,
            isPulsing: isActive,
            onTap: () => _launchURL(meetingLink.toString()),
          ),
          const SizedBox(height: 12),
        ],

        if (signalLink != null && signalLink.toString().isNotEmpty) ...[
          _buildActionCard(
            title: _ClassStrings.get('signalCommunity', context),
            subtitle: _ClassStrings.get('signalCommunitySub', context),
            icon: Icons.forum_rounded,
            primaryColor: const Color(0xFF3B82F6),
            isPulsing: false,
            onTap: () => _launchURL(signalLink.toString()),
          ),
        ],
      ],
    );
  }

  Widget _buildActionCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color primaryColor,
    required bool isPulsing,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(22),
        child: Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: cardSurface,
            borderRadius: BorderRadius.circular(22),
            border: Border.all(
              color: isPulsing
                  ? primaryColor.withValues(alpha: 0.6)
                  : cardBorder,
              width: isPulsing ? 2 : 1.3,
            ),
            boxShadow: [
              BoxShadow(
                color: primaryColor.withValues(alpha: isPulsing ? 0.15 : 0.04),
                blurRadius: 14,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [primaryColor, primaryColor.withValues(alpha: 0.8)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(icon, color: Colors.white, size: 24),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: textDark,
                        fontSize: 13,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        color: textGrey,
                        fontSize: 10.5,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: surfaceWhite,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: cardBorder),
                ),
                child: Icon(
                  Directionality.of(context) == TextDirection.rtl
                      ? Icons.arrow_back_ios_new_rounded
                      : Icons.arrow_forward_ios_rounded,
                  size: 13,
                  color: primaryColor,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ==========================================
  // 📑 SPECIFICATIONS CARD
  // ==========================================
  Widget _buildClassSpecifications({
    required BuildContext context,
    required String scheduleInfo,
    required String startDate,
    required String endDate,
    required String classTime,
    required String classDays,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: cardSurface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: cardBorder, width: 1.5),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.calendar_month_rounded,
                size: 16,
                color: brandPrimary,
              ),
              const SizedBox(width: 8),
              Text(
                _ClassStrings.get('classSpecs', context),
                style: const TextStyle(
                  color: textDark,
                  fontSize: 12.5,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _buildSpecRow(
            icon: Icons.info_outline_rounded,
            title: _ClassStrings.get('scheduleInfo', context),
            value: scheduleInfo,
          ),
          const Divider(height: 20, color: cardBorder),
          _buildSpecRow(
            icon: Icons.date_range_rounded,
            title: _ClassStrings.get('duration', context),
            value: "$startDate ${_ClassStrings.get('dateTo', context)} $endDate",
          ),
          if (classTime.isNotEmpty) ...[
            const Divider(height: 20, color: cardBorder),
            _buildSpecRow(
              icon: Icons.access_time_rounded,
              title: _ClassStrings.get('classTime', context),
              value: classTime,
            ),
          ],
          if (classDays.isNotEmpty) ...[
            const Divider(height: 20, color: cardBorder),
            _buildSpecRow(
              icon: Icons.view_week_rounded,
              title: _ClassStrings.get('classDays', context),
              value: classDays,
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildSpecRow({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: brandPrimary.withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: brandPrimary, size: 16),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: textGrey,
                  fontSize: 9.5,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: const TextStyle(
                  color: textDark,
                  fontSize: 11.5,
                  fontWeight: FontWeight.w800,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ==========================================
  // 📹 RECORDED SESSIONS ARCHIVE LIST
  // ==========================================
  Widget _buildRecordingsArchiveSection(BuildContext context, {required bool hasAccess}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Container(
                  width: 4,
                  height: 16,
                  decoration: BoxDecoration(
                    color: brandPrimary,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  _ClassStrings.get('recordedArchive', context),
                  style: const TextStyle(
                    color: textDark,
                    fontWeight: FontWeight.w900,
                    fontSize: 14.5,
                  ),
                ),
              ],
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: brandPrimary.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                "${_recordings.length} ${_ClassStrings.get('session', context)}",
                style: const TextStyle(
                  color: brandPrimary,
                  fontSize: 10.5,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          _ClassStrings.get('recordedArchiveDesc', context),
          style: const TextStyle(
            color: textGrey,
            fontSize: 11,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 14),

        if (!hasAccess)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: cardSurface,
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: cardBorder, width: 1.5),
            ),
            child: Column(
              children: [
                Icon(Icons.lock_rounded, color: amberWarning, size: 28),
                const SizedBox(height: 10),
                Text(
                  _ClassStrings.get('classLocked', context),
                  style: const TextStyle(
                    color: textDark,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          )
        else if (_isLoadingRecordings)
          const Center(
            child: Padding(
              padding: EdgeInsets.all(24.0),
              child: CircularProgressIndicator(
                color: brandPrimary,
                strokeWidth: 2.5,
              ),
            ),
          )
        else if (_recordings.isEmpty)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: cardSurface,
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: cardBorder, width: 1.5),
            ),
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: brandPrimary.withValues(alpha: 0.08),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.video_library_outlined,
                    color: brandPrimary,
                    size: 30,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  _ClassStrings.get('noRecordings', context),
                  style: const TextStyle(
                    color: textDark,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          )
        else
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _recordings.length,
            separatorBuilder: (_, _) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final rec = _recordings[index];
              final isCurrentPlaying = _activeRecording?.id == rec.id;

              return _buildRecordingCard(
                context: context,
                recording: rec,
                isPlaying: isCurrentPlaying,
                onTap: () => _selectRecording(rec),
              );
            },
          ),
      ],
    );
  }

  Widget _buildRecordingCard({
    required BuildContext context,
    required ClassRecordingItem recording,
    required bool isPlaying,
    required VoidCallback onTap,
  }) {
    final durationText = recording.durationMinutes != null
        ? "${recording.durationMinutes} ${_ClassStrings.get('minutes', context)}"
        : _ClassStrings.get('fullSession', context);

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isPlaying ? brandPrimary.withValues(alpha: 0.05) : cardSurface,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(
            color: isPlaying ? brandPrimary : cardBorder,
            width: isPlaying ? 2 : 1.4,
          ),
          boxShadow: [
            BoxShadow(
              color: isPlaying
                  ? brandPrimary.withValues(alpha: 0.12)
                  : Colors.black.withValues(alpha: 0.03),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: isPlaying
                      ? [emeraldGreen, const Color(0xFF059669)]
                      : [brandPrimary, brandDark],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(
                isPlaying
                    ? Icons.graphic_eq_rounded
                    : Icons.play_arrow_rounded,
                color: Colors.white,
                size: 26,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: isPlaying
                              ? emeraldGreen.withValues(alpha: 0.12)
                              : brandPrimary.withValues(alpha: 0.08),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          "${_ClassStrings.get('session', context)} ${recording.sessionNumber ?? 1}",
                          style: TextStyle(
                            color: isPlaying ? emeraldGreen : brandPrimary,
                            fontSize: 9.5,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        durationText,
                        style: const TextStyle(
                          color: textGrey,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    recording.title,
                    style: const TextStyle(
                      color: textDark,
                      fontWeight: FontWeight.w900,
                      fontSize: 13.5,
                      height: 1.3,
                    ),
                  ),
                  if (recording.description != null &&
                      recording.description!.isNotEmpty) ...[
                    const SizedBox(height: 4),
                    Text(
                      recording.description!,
                      style: const TextStyle(
                        color: textGrey,
                        fontSize: 11,
                        height: 1.35,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        recording.recordedAt != null
                            ? recording.recordedAt!.split('T')[0]
                            : '',
                        style: const TextStyle(color: textGrey, fontSize: 10),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: isPlaying
                              ? emeraldGreen.withValues(alpha: 0.12)
                              : brandPrimary,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          isPlaying
                              ? _ClassStrings.get('nowPlaying', context)
                              : _ClassStrings.get('watchSession', context),
                          style: TextStyle(
                            color: isPlaying ? emeraldGreen : Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.w900,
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
      ),
    );
  }

  // =========================================================================
  // 🌟 ۵. بخش نظرات و ارزیابی ۱۰۰٪ واقعی کلاس (class_reviews)
  // =========================================================================
  Widget _buildClassReviewsSection(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: cardSurface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: cardBorder, width: 1.5),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: brandPrimary.withValues(alpha: 0.12),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.star_rate_rounded,
                      color: brandPrimary,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    _ClassStrings.get('classReviewsTitle', context),
                    style: const TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w900,
                      color: textDark,
                    ),
                  ),
                ],
              ),
              InkWell(
                onTap: _showAddClassReviewSheet,
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: brandPrimary,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.rate_review_rounded, color: Colors.white, size: 14),
                      const SizedBox(width: 6),
                      Text(
                        _ClassStrings.get('writeClassReview', context),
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
            ],
          ),
          const SizedBox(height: 16),

          // Rating summary banner
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: surfaceWhite,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: brandPrimary.withValues(alpha: 0.15)),
            ),
            child: Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _classAverageRating != null
                          ? _classAverageRating!.toStringAsFixed(1)
                          : "—",
                      style: const TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.w900,
                        color: textDark,
                      ),
                    ),
                    Row(
                      children: List.generate(5, (i) {
                        final val = _classAverageRating ?? 0.0;
                        return Icon(
                          i < val.round() ? Icons.star_rounded : Icons.star_outline_rounded,
                          color: Colors.amber,
                          size: 16,
                        );
                      }),
                    ),
                  ],
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: Text(
                    "${_classReviews.length} ${_ClassStrings.get('reviewsCount', context)}",
                    style: const TextStyle(
                      fontSize: 11,
                      color: textGrey,
                      fontWeight: FontWeight.w600,
                      height: 1.4,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Reviews List or Empty State (100% Real, NO DEMO DATA)
          if (_isLoadingReviews)
            const Center(
              child: Padding(
                padding: EdgeInsets.all(16.0),
                child: CircularProgressIndicator(color: brandPrimary, strokeWidth: 2.5),
              ),
            )
          else if (_classReviews.isEmpty)
            Container(
              padding: const EdgeInsets.all(24),
              alignment: Alignment.center,
              child: Column(
                children: [
                  Icon(
                    Icons.chat_bubble_outline_rounded,
                    size: 38,
                    color: Colors.grey.shade400,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    _ClassStrings.get('noClassReviews', context),
                    style: const TextStyle(
                      color: textGrey,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _ClassStrings.get('beFirstClassReview', context),
                    style: TextStyle(
                      color: Colors.grey.shade500,
                      fontSize: 10.5,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            )
          else
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _classReviews.length,
              separatorBuilder: (_, _) => const Divider(height: 24),
              itemBuilder: (context, index) {
                final r = _classReviews[index];
                final rating = (r['rating'] as num?)?.toInt() ?? 5;
                final comment = r['comment_text'] ?? '';
                final profile = r['profile'] as Map<String, dynamic>?;
                final name = profile != null
                    ? "${profile['first_name'] ?? ''} ${profile['last_name'] ?? ''}".trim()
                    : "Student";
                final avatarUrl = profile?['avatar_url'] as String?;

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 16,
                          backgroundColor: brandPrimary.withValues(alpha: 0.15),
                          backgroundImage:
                              avatarUrl != null && avatarUrl.isNotEmpty ? NetworkImage(avatarUrl) : null,
                          child: avatarUrl == null || avatarUrl.isEmpty
                              ? const Icon(Icons.person_rounded, size: 16, color: brandPrimary)
                              : null,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                name.isEmpty ? "Student" : name,
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w900,
                                  color: textDark,
                                ),
                              ),
                              Row(
                                children: List.generate(5, (s) {
                                  return Icon(
                                    s < rating ? Icons.star_rounded : Icons.star_outline_rounded,
                                    color: Colors.amber,
                                    size: 13,
                                  );
                                }),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    if (comment.isNotEmpty) ...[
                      const SizedBox(height: 8),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                        child: Text(
                          comment,
                          style: const TextStyle(
                            fontSize: 11,
                            color: textDark,
                            height: 1.45,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ],
                );
              },
            ),
        ],
      ),
    );
  }
}

// =========================================================================
// 🎬 ACADEMY VLC-STYLE VIDEO PLAYER (COMPLETE MULTI-FEATURE MEDIA PLAYER)
// =========================================================================

class AcademyVlcVideoPlayer extends StatefulWidget {
  final String videoUrl;
  final String title;
  final String? subtitle;
  final String studentWatermark;
  final VoidCallback? onClose;

  const AcademyVlcVideoPlayer({
    super.key,
    required this.videoUrl,
    required this.title,
    this.subtitle,
    required this.studentWatermark,
    this.onClose,
  });

  @override
  State<AcademyVlcVideoPlayer> createState() => _AcademyVlcVideoPlayerState();
}

class _AcademyVlcVideoPlayerState extends State<AcademyVlcVideoPlayer> {
  VideoPlayerController? _controller;
  bool _isInitialized = false;
  bool _hasError = false;

  bool _showControls = true;
  Timer? _hideControlsTimer;
  bool _isLocked = false;
  double _playbackSpeed = 1.0;
  bool _isMuted = false;
  BoxFit _videoFit = BoxFit.contain;

  int _quickSeekNotice = 0; // -10 or +10
  Timer? _quickSeekTimer;

  static const Color brandPrimary = Color(0xFF6C5CE7);
  static const Color amberWarning = Color(0xFFF59E0B);
  static const Color roseDanger = Color(0xFFEF4444);

  @override
  void initState() {
    super.initState();
    _initializePlayer();
  }

  Future<void> _initializePlayer() async {
    setState(() {
      _isInitialized = false;
      _hasError = false;
    });

    try {
      _controller?.dispose();
      _controller = VideoPlayerController.networkUrl(
        Uri.parse(widget.videoUrl),
      );

      await _controller!.initialize();
      _controller!.addListener(_onControllerUpdate);
      await _controller!.play();

      if (mounted) {
        setState(() {
          _isInitialized = true;
        });
        _startHideControlsTimer();
      }
    } catch (e) {
      debugPrint("VideoPlayer Init Error: $e");
      if (mounted) {
        setState(() {
          _hasError = true;
        });
      }
    }
  }

  void _onControllerUpdate() {
    if (mounted) setState(() {});
  }

  void _startHideControlsTimer() {
    _hideControlsTimer?.cancel();
    if (!_showControls || _isLocked) return;

    _hideControlsTimer = Timer(const Duration(seconds: 4), () {
      if (mounted && _controller != null && _controller!.value.isPlaying) {
        setState(() => _showControls = false);
      }
    });
  }

  void _toggleControls() {
    setState(() {
      _showControls = !_showControls;
    });
    if (_showControls) {
      _startHideControlsTimer();
    } else {
      _hideControlsTimer?.cancel();
    }
  }

  void _togglePlayPause() {
    HapticFeedback.lightImpact();
    if (_controller == null) return;
    if (_controller!.value.isPlaying) {
      _controller!.pause();
      _hideControlsTimer?.cancel();
      setState(() => _showControls = true);
    } else {
      _controller!.play();
      _startHideControlsTimer();
    }
  }

  void _quickSeek(int seconds) {
    HapticFeedback.lightImpact();
    if (_controller == null || !_isInitialized) return;

    final currentPos = _controller!.value.position;
    final totalDuration = _controller!.value.duration;
    var newPos = currentPos + Duration(seconds: seconds);
    if (newPos < Duration.zero) newPos = Duration.zero;
    if (newPos > totalDuration) newPos = totalDuration;

    _controller!.seekTo(newPos);

    setState(() => _quickSeekNotice = seconds);
    _quickSeekTimer?.cancel();
    _quickSeekTimer = Timer(const Duration(milliseconds: 700), () {
      if (mounted) setState(() => _quickSeekNotice = 0);
    });

    _startHideControlsTimer();
  }

  void _cyclePlaybackSpeed() {
    HapticFeedback.mediumImpact();
    final speeds = [0.5, 0.75, 1.0, 1.25, 1.5, 2.0];
    int nextIdx = (speeds.indexOf(_playbackSpeed) + 1) % speeds.length;
    final newSpeed = speeds[nextIdx];

    _controller?.setPlaybackSpeed(newSpeed);
    setState(() => _playbackSpeed = newSpeed);
    _startHideControlsTimer();
  }

  void _toggleMute() {
    HapticFeedback.lightImpact();
    setState(() => _isMuted = !_isMuted);
    _controller?.setVolume(_isMuted ? 0.0 : 1.0);
    _startHideControlsTimer();
  }

  void _toggleLock() {
    HapticFeedback.mediumImpact();
    setState(() {
      _isLocked = !_isLocked;
      if (_isLocked) _showControls = false;
    });
  }

  void _cycleAspectFit() {
    HapticFeedback.lightImpact();
    setState(() {
      if (_videoFit == BoxFit.contain) {
        _videoFit = BoxFit.cover;
      } else {
        _videoFit = BoxFit.contain;
      }
    });
    _startHideControlsTimer();
  }

  void _openFullscreen() {
    HapticFeedback.mediumImpact();
    if (_controller == null) return;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => FullscreenVlcPlayerScreen(
          controller: _controller!,
          title: widget.title,
          studentWatermark: widget.studentWatermark,
        ),
      ),
    );
  }

  String _formatDuration(Duration d) {
    final minutes = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    if (d.inHours > 0) {
      return "${d.inHours}:$minutes:$seconds";
    }
    return "$minutes:$seconds";
  }

  @override
  void dispose() {
    _hideControlsTimer?.cancel();
    _quickSeekTimer?.cancel();
    _controller?.removeListener(_onControllerUpdate);
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.35),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: AspectRatio(
        aspectRatio: 16 / 9,
        child: Stack(
          alignment: Alignment.center,
          children: [
            if (_isInitialized && _controller != null)
              GestureDetector(
                onTap: _toggleControls,
                onDoubleTapDown: (details) {
                  final renderBox = context.findRenderObject() as RenderBox?;
                  if (renderBox == null) return;
                  final width = renderBox.size.width;
                  if (details.localPosition.dx < width / 2) {
                    _quickSeek(-10);
                  } else {
                    _quickSeek(10);
                  }
                },
                child: FittedBox(
                  fit: _videoFit,
                  child: SizedBox(
                    width: _controller!.value.size.width,
                    height: _controller!.value.size.height,
                    child: VideoPlayer(_controller!),
                  ),
                ),
              )
            else if (_hasError)
              _buildErrorView()
            else
              _buildLoadingView(),

            // واترمارک ضد دانلود و امنیت کپی رایت
            Positioned(
              top: 12,
              right: 14,
              child: IgnorePointer(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.45),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.15),
                    ),
                  ),
                  child: Text(
                    "SAFI VIP • ${widget.studentWatermark}",
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.45),
                      fontSize: 8.5,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1,
                    ),
                  ),
                ),
              ),
            ),

            if (_quickSeekNotice != 0)
              Center(
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.7),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    _quickSeekNotice > 0
                        ? Icons.fast_forward_rounded
                        : Icons.fast_rewind_rounded,
                    color: Colors.white,
                    size: 40,
                  ),
                ),
              ),

            if (_isLocked)
              Positioned(
                left: 14,
                top: 14,
                child: Material(
                  color: Colors.transparent,
                  child: IconButton(
                    style: IconButton.styleFrom(
                      backgroundColor: Colors.black.withValues(alpha: 0.6),
                      foregroundColor: amberWarning,
                    ),
                    icon: const Icon(Icons.lock_rounded, size: 22),
                    tooltip: _ClassStrings.get('unlockScreen', context),
                    onPressed: _toggleLock,
                  ),
                ),
              ),

            if (_showControls && !_isLocked && _isInitialized)
              _buildVlcControlsOverlay(),
          ],
        ),
      ),
    );
  }

  Widget _buildLoadingView() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const CircularProgressIndicator(
            color: brandPrimary,
            strokeWidth: 2.5,
          ),
          const SizedBox(height: 10),
          Text(
            _ClassStrings.get('connectingStream', context),
            style: const TextStyle(color: Colors.white70, fontSize: 11),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorView() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.error_outline_rounded, color: roseDanger, size: 36),
            const SizedBox(height: 8),
            Text(
              _ClassStrings.get('videoError', context),
              style: const TextStyle(
                color: Colors.white,
                fontSize: 11.5,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: brandPrimary,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              ),
              onPressed: _initializePlayer,
              child: Text(
                _ClassStrings.get('retry', context),
                style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildVlcControlsOverlay() {
    final position = _controller?.value.position ?? Duration.zero;
    final duration = _controller?.value.duration ?? Duration.zero;
    final isPlaying = _controller?.value.isPlaying ?? false;

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.black.withValues(alpha: 0.75),
            Colors.transparent,
            Colors.black.withValues(alpha: 0.85),
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            child: Row(
              children: [
                if (widget.onClose != null)
                  IconButton(
                    icon: const Icon(Icons.close_rounded, color: Colors.white, size: 20),
                    onPressed: widget.onClose,
                  ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.title,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w900,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      if (widget.subtitle != null)
                        Text(
                          widget.subtitle!,
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.7),
                            fontSize: 10,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                    ],
                  ),
                ),
                IconButton(
                  icon: const Icon(
                    Icons.lock_open_rounded,
                    color: Colors.white70,
                    size: 20,
                  ),
                  tooltip: _ClassStrings.get('lockScreen', context),
                  onPressed: _toggleLock,
                ),
              ],
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                icon: const Icon(
                  Icons.replay_10_rounded,
                  color: Colors.white,
                  size: 30,
                ),
                tooltip: _ClassStrings.get('replay10', context),
                onPressed: () => _quickSeek(-10),
              ),
              const SizedBox(width: 20),
              GestureDetector(
                onTap: _togglePlayPause,
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: brandPrimary.withValues(alpha: 0.85),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: brandPrimary.withValues(alpha: 0.4),
                        blurRadius: 15,
                      ),
                    ],
                  ),
                  child: Icon(
                    isPlaying
                        ? Icons.pause_rounded
                        : Icons.play_arrow_rounded,
                    color: Colors.white,
                    size: 34,
                  ),
                ),
              ),
              const SizedBox(width: 20),
              IconButton(
                icon: const Icon(
                  Icons.forward_10_rounded,
                  color: Colors.white,
                  size: 30,
                ),
                tooltip: _ClassStrings.get('forward10', context),
                onPressed: () => _quickSeek(10),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(left: 10, right: 10, bottom: 4),
            child: Column(
              children: [
                SliderTheme(
                  data: SliderTheme.of(context).copyWith(
                    trackHeight: 3,
                    thumbShape: const RoundSliderThumbShape(
                      enabledThumbRadius: 6,
                    ),
                    overlayShape: const RoundSliderOverlayShape(
                      overlayRadius: 12,
                    ),
                    activeTrackColor: brandPrimary,
                    inactiveTrackColor: Colors.white.withValues(alpha: 0.3),
                    thumbColor: Colors.white,
                  ),
                  child: Slider(
                    value: position.inMilliseconds.toDouble().clamp(
                          0.0,
                          duration.inMilliseconds.toDouble() > 0
                              ? duration.inMilliseconds.toDouble()
                              : 1.0,
                        ),
                    min: 0.0,
                    max: duration.inMilliseconds.toDouble() > 0
                        ? duration.inMilliseconds.toDouble()
                        : 1.0,
                    onChanged: (val) {
                      _controller?.seekTo(Duration(milliseconds: val.toInt()));
                    },
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "${_formatDuration(position)} / ${_formatDuration(duration)}",
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Row(
                      children: [
                        GestureDetector(
                          onTap: _cyclePlaybackSpeed,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              "${_playbackSpeed}x",
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 9.5,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        IconButton(
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(),
                          icon: Icon(
                            _videoFit == BoxFit.cover
                                ? Icons.aspect_ratio_rounded
                                : Icons.fit_screen_rounded,
                            color: Colors.white,
                            size: 18,
                          ),
                          tooltip: _ClassStrings.get('aspectFit', context),
                          onPressed: _cycleAspectFit,
                        ),
                        const SizedBox(width: 8),
                        IconButton(
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(),
                          icon: Icon(
                            _isMuted
                                ? Icons.volume_off_rounded
                                : Icons.volume_up_rounded,
                            color: Colors.white,
                            size: 18,
                          ),
                          tooltip: _ClassStrings.get('mute', context),
                          onPressed: _toggleMute,
                        ),
                        const SizedBox(width: 8),
                        IconButton(
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(),
                          icon: const Icon(
                            Icons.fullscreen_rounded,
                            color: Colors.white,
                            size: 20,
                          ),
                          tooltip: _ClassStrings.get('fullscreen', context),
                          onPressed: _openFullscreen,
                        ),
                      ],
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
}

// =========================================================================
// 📺 CINEMATIC FULLSCREEN VLC PLAYER ROUTE
// =========================================================================

class FullscreenVlcPlayerScreen extends StatefulWidget {
  final VideoPlayerController controller;
  final String title;
  final String studentWatermark;

  const FullscreenVlcPlayerScreen({
    super.key,
    required this.controller,
    required this.title,
    required this.studentWatermark,
  });

  @override
  State<FullscreenVlcPlayerScreen> createState() =>
      _FullscreenVlcPlayerScreenState();
}

class _FullscreenVlcPlayerScreenState extends State<FullscreenVlcPlayerScreen> {
  bool _showControls = true;
  Timer? _hideTimer;
  bool _isLocked = false;
  double _playbackSpeed = 1.0;
  bool _isMuted = false;
  BoxFit _videoFit = BoxFit.contain;

  static const Color brandPrimary = Color(0xFF6C5CE7);

  @override
  void initState() {
    super.initState();
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);

    widget.controller.addListener(_onUpdate);
    _startHideTimer();
  }

  void _onUpdate() {
    if (mounted) setState(() {});
  }

  void _startHideTimer() {
    _hideTimer?.cancel();
    if (!_showControls || _isLocked) return;

    _hideTimer = Timer(const Duration(seconds: 4), () {
      if (mounted && widget.controller.value.isPlaying) {
        setState(() => _showControls = false);
      }
    });
  }

  void _toggleControls() {
    setState(() => _showControls = !_showControls);
    if (_showControls) {
      _startHideTimer();
    } else {
      _hideTimer?.cancel();
    }
  }

  void _quickSeek(int seconds) {
    HapticFeedback.lightImpact();
    final pos = widget.controller.value.position + Duration(seconds: seconds);
    widget.controller.seekTo(pos);
    _startHideTimer();
  }

  String _formatDuration(Duration d) {
    final minutes = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    if (d.inHours > 0) {
      return "${d.inHours}:$minutes:$seconds";
    }
    return "$minutes:$seconds";
  }

  @override
  void dispose() {
    _hideTimer?.cancel();
    widget.controller.removeListener(_onUpdate);

    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
    ]);
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final position = widget.controller.value.position;
    final duration = widget.controller.value.duration;
    final isPlaying = widget.controller.value.isPlaying;

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        alignment: Alignment.center,
        children: [
          GestureDetector(
            onTap: _toggleControls,
            child: Center(
              child: FittedBox(
                fit: _videoFit,
                child: SizedBox(
                  width: widget.controller.value.size.width,
                  height: widget.controller.value.size.height,
                  child: VideoPlayer(widget.controller),
                ),
              ),
            ),
          ),
          Positioned(
            top: 14,
            right: 20,
            child: IgnorePointer(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.45),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  "SAFI VIP • ${widget.studentWatermark}",
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.4),
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1,
                  ),
                ),
              ),
            ),
          ),
          if (_isLocked)
            Positioned(
              left: 20,
              top: 20,
              child: IconButton(
                style: IconButton.styleFrom(
                  backgroundColor: Colors.black.withValues(alpha: 0.6),
                  foregroundColor: const Color(0xFFF59E0B),
                ),
                icon: const Icon(Icons.lock_rounded, size: 24),
                onPressed: () => setState(() => _isLocked = false),
              ),
            ),
          if (_showControls && !_isLocked)
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.black.withValues(alpha: 0.8),
                    Colors.transparent,
                    Colors.black.withValues(alpha: 0.9),
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
              child: SafeArea(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      child: Row(
                        children: [
                          IconButton(
                            icon: const Icon(
                              Icons.arrow_back_rounded,
                              color: Colors.white,
                              size: 24,
                            ),
                            onPressed: () => Navigator.pop(context),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              widget.title,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                                fontWeight: FontWeight.w900,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          IconButton(
                            icon: const Icon(
                              Icons.lock_open_rounded,
                              color: Colors.white70,
                            ),
                            onPressed: () => setState(() => _isLocked = true),
                          ),
                        ],
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        IconButton(
                          icon: const Icon(
                            Icons.replay_10_rounded,
                            color: Colors.white,
                            size: 38,
                          ),
                          onPressed: () => _quickSeek(-10),
                        ),
                        const SizedBox(width: 30),
                        GestureDetector(
                          onTap: () {
                            if (isPlaying) {
                              widget.controller.pause();
                            } else {
                              widget.controller.play();
                            }
                          },
                          child: Container(
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: brandPrimary.withValues(alpha: 0.9),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              isPlaying
                                  ? Icons.pause_rounded
                                  : Icons.play_arrow_rounded,
                              color: Colors.white,
                              size: 40,
                            ),
                          ),
                        ),
                        const SizedBox(width: 30),
                        IconButton(
                          icon: const Icon(
                            Icons.forward_10_rounded,
                            color: Colors.white,
                            size: 38,
                          ),
                          onPressed: () => _quickSeek(10),
                        ),
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 10,
                      ),
                      child: Column(
                        children: [
                          SliderTheme(
                            data: SliderTheme.of(context).copyWith(
                              trackHeight: 3.5,
                              thumbShape: const RoundSliderThumbShape(
                                enabledThumbRadius: 7,
                              ),
                              activeTrackColor: brandPrimary,
                              inactiveTrackColor:
                                  Colors.white.withValues(alpha: 0.3),
                              thumbColor: Colors.white,
                            ),
                            child: Slider(
                              value: position.inMilliseconds.toDouble().clamp(
                                    0.0,
                                    duration.inMilliseconds.toDouble() > 0
                                        ? duration.inMilliseconds.toDouble()
                                        : 1.0,
                              ),
                              min: 0.0,
                              max: duration.inMilliseconds.toDouble() > 0
                                  ? duration.inMilliseconds.toDouble()
                                  : 1.0,
                              onChanged: (val) {
                                widget.controller.seekTo(
                                  Duration(milliseconds: val.toInt()),
                                );
                              },
                            ),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "${_formatDuration(position)} / ${_formatDuration(duration)}",
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Row(
                                children: [
                                  GestureDetector(
                                    onTap: () {
                                      final speeds = [
                                        0.5,
                                        0.75,
                                        1.0,
                                        1.25,
                                        1.5,
                                        2.0
                                      ];
                                      int idx = (speeds.indexOf(_playbackSpeed) +
                                              1) %
                                          speeds.length;
                                      setState(
                                        () => _playbackSpeed = speeds[idx],
                                      );
                                      widget.controller
                                          .setPlaybackSpeed(speeds[idx]);
                                    },
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 8,
                                        vertical: 4,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Colors.white
                                            .withValues(alpha: 0.2),
                                        borderRadius: BorderRadius.circular(6),
                                      ),
                                      child: Text(
                                        "${_playbackSpeed}x",
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 11,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 14),
                                  IconButton(
                                    icon: Icon(
                                      _videoFit == BoxFit.cover
                                          ? Icons.aspect_ratio_rounded
                                          : Icons.fit_screen_rounded,
                                      color: Colors.white,
                                    ),
                                    onPressed: () {
                                      setState(() {
                                        _videoFit = _videoFit == BoxFit.cover
                                            ? BoxFit.contain
                                            : BoxFit.cover;
                                      });
                                    },
                                  ),
                                  const SizedBox(width: 8),
                                  IconButton(
                                    icon: Icon(
                                      _isMuted
                                          ? Icons.volume_off_rounded
                                          : Icons.volume_up_rounded,
                                      color: Colors.white,
                                    ),
                                    onPressed: () {
                                      setState(() => _isMuted = !_isMuted);
                                      widget.controller
                                          .setVolume(_isMuted ? 0.0 : 1.0);
                                    },
                                  ),
                                  const SizedBox(width: 8),
                                  IconButton(
                                    icon: const Icon(
                                      Icons.fullscreen_exit_rounded,
                                      color: Colors.white,
                                      size: 26,
                                    ),
                                    onPressed: () => Navigator.pop(context),
                                  ),
                                ],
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
        ],
      ),
    );
  }
}