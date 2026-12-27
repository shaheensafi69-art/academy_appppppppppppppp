import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../core/services/cloudflare_storage_service.dart';
import '../../../core/services/language_service.dart';
import '../../../core/utils/app_media_picker.dart';

/// 19-Language Dictionary for Instructor Application Screen
class _InstructorAppStrings {
  static String get(
    String key,
    String langCode, {
    Map<String, String>? params,
  }) {
    final Map<String, Map<String, String>> dict = {
      'en': {
        'pageTitle': 'Faculty Application',
        'subtitle': 'Teach with Safi Academy • Empower Global Students',
        'step1': 'Personal',
        'step2': 'Academic',
        'step3': 'Curriculum',
        'step4': 'Documents',
        'stepOf': 'Step {current} of {total}',
        'pointsEligibleTitle': 'Eligible Candidate ({points} XP)',
        'pointsEligibleDesc':
            'You have exceeded the 2,000 Academy Points requirement to apply as an instructor.',
        'pointsLockedTitle': 'Academic Points Requirement: 2,000+ XP',
        'pointsLockedDesc':
            'To ensure academic excellence, Safi Academy requires prospective instructors to have earned at least 2,000 Academy Points. You currently have {current} / 2,000 XP ({pct}%).',
        'howToEarnTitle': 'How to Earn More Points',
        'howToEarn1': 'Complete course lessons & assignments (+50 XP each)',
        'howToEarn2':
            'Pass knowledge check quizzes with high scores (+100 XP each)',
        'howToEarn3': 'Earn verified course completion certificates (+500 XP)',
        'howToEarn4':
            'Actively contribute to student discussion forums (+30 XP)',
        'goToCourses': 'Explore Courses & Earn Points',
        'firstName': 'First Name',
        'lastName': 'Last Name',
        'email': 'Email Address',
        'phone': 'Phone / WhatsApp',
        'country': 'Country of Residence',
        'city': 'City / Province',
        'headline': 'Professional Headline',
        'headlineHint': 'e.g. Senior Software Engineer & AI Researcher',
        'category': 'Primary Subject Category',
        'experience': 'Teaching & Professional Experience',
        'degree': 'Highest Academic Qualification',
        'bio': 'Professional Bio & Academic Qualifications',
        'bioHint':
            'Briefly describe your career, teaching background, and passion for education...',
        'achievements': 'Key Achievements & Publications',
        'achievementsHint':
            'Notable projects, research papers, awards, or previous teaching positions...',
        'portfolio': 'Portfolio, LinkedIn or GitHub URL',
        'courseTitle': 'Proposed Course Title',
        'courseTitleHint':
            'e.g. Master Class in Python for Artificial Intelligence',
        'targetLevel': 'Target Student Level',
        'teachingFormat': 'Teaching Format',
        'courseDuration': 'Estimated Course Duration',
        'courseDurationHint': 'e.g. 8 Weeks (24 Live Lectures + 6 Projects)',
        'courseDesc': 'Course Syllabus Outline & Learning Outcomes',
        'courseDescHint':
            'Outline key topics, chapters, hands-on projects, and what students will build...',
        'prerequisites': 'Student Prerequisites (Optional)',
        'prerequisitesHint':
            'e.g. Basic computer literacy, no prior coding required',
        'resumeTitle': 'Curriculum Vitae / Resume (Cloudflare R2)',
        'resumeDesc':
            'Upload PDF or image of your CV directly to Cloudflare R2',
        'degreeTitle': 'Academic Degree / Certifications (Cloudflare R2)',
        'degreeDesc': 'Upload diploma or professional credentials',
        'videoTitle': 'Sample Lecture / Teaching Demo (Cloudflare R2)',
        'videoDesc': 'Upload a sample video or provide an external video link',
        'idTitle': 'Identity Verification (Optional & Confidential)',
        'idDesc': 'Upload Passport or National ID for expedited faculty review',
        'videoUrlHint': 'Or paste YouTube / Google Drive / Loom video link',
        'uploadFile': 'Upload to Cloudflare R2',
        'uploadedSuccess': 'Stored on Cloudflare R2 ✓',
        'uploading': 'Uploading to Cloudflare R2...',
        'removeFile': 'Remove',
        'honorCode':
            'I solemnly pledge to teach with dedication, foster inclusive education for all students including Afghan girls deprived of schools, and uphold the academic integrity of Safi Academy.',
        'submitApplication': 'Submit Faculty Application',
        'submitting': 'Uploading & Submitting...',
        'successTitle': 'Application Submitted Successfully! 🎉',
        'successDesc':
            'Your faculty candidacy is now under review by our Academic Admissions Board (admissions@safiacademy.org). We will contact you within 48-72 hours via email or WhatsApp.',
        'next': 'Continue',
        'previous': 'Previous',
        'requiredField': 'This field is required',
        'underReview': 'Application Under Review ⏳',
        'approved': 'Application Approved! 🎓',
        'rejected': 'Application Needs Revision',
        'facultyBenefits': 'Faculty Benefits',
        'benefit1': '70% Revenue Share on Paid Cohorts',
        'benefit2': 'Direct Impact on Afghan Girls Education',
        'benefit3': 'Automated LMS & Attendance Tools',
        'benefit4': 'Global High-Tech Student Community',
      },
      'fa': {
        'pageTitle': 'درخواست عضویت در هیئت علمی',
        'subtitle': 'تدریس در سافی آکادمی • توانمندسازی شاگردان در سراسر جهان',
        'step1': 'اطلاعات فردی',
        'step2': 'سوابق علمی',
        'step3': 'طرح دوره',
        'step4': 'اسناد و مدارک',
        'stepOf': 'مرحله {current} از {total}',
        'pointsEligibleTitle': 'داوطلب واجد شرایط ({points} امتیاز)',
        'pointsEligibleDesc':
            'شما شرط لازم کسب بیش از ۲۰۰۰ امتیاز آکادمی را برای ثبت درخواست تدریس احراز کرده‌اید.',
        'pointsLockedTitle': 'شرط امتیاز علمی: حداقل ۲۰۰۰ امتیاز',
        'pointsLockedDesc':
            'به منظور حفظ عالی‌ترین سطح کیفیت تدریس، سافی آکادمی نیازمند آن است که اساتید متقاضی حداقل ۲۰۰۰ امتیاز در سیستم آموزشی کسب کرده باشند. امتیاز فعلی شما {current} از ۲۰۰۰ ({pct}٪) است.',
        'howToEarnTitle': 'چگونه امتیاز بیشتری کسب کنیم؟',
        'howToEarn1': 'تکمیل درس‌ها و تکالیف دوره‌ها (هر درس +۵۰ امتیاز)',
        'howToEarn2': 'کسب نمره عالی در کوئیزهای آموزشی (هر کوئیز +۱۰۰ امتیاز)',
        'howToEarn3': 'دریافت سرتیفیکت‌های معتبر دوره‌ها (+۵۰۰ امتیاز)',
        'howToEarn4':
            'مشارکت فعال و پاسخ به سوالات شاگردان در تالار گفتگو (+۳۰ امتیاز)',
        'goToCourses': 'مشاهده کورس‌ها و کسب امتیاز',
        'firstName': 'نام',
        'lastName': 'نام خانوادگی / تخلص',
        'email': 'آدرس ایمیل',
        'phone': 'شماره تماس / واتساپ',
        'country': 'کشور محل سکونت',
        'city': 'شهر / ولایت',
        'headline': 'عنوان حرفه‌ای / تخصصی',
        'headlineHint': 'مثال: مهندس ارشد نرم‌افزار و پژوهشگر هوش مصنوعی',
        'category': 'دسته تخصصی اصلی',
        'experience': 'سابقه تدریس و کار حرفه‌ای',
        'degree': 'آخرین مدرک تحصیلی',
        'bio': 'بیوگرافی کامل علمی و سوابق',
        'bioHint':
            'شرح تجربیات کاری، سوابق تدریس و انگیزه شما از پیوستن به سافی آکادمی...',
        'achievements': 'مهم‌ترین دستاوردها و مقالات',
        'achievementsHint':
            'پروژه‌های شاخص، مدارک بین‌المللی، مقالات و افتخارات علمی...',
        'portfolio': 'لینک رزومه، لینکدین یا گیت‌هاب',
        'courseTitle': 'عنوان دوره پیشنهادی',
        'courseTitleHint': 'مثال: دوره جامع پایتون برای هوش مصنوعی و علم داده',
        'targetLevel': 'سطح مخاطبان دوره',
        'teachingFormat': 'فرمت برگزاری دوره',
        'courseDuration': 'مدت زمان تخمینی دوره',
        'courseDurationHint':
            'مثال: ۸ هفته (۲۴ جلسه زنده آنلاین + ۶ پروژه عملی)',
        'courseDesc': 'سرفصل‌های آموزشی و نتایج یادگیری',
        'courseDescHint':
            'شرح فصل‌ها، پروژه‌های عملی و مهارت‌هایی که شاگردان یاد خواهند گرفت...',
        'prerequisites': 'پیش‌نیازهای شاگردان (اختیاری)',
        'prerequisitesHint':
            'مثال: آشنایی مقدماتی با کامپیوتر، بدون نیاز به تجربه قبلی',
        'resumeTitle': 'رزومه یا CV (آپلود در کلودفلر R2)',
        'resumeDesc':
            'فایل PDF یا تصویر رزومه خود را مستقیماً در کلودفلر R2 آپلود کنید',
        'degreeTitle': 'مدرک تحصیلی یا گواهینامه‌های بین‌المللی (کلودفلر R2)',
        'degreeDesc':
            'آپلود مدرک دانشگاهی یا گواهی‌های تخصصی در فضای ابری کلودفلر',
        'videoTitle': 'ویدیوی نمونه تدریس (کلودفلر R2)',
        'videoDesc': 'آپلود ویدیو در کلودفلر یا ثبت لینک تماشای ویدیو',
        'idTitle': 'مدرک شناسایی / تذکره یا پاسپورت (اختیاری و محرمانه)',
        'idDesc': 'جهت تسریع در فرآیند احراز هویت و بررسی اولویت‌دار',
        'videoUrlHint': 'یا لینک ویدیوی نمونه در یوتیوب، گوگل درایو یا آپارات',
        'uploadFile': 'آپلود در کلودفلر R2',
        'uploadedSuccess': 'ذخیره شد در کلودفلر R2 ✓',
        'uploading': 'در حال آپلود در کلودفلر R2...',
        'removeFile': 'حذف فایل',
        'honorCode':
            'اینجانب متعهد می‌شوم که با تمام توان و اخلاق علمی به تدریس بپردازم، حامی آموزش فراگیر برای تمام فرزندان افغانستان به ویژه دختران محروم از مکتب باشم و اصول اخلاقی سافی آکادمی را رعایت نمایم.',
        'submitApplication': 'ثبت نهایی و ارسال درخواست تدریس',
        'submitting': 'در حال آپلود مدارک و ارسال...',
        'successTitle': 'درخواست تدریس با موفقیت ثبت شد! 🎉',
        'successDesc':
            'پرونده شما جهت بررسی به هیئت پذیرش علمی سافی آکادمی ارسال گردید. نتیجه ظرف ۴۸ الی ۷۲ ساعت از طریق ایمیل یا واتساپ به اطلاع شما خواهد رسید.',
        'next': 'ادامه به مرحله بعد',
        'previous': 'مرحله قبل',
        'requiredField': 'تکمیل این فیلد الزامی است',
        'underReview': 'درخواست در حال بررسی است ⏳',
        'approved': 'درخواست تایید شد! 🎓',
        'rejected': 'نیاز به ویرایش و تکمیل مدارک',
        'facultyBenefits': 'مزایای تدریس در سافی آکادمی',
        'benefit1': 'سهم درآمدی ۷۰٪ در دوره‌های ویژه',
        'benefit2': 'تأثیر مستقیم در آموزش دختران افغانستان',
        'benefit3': 'سیستم خودکار مدیریت کلاس و حضور و غیاب',
        'benefit4': 'جامعه بزرگ و پرانرژی شاگردان بین‌المللی',
      },
      'ps': {
        'pageTitle': 'د تدریس لپاره غوښتنلیک',
        'subtitle': 'په صافي اکاډمۍ کې تدریس • د زده‌کوونکو پیاوړتیا',
        'step1': 'شخصي معلومات',
        'step2': 'علمي مخینه',
        'step3': 'د کورس طرحه',
        'step4': 'اسناد او ثبوتونه',
        'stepOf': '{current} پړاو له {total} څخه',
        'pointsEligibleTitle': 'وړ نوماند ({points} نمرې)',
        'pointsEligibleDesc':
            'تاسو د ښوونکي په توګه د غوښتنلیک لپاره د ۲۰۰۰ نمرو شرط پوره کړی دی.',
        'pointsLockedTitle': 'د نمرو علمي شرط: لږترلږه ۲۰۰۰ نمرې',
        'pointsLockedDesc':
            'د لوړ علمي معیار ساتلو لپاره، صافي اکاډمۍ غواړي چې استادان لږترلږه ۲۰۰۰ اکاډمیکې نمرې ولري. ستاسو اوسنۍ نمرې {current} له ۲۰۰۰ څخه ({pct}٪) دي.',
        'howToEarnTitle': 'څنګه نمرې زیاتې کړو؟',
        'howToEarn1': 'د کورسونو او درسونو بشپړول (هر درس +۵۰ نمرې)',
        'howToEarn2': 'په آزموینو کې لوړې نمرې اخیستل (هر آزموینه +۱۰۰ نمرې)',
        'howToEarn3': 'د کورسونو باوري سندونه ترلاسه کول (+۵۰۰ نمرې)',
        'howToEarn4': 'د پوښتنو ځوابولو په برخه کې مرسته کول (+۳۰ نمرې)',
        'goToCourses': 'کورسونه وګورئ او نمرې وګټئ',
        'firstName': 'نوم',
        'lastName': 'تخلص',
        'email': 'برېښنالیک',
        'phone': 'د ټلیفون شمېره / واټساپ',
        'country': 'د استوګنې هېواد',
        'city': 'ښار / ولایت',
        'headline': 'مسلکي سرلیک',
        'headlineHint': 'د بېلګې په توګه: د سافټویر لوړپوړی انجینر',
        'category': 'اصلي تخصصي څانګه',
        'experience': 'د تدریس او کار تجربه',
        'degree': 'وروستی تحصیلي سند',
        'bio': 'مسلکي او علمي پېژندنه',
        'bioHint': 'د خپلو علمي تجربو او تدریسي موخو لنډیز ولیکئ...',
        'achievements': 'مهمې لاسته راوړنې او مقالې',
        'achievementsHint': 'ځانګړې پروژې، نړیوال سندونه او ویاړونه...',
        'portfolio': 'د پورټفولیو یا لېنکډان لېنک',
        'courseTitle': 'د وړاندیز شوي کورس نوم',
        'courseTitleHint':
            'د بېلګې په توګه: د مصنوعي استخباراتو لپاره د پایتون جامع کورس',
        'targetLevel': 'د زده‌کوونکو کچه',
        'teachingFormat': 'د تدریس ډول',
        'courseDuration': 'د کورس اټکلي موده',
        'courseDurationHint': 'د بېلګې په توګه: ۸ اونۍ (۲۴ ژوندي درسونه)',
        'courseDesc': 'د کورس درسي پلان او پایلې',
        'courseDescHint':
            'هغه مهارتونه او فصلونه چې زده‌کوونکي به یې زده کړي...',
        'prerequisites': 'د زده‌کوونکو شرطونه (اختیاري)',
        'prerequisitesHint': 'د بېلګې په توګه: د کمپیوټر لومړنۍ زده‌کړه',
        'resumeTitle': 'سي وي / رزومه (Cloudflare R2)',
        'resumeDesc': 'خپله سي وي نېغه په کلاوډفلیر کې اپلوډ کړئ',
        'degreeTitle': 'تحصیلي سند / ډیپلوم (Cloudflare R2)',
        'degreeDesc': 'د پوهنتون سند یا مسلکي تایید پاڼه اپلوډ کړئ',
        'videoTitle': 'د نمونې تدریس ویډیو (Cloudflare R2)',
        'videoDesc': 'یوه ویډیو اپلوډ کړئ یا د یوټیوب لېنک ولیکئ',
        'idTitle': 'د هویت سند / تذکره یا پاسپورت',
        'idDesc': 'د چټکې تاییدۍ او باور لپاره اختیاري اسناد',
        'videoUrlHint': 'یا د ویډیو یوټیوب / ګوګل ډرایو لېنک دلته ولیکئ',
        'uploadFile': 'په Cloudflare R2 کې اپلوډ کول',
        'uploadedSuccess': 'په Cloudflare R2 کې خوندي شو ✓',
        'uploading': 'کلاوډفلیر ته اپلوډ روان دی...',
        'removeFile': 'لرې کول',
        'honorCode':
            'زه ژمنه کوم چې په بشپړ امانت او اخلاص سره به تدریس کوم، د افغان نجونو د پوهې ملاتړ به کوم او د اکاډمۍ اصول به مراعاتوم.',
        'submitApplication': 'د غوښتنلیک وروستی لېږل',
        'submitting': 'د اسنادو اپلوډ او لېږل...',
        'successTitle': 'غوښتنلیک په بریا سره ثبت شو! 🎉',
        'successDesc':
            'ستاسو اسناد د اکاډمۍ د علمي بورډ تر څېړنې لاندې دي. پایله به په ۴۸ تر ۷۲ ساعتونو کې درکړل شي.',
        'next': 'بل پړاو ته تګ',
        'previous': 'شاته پړاو',
        'requiredField': 'د دې فیلډ ډکول اړین دي',
        'underReview': 'غوښتنلیک تر څېړنې لاندې دی ⏳',
        'approved': 'غوښتنلیک ومنل شو! 🎓',
        'rejected': 'اصلاحاتو ته اړتیا لري',
        'facultyBenefits': 'د ښوونکي کېدو ګټې',
        'benefit1': 'په پریمیم ټولګیو کې ۷۰٪ ګټه',
        'benefit2': 'د افغان نجونو په زده‌کړو کې مستقیم اغېز',
        'benefit3': 'د صنف مدیریت لپاره ځیرک سیسټم',
        'benefit4': 'د زرګونو لیوالو زده‌کوونکو ټولنه',
      },
      'ar': {
        'pageTitle': 'طلب الانضمام إلى هيئة التدريس',
        'subtitle': 'درّس في أكاديمية صافي • مكّن الطلاب في جميع أنحاء العالم',
        'step1': 'البيانات الشخصية',
        'step2': 'المؤهلات العلمية',
        'step3': 'خطة الدورة',
        'step4': 'المستندات والشهادات',
        'stepOf': 'الخطوة {current} من {total}',
        'pointsEligibleTitle': 'مرشح مؤهل ({points} نقطة)',
        'pointsEligibleDesc':
            'لقد تجاوزت شرط الـ 2000 نقطة أكاديمية المطلوبة لتقديم طلب التدريس.',
        'pointsLockedTitle': 'شرط النقاط الأكاديمية: 2000+ نقطة',
        'pointsLockedDesc':
            'لضمان أعلى معايير الجودة التعليمية، تشترط أكاديمية صافي أن يكون المعلم المتقدم قد حصل على 2000 نقطة على الأقل. نقاطك الحالية {current} من 2000 ({pct}%).',
        'howToEarnTitle': 'كيف تكسب المزيد من النقاط؟',
        'howToEarn1': 'إكمال دروس الدورات والواجبات (+50 نقطة لكل درس)',
        'howToEarn2': 'اجتياز الاختبارات القصيرة بدرجات عالية (+100 نقطة)',
        'howToEarn3': 'الحصول على شهادات الدورات المعتمدة (+500 نقطة)',
        'howToEarn4': 'المشاركة الفعالة في منتديات الطلاب (+30 نقطة)',
        'goToCourses': 'استكشف الدورات واكسب النقاط',
        'firstName': 'الاسم الأول',
        'lastName': 'اسم العائلة',
        'email': 'البريد الإلكتروني',
        'phone': 'رقم الهاتف / واتساب',
        'country': 'بلد الإقامة',
        'city': 'المدينة',
        'headline': 'المسمى المهني',
        'headlineHint': 'مثال: مهندس برمجيات أول وباحث في الذكاء الاصطناعي',
        'category': 'مجال التخصص الرئيسي',
        'experience': 'الخبرة التدريسية والمهنية',
        'degree': 'أعلى مؤهل أكاديمي',
        'bio': 'السيرة المهنية والأكاديمية',
        'bioHint': 'صف خبراتك المهنية والتدريسية ورؤيتك الأكاديمية...',
        'achievements': 'أهم الإنجازات والمنشورات',
        'achievementsHint': 'المشاريع البارزة، الأوراق البحثية والجوائز...',
        'portfolio': 'رابط السيرة أو لينكد إن أو جيت هب',
        'courseTitle': 'عنوان الدورة المقترحة',
        'courseTitleHint': 'مثال: الدورة الشاملة في بايثون والذكاء الاصطناعي',
        'targetLevel': 'المستوى المستهدف',
        'teachingFormat': 'طريقة التدريس',
        'courseDuration': 'المدة المقدرة للدورة',
        'courseDurationHint': 'مثال: 8 أسابيع (24 محاضرة تفاعلية)',
        'courseDesc': 'خطة الدورة ومخرجات التعلم',
        'courseDescHint':
            'تفاصيل الفصول والمشاريع العملية وما سيتعلمه الطالب...',
        'prerequisites': 'المتطلبات السابقة للطلاب (اختياري)',
        'prerequisitesHint': 'مثال: معرفة أساسية بالكمبيوتر فقط',
        'resumeTitle': 'السيرة الذاتية (Cloudflare R2)',
        'resumeDesc': 'قم برفع ملف السيرة الذاتية مباشرة إلى Cloudflare R2',
        'degreeTitle': 'المؤهل العلمي / الشهادات (Cloudflare R2)',
        'degreeDesc': 'رفع صورة الشهادة الجامعية أو الاعتمادات المهنية',
        'videoTitle': 'فيديو توضيحي لأسلوب التدريس (Cloudflare R2)',
        'videoDesc': 'رفع فيديو تجريبي أو تزويدنا برابط خارجي',
        'idTitle': 'إثبات الهوية / جواز السفر (اختياري وسري)',
        'idDesc': 'لتسريع عملية الاعتماد والتحقق',
        'videoUrlHint': 'أو الصق رابط يوتيوب / درايف هنا',
        'uploadFile': 'رفع إلى Cloudflare R2',
        'uploadedSuccess': 'تم الحفظ في Cloudflare R2 ✓',
        'uploading': 'جارٍ الرفع إلى Cloudflare R2...',
        'removeFile': 'حذف',
        'honorCode':
            'أتعهد بالتدريس بأعلى درجات الإخلاص والنزاهة، ودعم تعليم الفتيات المحرومات، والالتزام بميثاق شرف أكاديمية صافي.',
        'submitApplication': 'إرسال طلب الانضمام للتدريس',
        'submitting': 'جارٍ رفع المستندات والإرسال...',
        'successTitle': 'تم إرسال الطلب بنجاح! 🎉',
        'successDesc':
            'طلبك الآن قيد المراجعة لدى اللجنة الأكاديمية. سيتم التواصل معك خلال 48-72 ساعة.',
        'next': 'التالي',
        'previous': 'السابق',
        'requiredField': 'هذا الحقل مطلوب',
        'underReview': 'الطلب قيد المراجعة ⏳',
        'approved': 'تمت الموافقة على طلبك! 🎓',
        'rejected': 'الطلب يحتاج إلى تعديل',
        'facultyBenefits': 'مزايا التدريس معنا',
        'benefit1': 'حصة أرباح 70% في الدورات المدفوعة',
        'benefit2': 'أثر إنساني مباشر في تعليم الفتيات',
        'benefit3': 'أدوات إدارة تعليمية سحابية متقدمة',
        'benefit4': 'مجتمع طلابي عالمي وطموح',
      },
    };

    final lang = dict.containsKey(langCode) ? langCode : 'en';
    String text = dict[lang]?[key] ?? dict['en']?[key] ?? key;
    if (params != null) {
      params.forEach((k, v) {
        text = text.replaceAll('{$k}', v);
      });
    }
    return text;
  }
}

class InstructorApplicationScreen extends StatefulWidget {
  final VoidCallback? onBack;
  const InstructorApplicationScreen({super.key, this.onBack});

  @override
  State<InstructorApplicationScreen> createState() =>
      _InstructorApplicationScreenState();
}

class _InstructorApplicationScreenState
    extends State<InstructorApplicationScreen> {
  final supabase = Supabase.instance.client;

  int _currentStep = 0;
  final int _totalSteps = 4;

  bool _isLoading = true;
  bool _isSubmitting = false;
  int _studentPoints = 0;
  Map<String, dynamic>? _existingApplication;

  // Step 1 Controllers (Personal & Contact)
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _countryController = TextEditingController();
  final _cityController = TextEditingController();
  final _headlineController = TextEditingController();

  // Step 2 Controllers (Academic & Experience)
  String _selectedCategory = 'Programming & Software Dev';
  String _selectedExperience = '3 - 5 Years';
  String _selectedDegree = 'Bachelor\'s Degree';
  final _bioController = TextEditingController();
  final _achievementsController = TextEditingController();
  final _portfolioController = TextEditingController();

  // Step 3 Controllers (Course Proposal)
  final _courseTitleController = TextEditingController();
  String _selectedTargetLevel = 'All Levels Welcome';
  String _selectedTeachingFormat = 'Live Online Cohort';
  final _courseDurationController = TextEditingController();
  final _courseDescController = TextEditingController();
  final _prerequisitesController = TextEditingController();

  // Step 4 Controllers & Files (Cloudflare R2 Uploads)
  String? _uploadedResumeUrl;
  String? _uploadedResumeName;
  bool _isUploadingResume = false;

  String? _uploadedDegreeUrl;
  String? _uploadedDegreeName;
  bool _isUploadingDegree = false;

  String? _uploadedVideoUrl;
  String? _uploadedVideoName;
  bool _isUploadingVideo = false;
  final _videoUrlController = TextEditingController();

  String? _uploadedIdUrl;
  String? _uploadedIdName;
  bool _isUploadingId = false;

  bool _honorCodeAccepted = false;

  // Modern UI Colors
  static const Color brandPrimary = Color(0xFF6C5CE7);
  static const Color surfaceWhite = Color(0xFFFFFFFF);
  static const Color backgroundLight = Color(0xFFF8F9FE);
  static const Color textDark = Color(0xFF0F172A);
  static const Color textGrey = Color(0xFF64748B);
  static const Color cardBorder = Color(0xFFE2E8F0);
  static const Color goldAccent = Color(0xFFD97706);
  static const Color emeraldGreen = Color(0xFF10B981);
  static const Color roseAccent = Color(0xFFE11D48);

  final List<String> categories = [
    'Programming & Software Dev',
    'AI & Data Science',
    'UI/UX & Graphic Design',
    'Trading & Financial Markets',
    'Cybersecurity & Cloud',
    'English & International Languages',
    'Business & Digital Entrepreneurship',
    'Science & Engineering',
  ];

  final List<String> experienceLevels = [
    '1 - 2 Years',
    '3 - 5 Years',
    '5 - 10 Years',
    '10+ Years (Senior Expert)',
  ];

  final List<String> degrees = [
    'Bachelor\'s Degree',
    'Master\'s Degree',
    'Ph.D. / Doctorate',
    'Industry Certified Specialist',
    'Self-Taught Expert / Practitioner',
  ];

  final List<String> targetLevels = [
    'All Levels Welcome',
    'Beginner to Intermediate',
    'Intermediate to Advanced',
    'Advanced Masterclass',
  ];

  final List<String> teachingFormats = [
    'Live Online Cohort',
    'Recorded Video Masterclass',
    'Hybrid (Recorded + Live Workshops)',
  ];

  String get _currentLangCode => LanguageService.instance.currentLanguageCode;
  String _s(String key, {Map<String, String>? params}) =>
      _InstructorAppStrings.get(key, _currentLangCode, params: params);

  @override
  void initState() {
    super.initState();
    _fetchStudentEligibilityAndApplication();
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _countryController.dispose();
    _cityController.dispose();
    _headlineController.dispose();
    _bioController.dispose();
    _achievementsController.dispose();
    _portfolioController.dispose();
    _courseTitleController.dispose();
    _courseDurationController.dispose();
    _courseDescController.dispose();
    _prerequisitesController.dispose();
    _videoUrlController.dispose();
    super.dispose();
  }

  /// Fetches student profile points (total_score) and existing application status
  Future<void> _fetchStudentEligibilityAndApplication() async {
    setState(() => _isLoading = true);
    try {
      final user = supabase.auth.currentUser;
      if (user == null) {
        if (mounted) setState(() => _isLoading = false);
        return;
      }

      // 1. Fetch user profile for default info and points (total_score)
      final profile = await supabase
          .from('profiles')
          .select(
            'first_name, last_name, email, phone_number, country, total_score, bio',
          )
          .eq('id', user.id)
          .maybeSingle();

      if (profile != null) {
        _firstNameController.text = (profile['first_name'] ?? '').toString();
        _lastNameController.text = (profile['last_name'] ?? '').toString();
        _emailController.text = (profile['email'] ?? user.email ?? '')
            .toString();
        _phoneController.text = (profile['phone_number'] ?? '').toString();
        _countryController.text = (profile['country'] ?? '').toString();
        if ((profile['bio'] ?? '').toString().isNotEmpty &&
            _bioController.text.isEmpty) {
          _bioController.text = profile['bio'].toString();
        }

        // Student points in profiles table
        final rawScore = profile['total_score'];
        if (rawScore is num) {
          _studentPoints = rawScore.toInt();
        } else if (rawScore != null) {
          _studentPoints = int.tryParse(rawScore.toString()) ?? 0;
        }
      }

      // 2. Check if user already submitted application
      final appRes = await supabase
          .from('instructor_applications')
          .select('*')
          .eq('user_id', user.id)
          .order('created_at', ascending: false)
          .limit(1)
          .maybeSingle();

      if (mounted) {
        setState(() {
          _existingApplication = appRes;
          _isLoading = false;
        });
      }
    } catch (e) {
      debugPrint("Application check error: $e");
      if (mounted) setState(() => _isLoading = false);
    }
  }

  // ===========================================================================
  // CLOUDFLARE R2 UPLOADS
  // ===========================================================================

  Future<void> _pickAndUploadResume() async {
    final file = await AppMediaPicker.instance.pickDocumentOrMedia();
    if (file == null || !mounted) return;

    final pickedName = file.path.split('/').last;
    setState(() {
      _uploadedResumeName = pickedName;
      _isUploadingResume = true;
    });

    try {
      final user = supabase.auth.currentUser;
      final ext = file.path.split('.').last.toLowerCase();
      final fileName =
          "cv_${user?.id ?? 'anon'}_${DateTime.now().millisecondsSinceEpoch}.$ext";

      final url = await CloudflareStorageService.instance.upload(
        bucket: "safiacademy-media",
        path: "applications/$fileName",
        file: file,
      );

      if (mounted) {
        setState(() {
          _uploadedResumeUrl = url;
          _isUploadingResume = false;
        });
        _showSuccessSnackbar("Resume uploaded to Cloudflare R2!");
      }
    } catch (e) {
      debugPrint("Resume upload error: $e");
      if (mounted) {
        setState(() => _isUploadingResume = false);
        _showErrorSnackbar("Upload failed: $e");
      }
    }
  }

  Future<void> _pickAndUploadDegree() async {
    final file = await AppMediaPicker.instance.pickDocumentOrMedia();
    if (file == null || !mounted) return;

    final pickedName = file.path.split('/').last;
    setState(() {
      _uploadedDegreeName = pickedName;
      _isUploadingDegree = true;
    });

    try {
      final user = supabase.auth.currentUser;
      final ext = file.path.split('.').last.toLowerCase();
      final fileName =
          "degree_${user?.id ?? 'anon'}_${DateTime.now().millisecondsSinceEpoch}.$ext";

      final url = await CloudflareStorageService.instance.upload(
        bucket: "safiacademy-media",
        path: "applications/$fileName",
        file: file,
      );

      if (mounted) {
        setState(() {
          _uploadedDegreeUrl = url;
          _isUploadingDegree = false;
        });
        _showSuccessSnackbar("Credentials uploaded to Cloudflare R2!");
      }
    } catch (e) {
      debugPrint("Degree upload error: $e");
      if (mounted) {
        setState(() => _isUploadingDegree = false);
        _showErrorSnackbar("Upload failed: $e");
      }
    }
  }

  Future<void> _pickAndUploadVideo() async {
    final file = await AppMediaPicker.instance.pickVideo();
    if (file == null || !mounted) return;

    final pickedName = file.path.split('/').last;
    setState(() {
      _uploadedVideoName = pickedName;
      _isUploadingVideo = true;
    });

    try {
      final user = supabase.auth.currentUser;
      final ext = file.path.split('.').last.toLowerCase();
      final fileName =
          "demo_video_${user?.id ?? 'anon'}_${DateTime.now().millisecondsSinceEpoch}.$ext";

      final url = await CloudflareStorageService.instance.upload(
        bucket: "safiacademy-media",
        path: "applications/$fileName",
        file: file,
      );

      if (mounted) {
        setState(() {
          _uploadedVideoUrl = url;
          _isUploadingVideo = false;
        });
        _showSuccessSnackbar("Sample video uploaded to Cloudflare R2!");
      }
    } catch (e) {
      debugPrint("Video upload error: $e");
      if (mounted) {
        setState(() => _isUploadingVideo = false);
        _showErrorSnackbar("Video upload failed: $e");
      }
    }
  }

  Future<void> _pickAndUploadId() async {
    final file = await AppMediaPicker.instance.pickImage();
    if (file == null || !mounted) return;

    final pickedName = file.path.split('/').last;
    setState(() {
      _uploadedIdName = pickedName;
      _isUploadingId = true;
    });

    try {
      final user = supabase.auth.currentUser;
      final ext = file.path.split('.').last.toLowerCase();
      final fileName =
          "id_${user?.id ?? 'anon'}_${DateTime.now().millisecondsSinceEpoch}.$ext";

      final url = await CloudflareStorageService.instance.upload(
        bucket: "safiacademy-media",
        path: "applications/$fileName",
        file: file,
      );

      if (mounted) {
        setState(() {
          _uploadedIdUrl = url;
          _isUploadingId = false;
        });
        _showSuccessSnackbar("ID verification uploaded to Cloudflare R2!");
      }
    } catch (e) {
      debugPrint("ID upload error: $e");
      if (mounted) {
        setState(() => _isUploadingId = false);
        _showErrorSnackbar("ID upload failed: $e");
      }
    }
  }

  // ===========================================================================
  // SUBMISSION LOGIC
  // ===========================================================================

  Future<void> _submitApplication() async {
    if (_studentPoints <= 2000) {
      _showErrorSnackbar("Academic points must exceed 2,000 XP to apply.");
      return;
    }

    if (!_honorCodeAccepted) {
      _showErrorSnackbar("Please accept the Safi Academy Academic Honor Code.");
      return;
    }

    final user = supabase.auth.currentUser;
    if (user == null) return;

    HapticFeedback.mediumImpact();
    setState(() => _isSubmitting = true);

    try {
      // Compile achievements & documents
      final List<String> achievementNotes = [];
      if (_achievementsController.text.trim().isNotEmpty) {
        achievementNotes.add(_achievementsController.text.trim());
      }
      achievementNotes.add("Degree: $_selectedDegree");
      if (_headlineController.text.trim().isNotEmpty) {
        achievementNotes.add("Headline: ${_headlineController.text.trim()}");
      }
      if (_uploadedDegreeUrl != null) {
        achievementNotes.add("Cloudflare Degree: $_uploadedDegreeUrl");
      }
      if (_uploadedIdUrl != null) {
        achievementNotes.add("Cloudflare ID: $_uploadedIdUrl");
      }

      final sampleVideoFinal =
          _uploadedVideoUrl ?? _videoUrlController.text.trim();

      final insertData = {
        'user_id': user.id,
        'first_name': _firstNameController.text.trim(),
        'last_name': _lastNameController.text.trim(),
        'email': _emailController.text.trim(),
        'phone': _phoneController.text.trim(),
        'country': _countryController.text.trim(),
        'category': _selectedCategory,
        'course_title': _courseTitleController.text.trim(),
        'course_description': _courseDescController.text.trim(),
        'experience_level': _selectedExperience,
        'teaching_format': _selectedTeachingFormat,
        'bio': _bioController.text.trim(),
        'achievements': achievementNotes.join('\n'),
        'portfolio_url': _portfolioController.text.trim(),
        'sample_video_url': sampleVideoFinal,
        'resume_url': _uploadedResumeUrl,
        'status': 'pending',
        'language': _currentLangCode,
      };

      await supabase.from('instructor_applications').insert(insertData);

      if (mounted) {
        HapticFeedback.heavyImpact();
        _showSuccessDialog();
        _fetchStudentEligibilityAndApplication();
      }
    } catch (e) {
      debugPrint("Error submitting instructor application: $e");
      if (mounted) {
        _showErrorSnackbar("Submission error: $e");
      }
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  void _showSuccessSnackbar(String msg) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(
              Icons.check_circle_rounded,
              color: Colors.white,
              size: 20,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                msg,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
        backgroundColor: textDark,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    );
  }

  void _showErrorSnackbar(String msg) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(
              Icons.error_outline_rounded,
              color: Colors.white,
              size: 20,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                msg,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
        backgroundColor: roseAccent,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    );
  }

  void _showSuccessDialog() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        backgroundColor: surfaceWhite,
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: emeraldGreen.withValues(alpha: 0.12),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.celebration_rounded,
                color: emeraldGreen,
                size: 48,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              _s('successTitle'),
              style: const TextStyle(
                color: textDark,
                fontSize: 16,
                fontWeight: FontWeight.w900,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 10),
            Text(
              _s('successDesc'),
              style: const TextStyle(
                color: textGrey,
                fontSize: 12,
                height: 1.5,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: brandPrimary,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                ),
                onPressed: () => Navigator.pop(ctx),
                child: const Text(
                  'OK',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _handleBack() {
    if (widget.onBack != null) {
      widget.onBack!();
    } else if (Navigator.canPop(context)) {
      Navigator.pop(context);
    }
  }

  // ===========================================================================
  // STEP VALIDATION
  // ===========================================================================
  bool _validateCurrentStep() {
    if (_currentStep == 0) {
      if (_firstNameController.text.trim().isEmpty ||
          _lastNameController.text.trim().isEmpty ||
          _emailController.text.trim().isEmpty ||
          _phoneController.text.trim().isEmpty ||
          _countryController.text.trim().isEmpty) {
        _showErrorSnackbar(_s('requiredField'));
        return false;
      }
    } else if (_currentStep == 1) {
      if (_bioController.text.trim().isEmpty) {
        _showErrorSnackbar(_s('requiredField'));
        return false;
      }
    } else if (_currentStep == 2) {
      if (_courseTitleController.text.trim().isEmpty ||
          _courseDescController.text.trim().isEmpty) {
        _showErrorSnackbar(_s('requiredField'));
        return false;
      }
    }
    return true;
  }

  // ===========================================================================
  // MAIN BUILD
  // ===========================================================================
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<Locale>(
      valueListenable: LanguageService.instance.localeNotifier,
      builder: (context, locale, _) {
        final isRtl = LanguageService.instance.isCurrentRtl;

        return Directionality(
          textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
          child: Scaffold(
            backgroundColor: backgroundLight,
            appBar: AppBar(
              backgroundColor: surfaceWhite,
              elevation: 0,
              scrolledUnderElevation: 1,
              leading: IconButton(
                icon: const Icon(
                  Icons.arrow_back_ios_new_rounded,
                  color: textDark,
                  size: 18,
                ),
                onPressed: _handleBack,
              ),
              centerTitle: true,
              title: Text(
                _s('pageTitle'),
                style: const TextStyle(
                  color: textDark,
                  fontSize: 16,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
            body: _isLoading
                ? const Center(
                    child: CircularProgressIndicator(
                      color: brandPrimary,
                      strokeWidth: 2.5,
                    ),
                  )
                : SafeArea(
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        final isTablet = constraints.maxWidth >= 760;
                        final horizontalPadding = isTablet ? 32.0 : 16.0;

                        return SingleChildScrollView(
                          physics: const BouncingScrollPhysics(),
                          padding: EdgeInsets.fromLTRB(
                            horizontalPadding,
                            16,
                            horizontalPadding,
                            100,
                          ),
                          child: Center(
                            child: ConstrainedBox(
                              constraints: BoxConstraints(
                                maxWidth: isTablet ? 1100 : 720,
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  // 1. HERO FACULTY BANNER
                                  _buildHeroBanner(isTablet: isTablet),
                                  const SizedBox(height: 18),

                                  // 2. EXISTING APPLICATION STATUS (If submitted)
                                  if (_existingApplication != null) ...[
                                    _buildStatusCard(_existingApplication!),
                                    const SizedBox(height: 18),
                                  ],

                                  // 3. STUDENT POINTS & ELIGIBILITY CHECK CARD (>2000 Points)
                                  _buildPointsEligibilityCard(),
                                  const SizedBox(height: 20),

                                  // 4. MULTI-STEP WIZARD (Only if Points > 2000)
                                  if (_studentPoints > 2000) ...[
                                    if (isTablet)
                                      Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          // Left Column: Step Guide & Tips (320px)
                                          SizedBox(
                                            width: 320,
                                            child: Column(
                                              children: [
                                                _buildVerticalStepProgressTracker(),
                                                const SizedBox(height: 16),
                                                _buildFacultyGuidelinesCard(),
                                              ],
                                            ),
                                          ),
                                          const SizedBox(width: 24),

                                          // Right Column: Active Form Step & Navigation
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.stretch,
                                              children: [
                                                _buildStepContent(),
                                                const SizedBox(height: 20),
                                                _buildStepNavigationButtons(),
                                              ],
                                            ),
                                          ),
                                        ],
                                      )
                                    else ...[
                                      _buildStepProgressTracker(),
                                      const SizedBox(height: 20),
                                      _buildStepContent(),
                                      const SizedBox(height: 24),
                                      _buildStepNavigationButtons(),
                                    ],
                                  ],
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
          ),
        );
      },
    );
  }

  // ===========================================================================
  // 1. HERO BANNER
  // ===========================================================================
  Widget _buildHeroBanner({required bool isTablet}) {
    return Container(
      padding: EdgeInsets.all(isTablet ? 24 : 20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF1E1B4B), Color(0xFF4338CA)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF4338CA).withValues(alpha: 0.3),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: isTablet
          ? Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.15),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.co_present_rounded,
                    color: Colors.white,
                    size: 28,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _s('pageTitle'),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _s('subtitle'),
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.85),
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _buildBenefitChip("💰 ${_s('benefit1')}"),
                    _buildBenefitChip("🌍 ${_s('benefit2')}"),
                    _buildBenefitChip("⚡ ${_s('benefit3')}"),
                  ],
                ),
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(9),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.15),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.co_present_rounded,
                        color: Colors.white,
                        size: 22,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _s('pageTitle'),
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                          Text(
                            _s('subtitle'),
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.8),
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _buildBenefitChip("💰 ${_s('benefit1')}"),
                    _buildBenefitChip("🌍 ${_s('benefit2')}"),
                    _buildBenefitChip("⚡ ${_s('benefit3')}"),
                  ],
                ),
              ],
            ),
    );
  }

  Widget _buildFacultyGuidelinesCard() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: surfaceWhite,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: cardBorder, width: 1.2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: emeraldGreen.withValues(alpha: 0.12),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.verified_rounded,
                  color: emeraldGreen,
                  size: 16,
                ),
              ),
              const SizedBox(width: 8),
              const Text(
                "Academic Review Standards",
                style: TextStyle(
                  color: textDark,
                  fontWeight: FontWeight.w900,
                  fontSize: 12.5,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          const Text(
            "• Direct Cloudflare R2 uploads for verified credential PDFs\n• Structured syllabus with practical weekly deliverables\n• Applications evaluated within 48-72 hours",
            style: TextStyle(color: textGrey, fontSize: 11, height: 1.6),
          ),
        ],
      ),
    );
  }

  Widget _buildBenefitChip(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withValues(alpha: 0.18)),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 10,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  // ===========================================================================
  // 2. EXISTING APPLICATION STATUS
  // ===========================================================================
  Widget _buildStatusCard(Map<String, dynamic> app) {
    final status = (app['status'] ?? 'pending').toString().toLowerCase();
    Color statusColor;
    String statusTitle;
    String statusDesc;
    IconData statusIcon;

    if (status == 'approved') {
      statusColor = emeraldGreen;
      statusTitle = _s('approved');
      statusDesc =
          "Congratulations! You are officially an instructor at Safi Academy.";
      statusIcon = Icons.check_circle_rounded;
    } else if (status == 'rejected') {
      statusColor = roseAccent;
      statusTitle = _s('rejected');
      statusDesc =
          app['admin_notes'] ??
          "Your application requires updates. You may resubmit below.";
      statusIcon = Icons.info_outline_rounded;
    } else {
      statusColor = goldAccent;
      statusTitle = _s('underReview');
      statusDesc =
          "Our Academic Admissions Board is currently reviewing your syllabus and profile (48-72h).";
      statusIcon = Icons.hourglass_top_rounded;
    }

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: surfaceWhite,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: statusColor.withValues(alpha: 0.4),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: statusColor.withValues(alpha: 0.06),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: statusColor.withValues(alpha: 0.12),
              shape: BoxShape.circle,
            ),
            child: Icon(statusIcon, color: statusColor, size: 22),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  statusTitle,
                  style: TextStyle(
                    color: statusColor,
                    fontSize: 14,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  statusDesc,
                  style: const TextStyle(
                    color: textGrey,
                    fontSize: 11.5,
                    height: 1.4,
                  ),
                ),
                if (app['course_title'] != null) ...[
                  const SizedBox(height: 6),
                  Text(
                    "Course: ${app['course_title']}",
                    style: const TextStyle(
                      color: textDark,
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ===========================================================================
  // 3. POINTS ELIGIBILITY CARD (> 2,000 XP REQUIREMENT)
  // ===========================================================================
  Widget _buildPointsEligibilityCard() {
    final bool isEligible = _studentPoints > 2000;
    final double pct = (_studentPoints / 2000.0).clamp(0.0, 1.0);
    final int pctInt = (pct * 100).toInt();

    if (isEligible) {
      return Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: surfaceWhite,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: emeraldGreen.withValues(alpha: 0.35),
            width: 1.5,
          ),
          boxShadow: [
            BoxShadow(
              color: emeraldGreen.withValues(alpha: 0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: emeraldGreen.withValues(alpha: 0.12),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.verified_rounded,
                color: emeraldGreen,
                size: 24,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _s(
                      'pointsEligibleTitle',
                      params: {'points': '$_studentPoints'},
                    ),
                    style: const TextStyle(
                      color: emeraldGreen,
                      fontSize: 13.5,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    _s('pointsEligibleDesc'),
                    style: const TextStyle(color: textGrey, fontSize: 11),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    }

    // Locked Card when points <= 2000
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: surfaceWhite,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: goldAccent.withValues(alpha: 0.4),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: goldAccent.withValues(alpha: 0.08),
            blurRadius: 16,
            offset: const Offset(0, 5),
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
                  color: goldAccent.withValues(alpha: 0.12),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.lock_person_rounded,
                  color: goldAccent,
                  size: 24,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _s('pointsLockedTitle'),
                      style: const TextStyle(
                        color: goldAccent,
                        fontSize: 14,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      _s(
                        'pointsLockedDesc',
                        params: {
                          'current': '$_studentPoints',
                          'pct': '$pctInt',
                        },
                      ),
                      style: const TextStyle(
                        color: textGrey,
                        fontSize: 11.5,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Progress Bar
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: pct,
              minHeight: 10,
              backgroundColor: cardBorder,
              valueColor: const AlwaysStoppedAnimation<Color>(goldAccent),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "$_studentPoints XP",
                style: const TextStyle(
                  color: goldAccent,
                  fontWeight: FontWeight.w900,
                  fontSize: 12,
                ),
              ),
              const Text(
                "Goal: 2,000+ XP",
                style: TextStyle(
                  color: textGrey,
                  fontWeight: FontWeight.bold,
                  fontSize: 11,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // How to earn more points
          Text(
            _s('howToEarnTitle'),
            style: const TextStyle(
              color: textDark,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          _buildEarnPointBullet(_s('howToEarn1')),
          _buildEarnPointBullet(_s('howToEarn2')),
          _buildEarnPointBullet(_s('howToEarn3')),
          _buildEarnPointBullet(_s('howToEarn4')),
          const SizedBox(height: 14),

          // Action Button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: brandPrimary,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                padding: const EdgeInsets.symmetric(vertical: 12),
              ),
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.school_rounded, size: 18),
              label: Text(
                _s('goToCourses'),
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEarnPointBullet(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.stars_rounded, color: goldAccent, size: 14),
          const SizedBox(width: 6),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                color: textGrey,
                fontSize: 11,
                height: 1.3,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ===========================================================================
  // 4. MULTI-STEP PROGRESS TRACKER
  // ===========================================================================
  Widget _buildStepProgressTracker() {
    final stepTitles = [_s('step1'), _s('step2'), _s('step3'), _s('step4')];

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: surfaceWhite,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: cardBorder, width: 1.2),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(_totalSteps, (index) {
              final isCompleted = index < _currentStep;
              final isCurrent = index == _currentStep;

              return Expanded(
                child: GestureDetector(
                  onTap: () {
                    if (index < _currentStep) {
                      setState(() => _currentStep = index);
                    }
                  },
                  child: Row(
                    children: [
                      Container(
                        width: 28,
                        height: 28,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: isCompleted
                              ? emeraldGreen
                              : (isCurrent ? brandPrimary : backgroundLight),
                          border: Border.all(
                            color: isCompleted
                                ? emeraldGreen
                                : (isCurrent ? brandPrimary : cardBorder),
                            width: 1.5,
                          ),
                        ),
                        alignment: Alignment.center,
                        child: isCompleted
                            ? const Icon(
                                Icons.check_rounded,
                                color: Colors.white,
                                size: 16,
                              )
                            : Text(
                                "${index + 1}",
                                style: TextStyle(
                                  color: isCurrent ? Colors.white : textGrey,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12,
                                ),
                              ),
                      ),
                      const SizedBox(width: 6),
                      Flexible(
                        child: Text(
                          stepTitles[index],
                          style: TextStyle(
                            color: isCurrent ? textDark : textGrey,
                            fontWeight: isCurrent
                                ? FontWeight.w900
                                : FontWeight.w500,
                            fontSize: 10,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (index < _totalSteps - 1)
                        Expanded(
                          child: Container(
                            height: 2,
                            color: isCompleted ? emeraldGreen : cardBorder,
                            margin: const EdgeInsets.symmetric(horizontal: 4),
                          ),
                        ),
                    ],
                  ),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildVerticalStepProgressTracker() {
    final stepTitles = [_s('step1'), _s('step2'), _s('step3'), _s('step4')];
    final stepSubtitles = [
      "Personal & Contact",
      "Academic & Bio",
      "Course Curriculum",
      "Cloudflare R2 Documents",
    ];

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: surfaceWhite,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: cardBorder, width: 1.2),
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
              Container(
                padding: const EdgeInsets.all(7),
                decoration: BoxDecoration(
                  color: brandPrimary.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.assignment_turned_in_rounded,
                  color: brandPrimary,
                  size: 18,
                ),
              ),
              const SizedBox(width: 10),
              Text(
                _s(
                  'stepOf',
                  params: {
                    'current': '${_currentStep + 1}',
                    'total': '$_totalSteps',
                  },
                ),
                style: const TextStyle(
                  color: textDark,
                  fontWeight: FontWeight.w900,
                  fontSize: 13,
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          ...List.generate(_totalSteps, (index) {
            final isCompleted = index < _currentStep;
            final isCurrent = index == _currentStep;

            return InkWell(
              onTap: () {
                if (index < _currentStep) {
                  setState(() => _currentStep = index);
                }
              },
              borderRadius: BorderRadius.circular(14),
              child: Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: isCurrent
                      ? brandPrimary.withValues(alpha: 0.08)
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: isCurrent
                        ? brandPrimary.withValues(alpha: 0.3)
                        : Colors.transparent,
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: isCompleted
                            ? emeraldGreen
                            : (isCurrent ? brandPrimary : backgroundLight),
                        border: Border.all(
                          color: isCompleted
                              ? emeraldGreen
                              : (isCurrent ? brandPrimary : cardBorder),
                          width: 1.5,
                        ),
                      ),
                      alignment: Alignment.center,
                      child: isCompleted
                          ? const Icon(
                              Icons.check_rounded,
                              color: Colors.white,
                              size: 18,
                            )
                          : Text(
                              "${index + 1}",
                              style: TextStyle(
                                color: isCurrent ? Colors.white : textGrey,
                                fontWeight: FontWeight.bold,
                                fontSize: 13,
                              ),
                            ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            stepTitles[index],
                            style: TextStyle(
                              color: isCurrent
                                  ? brandPrimary
                                  : (isCompleted ? textDark : textGrey),
                              fontWeight: isCurrent
                                  ? FontWeight.w900
                                  : FontWeight.w600,
                              fontSize: 12.5,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            stepSubtitles[index],
                            style: TextStyle(
                              color: isCurrent
                                  ? textDark.withValues(alpha: 0.7)
                                  : textGrey,
                              fontSize: 10.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        ],
      ),
    );
  }

  // ===========================================================================
  // 5. STEP CONTENT SWITCHER
  // ===========================================================================
  Widget _buildStepContent() {
    switch (_currentStep) {
      case 0:
        return _buildStep1Personal();
      case 1:
        return _buildStep2Academic();
      case 2:
        return _buildStep3Curriculum();
      case 3:
      default:
        return _buildStep4Documents();
    }
  }

  // STEP 1: PERSONAL & CONTACT
  Widget _buildStep1Personal() {
    return _buildCardWrapper(
      title: _s('step1'),
      subtitle: "Academic Candidate Identification & Contact Details",
      icon: Icons.person_rounded,
      children: [
        Row(
          children: [
            Expanded(
              child: _buildTextField(
                label: _s('firstName'),
                controller: _firstNameController,
                required: true,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildTextField(
                label: _s('lastName'),
                controller: _lastNameController,
                required: true,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _buildTextField(
                label: _s('email'),
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                required: true,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildTextField(
                label: _s('phone'),
                controller: _phoneController,
                keyboardType: TextInputType.phone,
                required: true,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _buildTextField(
                label: _s('country'),
                controller: _countryController,
                required: true,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildTextField(
                label: _s('city'),
                controller: _cityController,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        _buildTextField(
          label: _s('headline'),
          controller: _headlineController,
          hint: _s('headlineHint'),
        ),
      ],
    );
  }

  // STEP 2: ACADEMIC & BIO
  Widget _buildStep2Academic() {
    return _buildCardWrapper(
      title: _s('step2'),
      subtitle: "Pedagogical Credentials, Industry Experience & Bio",
      icon: Icons.workspace_premium_rounded,
      children: [
        _buildDropdown(
          label: _s('category'),
          value: _selectedCategory,
          items: categories,
          onChanged: (val) => setState(() => _selectedCategory = val!),
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            Expanded(
              child: _buildDropdown(
                label: _s('experience'),
                value: _selectedExperience,
                items: experienceLevels,
                onChanged: (val) => setState(() => _selectedExperience = val!),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildDropdown(
                label: _s('degree'),
                value: _selectedDegree,
                items: degrees,
                onChanged: (val) => setState(() => _selectedDegree = val!),
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        _buildTextField(
          label: _s('bio'),
          controller: _bioController,
          hint: _s('bioHint'),
          maxLines: 4,
          required: true,
        ),
        const SizedBox(height: 14),
        _buildTextField(
          label: _s('achievements'),
          controller: _achievementsController,
          hint: _s('achievementsHint'),
          maxLines: 3,
        ),
        const SizedBox(height: 14),
        _buildTextField(
          label: _s('portfolio'),
          controller: _portfolioController,
          hint: "https://linkedin.com/in/... or github.com/...",
        ),
      ],
    );
  }

  // STEP 3: COURSE PROPOSAL
  Widget _buildStep3Curriculum() {
    return _buildCardWrapper(
      title: _s('step3'),
      subtitle: "Proposed Course Syllabus & Student Learning Outcomes",
      icon: Icons.menu_book_rounded,
      children: [
        _buildTextField(
          label: _s('courseTitle'),
          controller: _courseTitleController,
          hint: _s('courseTitleHint'),
          required: true,
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            Expanded(
              child: _buildDropdown(
                label: _s('targetLevel'),
                value: _selectedTargetLevel,
                items: targetLevels,
                onChanged: (val) => setState(() => _selectedTargetLevel = val!),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildDropdown(
                label: _s('teachingFormat'),
                value: _selectedTeachingFormat,
                items: teachingFormats,
                onChanged: (val) =>
                    setState(() => _selectedTeachingFormat = val!),
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        _buildTextField(
          label: _s('courseDuration'),
          controller: _courseDurationController,
          hint: _s('courseDurationHint'),
        ),
        const SizedBox(height: 14),
        _buildTextField(
          label: _s('courseDesc'),
          controller: _courseDescController,
          hint: _s('courseDescHint'),
          maxLines: 5,
          required: true,
        ),
        const SizedBox(height: 14),
        _buildTextField(
          label: _s('prerequisites'),
          controller: _prerequisitesController,
          hint: _s('prerequisitesHint'),
        ),
      ],
    );
  }

  // STEP 4: CLOUDFLARE R2 DOCUMENTS & VERIFICATION
  Widget _buildStep4Documents() {
    return _buildCardWrapper(
      title: _s('step4'),
      subtitle: "High-Security Verification Uploads Powered by Cloudflare R2",
      icon: Icons.cloud_upload_rounded,
      children: [
        // 1. Resume / CV Upload to Cloudflare R2
        _buildCloudflareUploadBox(
          title: _s('resumeTitle'),
          desc: _s('resumeDesc'),
          icon: Icons.description_rounded,
          isUploading: _isUploadingResume,
          uploadedUrl: _uploadedResumeUrl,
          fileName: _uploadedResumeName,
          onTap: _pickAndUploadResume,
          onRemove: () => setState(() {
            _uploadedResumeUrl = null;
            _uploadedResumeName = null;
          }),
        ),
        const SizedBox(height: 14),

        // 2. Degree / Diplomas Upload to Cloudflare R2
        _buildCloudflareUploadBox(
          title: _s('degreeTitle'),
          desc: _s('degreeDesc'),
          icon: Icons.school_rounded,
          isUploading: _isUploadingDegree,
          uploadedUrl: _uploadedDegreeUrl,
          fileName: _uploadedDegreeName,
          onTap: _pickAndUploadDegree,
          onRemove: () => setState(() {
            _uploadedDegreeUrl = null;
            _uploadedDegreeName = null;
          }),
        ),
        const SizedBox(height: 14),

        // 3. Sample Teaching Video (Cloudflare R2 or External URL)
        _buildCloudflareUploadBox(
          title: _s('videoTitle'),
          desc: _s('videoDesc'),
          icon: Icons.video_camera_front_rounded,
          isUploading: _isUploadingVideo,
          uploadedUrl: _uploadedVideoUrl,
          fileName: _uploadedVideoName,
          onTap: _pickAndUploadVideo,
          onRemove: () => setState(() {
            _uploadedVideoUrl = null;
            _uploadedVideoName = null;
          }),
        ),
        const SizedBox(height: 8),
        _buildTextField(
          label: _s('videoUrlHint'),
          controller: _videoUrlController,
          hint: "https://youtube.com/watch?v=... or Google Drive",
        ),
        const SizedBox(height: 14),

        // 4. ID / Passport Verification (Cloudflare R2)
        _buildCloudflareUploadBox(
          title: _s('idTitle'),
          desc: _s('idDesc'),
          icon: Icons.badge_rounded,
          isUploading: _isUploadingId,
          uploadedUrl: _uploadedIdUrl,
          fileName: _uploadedIdName,
          onTap: _pickAndUploadId,
          onRemove: () => setState(() {
            _uploadedIdUrl = null;
            _uploadedIdName = null;
          }),
        ),
        const SizedBox(height: 20),

        // Safi Academy Honor Code Checkbox
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: backgroundLight,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: cardBorder),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Checkbox(
                value: _honorCodeAccepted,
                activeColor: brandPrimary,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4),
                ),
                onChanged: (val) =>
                    setState(() => _honorCodeAccepted = val ?? false),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  _s('honorCode'),
                  style: const TextStyle(
                    color: textDark,
                    fontSize: 11,
                    height: 1.45,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ===========================================================================
  // CLOUDFLARE UPLOAD BOX COMPONENT
  // ===========================================================================
  Widget _buildCloudflareUploadBox({
    required String title,
    required String desc,
    required IconData icon,
    required bool isUploading,
    required String? uploadedUrl,
    String? fileName,
    required VoidCallback onTap,
    required VoidCallback onRemove,
  }) {
    final bool isDone = uploadedUrl != null && uploadedUrl.isNotEmpty;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: isDone ? emeraldGreen.withValues(alpha: 0.04) : surfaceWhite,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDone ? emeraldGreen.withValues(alpha: 0.4) : cardBorder,
          width: 1.2,
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: (isDone ? emeraldGreen : brandPrimary).withValues(
                alpha: 0.12,
              ),
              shape: BoxShape.circle,
            ),
            child: Icon(
              isDone ? Icons.cloud_done_rounded : icon,
              color: isDone ? emeraldGreen : brandPrimary,
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: textDark,
                    fontSize: 12.5,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  isDone
                      ? (fileName != null
                            ? "$fileName ✓"
                            : _s('uploadedSuccess'))
                      : desc,
                  style: TextStyle(
                    color: isDone ? emeraldGreen : textGrey,
                    fontSize: 10.5,
                    fontWeight: isDone ? FontWeight.bold : FontWeight.normal,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          if (isUploading)
            const SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(
                color: brandPrimary,
                strokeWidth: 2,
              ),
            )
          else if (isDone)
            IconButton(
              icon: const Icon(
                Icons.delete_outline_rounded,
                color: roseAccent,
                size: 20,
              ),
              onPressed: onRemove,
              tooltip: _s('removeFile'),
            )
          else
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: brandPrimary.withValues(alpha: 0.1),
                foregroundColor: brandPrimary,
                elevation: 0,
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onPressed: onTap,
              child: Text(
                _s('uploadFile'),
                style: const TextStyle(
                  fontSize: 10.5,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
        ],
      ),
    );
  }

  // ===========================================================================
  // 6. STEP NAVIGATION BUTTONS (Previous / Continue / Submit)
  // ===========================================================================
  Widget _buildStepNavigationButtons() {
    final bool isLastStep = _currentStep == _totalSteps - 1;

    return Row(
      children: [
        if (_currentStep > 0) ...[
          Expanded(
            flex: 1,
            child: OutlinedButton.icon(
              style: OutlinedButton.styleFrom(
                foregroundColor: textDark,
                side: const BorderSide(color: cardBorder, width: 1.2),
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              onPressed: () => setState(() => _currentStep--),
              icon: const Icon(Icons.arrow_back_rounded, size: 16),
              label: Text(
                _s('previous'),
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 12.5,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
        ],
        Expanded(
          flex: 2,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: isLastStep ? emeraldGreen : brandPrimary,
              foregroundColor: Colors.white,
              elevation: 0,
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            onPressed: _isSubmitting
                ? null
                : () {
                    if (isLastStep) {
                      _submitApplication();
                    } else {
                      if (_validateCurrentStep()) {
                        setState(() => _currentStep++);
                      }
                    }
                  },
            child: _isSubmitting
                ? Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Text(
                        _s('submitting'),
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 12.5,
                        ),
                      ),
                    ],
                  )
                : Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        isLastStep ? _s('submitApplication') : _s('next'),
                        style: const TextStyle(
                          fontWeight: FontWeight.w900,
                          fontSize: 13,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Icon(
                        isLastStep
                            ? Icons.check_circle_rounded
                            : Icons.arrow_forward_rounded,
                        size: 16,
                      ),
                    ],
                  ),
          ),
        ),
      ],
    );
  }

  // ===========================================================================
  // REUSABLE FORM WIDGETS
  // ===========================================================================
  Widget _buildCardWrapper({
    required String title,
    required String subtitle,
    required IconData icon,
    required List<Widget> children,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: surfaceWhite,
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
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: brandPrimary.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: brandPrimary, size: 18),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: textDark,
                        fontSize: 14.5,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    Text(
                      subtitle,
                      style: const TextStyle(color: textGrey, fontSize: 10.5),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          ...children,
        ],
      ),
    );
  }

  Widget _buildTextField({
    required String label,
    required TextEditingController controller,
    String? hint,
    int maxLines = 1,
    TextInputType keyboardType = TextInputType.text,
    bool required = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              label,
              style: const TextStyle(
                color: textDark,
                fontSize: 11.5,
                fontWeight: FontWeight.bold,
              ),
            ),
            if (required)
              const Text(
                " *",
                style: TextStyle(
                  color: roseAccent,
                  fontWeight: FontWeight.bold,
                ),
              ),
          ],
        ),
        const SizedBox(height: 5),
        TextFormField(
          controller: controller,
          maxLines: maxLines,
          keyboardType: keyboardType,
          style: const TextStyle(color: textDark, fontSize: 12.5),
          decoration: _inputDecoration(hint ?? ""),
        ),
      ],
    );
  }

  Widget _buildDropdown({
    required String label,
    required String value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: textDark,
            fontSize: 11.5,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 5),
        DropdownButtonFormField<String>(
          value: items.contains(value) ? value : items.first,
          decoration: _inputDecoration(""),
          style: const TextStyle(color: textDark, fontSize: 12.5),
          items: items
              .map(
                (item) => DropdownMenuItem(
                  value: item,
                  child: Text(
                    item,
                    style: const TextStyle(fontSize: 12.5, color: textDark),
                  ),
                ),
              )
              .toList(),
          onChanged: onChanged,
        ),
      ],
    );
  }

  InputDecoration _inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: textGrey, fontSize: 11.5),
      filled: true,
      fillColor: backgroundLight,
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: cardBorder),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: cardBorder),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: brandPrimary, width: 1.5),
      ),
    );
  }
}
