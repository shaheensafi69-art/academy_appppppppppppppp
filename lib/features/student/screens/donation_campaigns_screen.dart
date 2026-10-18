import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../core/services/language_service.dart';

/// 19-Language Dictionary for Donation & Advocacy Screen
class _DonationStrings {
  static String get(String key, String langCode, {Map<String, String>? params}) {
    final Map<String, Map<String, String>> dict = {
      'en': {
        'pageTitle': 'Safi Academy Education Fund',
        'officialInitiative': 'Official Non-Profit Initiative',
        'heroBadge': 'Save Education • Empower Afghan Girls',
        'heroTitle': 'Because Education is a Human Right, Not a Privilege',
        'heroDesc':
            'Over 1,000 days of school ban have not broken their spirit. Safi Academy provides 100% free, world-class online education in Technology, AI, Coding, and Sciences to thousands of brave Afghan girls learning secretly from their homes.',
        'donateViaWebsite': 'Donate via Official Website',
        'donateViaWebsiteSub': 'safiacademy.org/en/donate • 100% Encrypted & Verified',
        'theUrgentReality': 'The Heartbreaking Reality in Afghanistan',
        'theUrgentRealitySub': 'Why your urgent solidarity transforms lives today',
        'challenge1Title': '2.5M+ Girls Locked Out of Classrooms',
        'challenge1Desc':
            'Afghanistan remains the only country on Earth where girls are systematically barred from secondary schools and universities.',
        'challenge2Title': 'Crippling Digital Divide & Blackouts',
        'challenge2Desc':
            'Students face chronic daily power outages and struggle to afford expensive mobile internet bundles to attend live virtual lectures.',
        'challenge3Title': 'Psychological Confinement & Lost Dreams',
        'challenge3Desc':
            'Trapped behind four walls, education is their singular psychological lifeline against depression, isolation, and forced early marriage.',
        'challenge4Title': 'Severe Scarcity of Computing Devices',
        'challenge4Desc':
            'Often 4 to 5 sisters share a single broken smartphone. Thousands of brilliant minds lack basic laptops to practice writing software code.',
        'howWeHelp': 'How Safi Academy Breaks the Darkness',
        'howWeHelpSub': 'A community-powered digital revolution for freedom through knowledge',
        'feature1Title': '100% Free Tuition Forever',
        'feature1Desc':
            'Zero financial barriers. High-standard curriculum accessible on low-bandwidth mobile connections across all 34 provinces.',
        'feature2Title': 'Modern High-Demand Tech Skills',
        'feature2Desc':
            'Python programming, Web Development, Artificial Intelligence, Data Science, Graphic Design, and English mastery.',
        'feature3Title': 'World-Class Volunteer Faculty',
        'feature3Desc':
            'Passionate professors, software engineers, and scholars from the Afghan diaspora and global universities donating their time.',
        'feature4Title': 'Verified Career Certifications',
        'feature4Desc':
            'Accredited digital credentials empowering female graduates to land international remote freelance jobs and global scholarships.',
        'impactSectionTitle': 'Direct Impact of Every Contribution',
        'impactSectionSub': '100% transparent. Every dollar directly fuels a student\'s virtual classroom.',
        'tier1Amount': '\$15',
        'tier1Title': '1 Month High-Speed 4G Internet',
        'tier1Desc': 'Provides reliable mobile data bundle for a student to attend all live lectures and download study materials.',
        'tier2Amount': '\$45',
        'tier2Title': 'Semester Curriculum & Cloud Labs',
        'tier2Desc': 'Covers cloud servers, programming sandboxes, and interactive learning tools for 3 students for a full semester.',
        'tier3Amount': '\$150',
        'tier3Title': 'Device & Laptop Sponsorship',
        'tier3Desc': 'Supplies a refurbished laptop or tablet to an outstanding student in a remote province to write real software.',
        'tier4Amount': '\$350',
        'tier4Title': 'Full 1-Year Engineering Scholarship',
        'tier4Desc': 'Comprehensive 1-year mentorship, hardware support, project guidance, and remote career placement assistance.',
        'sponsorTier': 'Sponsor on Official Website',
        'statsStudents': '10,000+',
        'statsStudentsLabel': 'Active Female Students',
        'statsCourses': '120+',
        'statsCoursesLabel': 'Free Modern Courses',
        'statsFree': '100%',
        'statsFreeLabel': 'Tuition-Free & Non-Profit',
        'statsProvinces': '34',
        'statsProvincesLabel': 'Afghan Provinces Reached',
        'officialNoticeTitle': 'Why Donate Exclusively Through Our Website?',
        'officialNoticeDesc':
            'To ensure 100% international financial transparency, military-grade SSL encryption, and direct instant tax receipts, all donations are processed exclusively through our official central portal at safiacademy.org/en/donate. Safi Academy never collects payment card details inside the mobile app.',
        'openWebsiteButton': 'Go to Official Donation Portal',
        'copyLinkButton': 'Copy Official Donate URL',
        'shareCampaignButton': 'Share Campaign with Friends',
        'linkCopied': 'Official donation link copied to clipboard!',
        'studentVoicesTitle': 'Voices of Courage & Hope',
        'studentVoicesSub': 'In the words of Afghan girls learning against all odds',
        'quote1':
            '"When they locked our school gates, my entire future collapsed. Safi Academy opened a digital window to the entire universe. Today I write Python code and dream of rebuilding my country with technology."',
        'quote1Author': '— Fatima, 19, Software Student, Kabul',
        'quote2':
            '"They took away our classrooms, our uniforms, and our libraries. But they cannot take away our brains. Safi Academy is our digital sanctuary of freedom."',
        'quote2Author': '— Zahra, 21, AI & Data Science, Herat',
        'quote3':
            '"Receiving a sponsored internet package from a kind donor felt like someone broke the chains off my hands. Thank you for not forgetting us."',
        'quote3Author': '— Shabnam, 18, Web Development, Mazar-i-Sharif',
        'faqTitle': 'Frequently Asked Questions',
        'faq1Q': 'How do I know my donation reaches the students?',
        'faq1A':
            'Safi Academy publishes transparent periodic impact reports. 100% of public donations go directly to student internet subsidies, device grants, cloud infrastructure, and educational resources.',
        'faq2Q': 'What payment methods are supported on the official website?',
        'faq2A':
            'Credit & Debit Cards (Visa, MasterCard, Amex via Stripe), PayPal, Apple Pay, Google Pay, International Bank Wire (SWIFT/SEPA), and Crypto.',
        'faq3Q': 'Can I donate from outside Afghanistan?',
        'faq3A':
            'Yes! Donors from over 45 countries—including the United States, United Kingdom, Germany, Canada, Australia, and Turkey—donate securely through safiacademy.org.',
        'floatingDonate': 'Donate via Official Website',
        'floatingSub': 'safiacademy.org/en/donate • 100% Secure',
        'shareText':
            'Support Afghan girls deprived of education! Safi Academy provides 100% free online coding, AI, and science courses to thousands of girls learning bravely from home. Donate securely at: https://www.safiacademy.org/en/donate',
      },
      'fa': {
        'pageTitle': 'صندوق حمایت از آموزش دختران',
        'officialInitiative': 'نهاد رسمی غیرانتفاعی و عام‌المنفعه',
        'heroBadge': 'نجات آموزش • توانمندسازی دختران افغانستان',
        'heroTitle': 'آموزش یک حق انسانی است، نه یک امتیاز',
        'heroDesc':
            'بیش از ۱۰۰۰ روز محرومیت از مکتب و دانشگاه، اراده دختران افغانستان را نشکسته است. سافی آکادمی با ارائه دوره‌های کاملاً رایگان آنلاین در حوزه‌های هوش مصنوعی، برنامه‌نویسی، فناوری و زبان، پنجره امید و آینده را برای هزاران دختر شجاع باز نگه داشته است.',
        'donateViaWebsite': 'حمایت مالی از طریق وب‌سایت رسمی',
        'donateViaWebsiteSub': 'پرداخت امن، شفاف و معتبر در safiacademy.org',
        'theUrgentReality': 'واقعیت تلخ و دردناک در افغانستان',
        'theUrgentRealitySub': 'چرا همبستگی و کمک فوری شما امروز زندگی‌ها را دگرگون می‌کند',
        'challenge1Title': 'محرومیت بیش از ۲.۵ میلیون دختر از مکتب',
        'challenge1Desc':
            'افغانستان تنها کشور روی کره زمین است که در آن دختران و زنان به طور سیستماتیک از رفتن به مکاتب متوسطه و دانشگاه‌ها منع شده‌اند.',
        'challenge2Title': 'بحران شدید برق و اینترنت گران‌قیمت',
        'challenge2Desc':
            'شاگردان با قطعی‌های مداوم برق مواجه هستند و برای خرید بسته‌های اینترنت موبایل جهت حضور در کلاس‌های آنلاین در سختی شدید به سر می‌برند.',
        'challenge3Title': 'انزوای روحی و آرزوهای دفن‌شده',
        'challenge3Desc':
            'محبوس شدن در میان چهاردیواری خانه سلامت روحی دختران را تهدید می‌کند؛ آموزش تنها پناهگاه روانی در برابر افسردگی و ازدواج‌های اجباری است.',
        'challenge4Title': 'کمبود شدید لپ‌تاپ و تجهیزات کامپیوتری',
        'challenge4Desc':
            'گاهی ۴ تا ۵ خواهر به طور اشتراکی از یک گوشی فرسوده استفاده می‌کنند و هزاران استعداد درخشان از داشتن یک لپ‌تاپ ساده برای کدنویسی محرومند.',
        'howWeHelp': 'سافی آکادمی چگونه تاریکی را می‌شکند',
        'howWeHelpSub': 'انقلاب دیجیتال مبتنی بر مردم برای آزادی از مسیر دانایی و تخصص',
        'feature1Title': '۱۰۰٪ رایگان برای همیشه',
        'feature1Desc':
            'هیچ شهریه‌ای دریافت نمی‌شود. نصاب آموزشی پیشرفته با اینترنت کم‌سرعت موبایل در تمام ۳۴ ولایت کشور در دسترس شاگردان است.',
        'feature2Title': 'مهارت‌های مدرن بازار کار جهانی',
        'feature2Desc':
            'برنامه‌نویسی پایتون، طراحی وب، هوش مصنوعی، علوم داده، گرافیک دیزاین و تسلط به زبان انگلیسی.',
        'feature3Title': 'اساتید و دانشمندان داوطلب بین‌المللی',
        'feature3Desc':
            'پروفسورها و نخبگان افغان مقیم خارج و متخصصان بین‌المللی که با تمام عشق و تخصص، وقت خود را وقف تدریس کرده‌اند.',
        'feature4Title': 'مدارک و سرتیفیکت‌های معتبر بین‌المللی',
        'feature4Desc':
            'مدارک معتبری که به دختران امکان می‌دهد در شرکت‌های خارجی دورکاری (فریلنسری) کرده و بورسیه‌های تحصیلی جهانی به دست آورند.',
        'impactSectionTitle': 'تأثیر مستقیم و شفاف هر دونیشن',
        'impactSectionSub': 'شفافیت ۱۰۰٪؛ تک تک دلارهای کمکی مستقیماً وارد صنف درس شاگردان می‌شود.',
        'tier1Amount': '\$۱۵',
        'tier1Title': 'یک ماه اینترنت پرسرعت 4G',
        'tier1Desc': 'تأمین بسته اینترنت ماهانه برای یک شاگرد جهت شرکت در تمام لکچرهای زنده و دانلود کتاب‌ها و ویدیوها.',
        'tier2Amount': '\$۴۵',
        'tier2Title': 'هزینه کامل یک سمستر و ابزارهای کلود',
        'tier2Desc': 'پوشش سرورهای کلود، محیط‌های برنامه‌نویسی و مواد درسی برای ۳ شاگرد به مدت یک سمستر تحصیلی کامل.',
        'tier3Amount': '\$۱۵۰',
        'tier3Title': 'تأمین لپ‌تاپ یا تبلت آموزشی',
        'tier3Desc': 'خرید و اهدای یک دستگاه لپ‌تاپ یا تبلت کاربردی برای یک شاگرد نخبه در مناطق دوردست جهت کدنویسی واقعی.',
        'tier4Amount': '\$۳۵۰',
        'tier4Title': 'بورسیه کامل ۱ ساله مهندسی نرم‌افزار',
        'tier4Desc': 'حمایت همه‌جانبه یک‌ساله شامل منتورینگ، سخت‌افزار، پروژه‌های عملی و آماده‌سازی برای ورود به بازار کار دورکاری.',
        'sponsorTier': 'حمایت این بخش در وب‌سایت رسمی',
        'statsStudents': '+۱۰,۰۰۰',
        'statsStudentsLabel': 'شاگرد دختر فعال',
        'statsCourses': '+۱۲۰',
        'statsCoursesLabel': 'کورس تخصصی رایگان',
        'statsFree': '۱۰۰٪',
        'statsFreeLabel': 'رایگان و غیرانتفاعی',
        'statsProvinces': '۳۴',
        'statsProvincesLabel': 'ولایت تحت پوشش',
        'officialNoticeTitle': 'چرا دونیت تنها از طریق وب‌سایت رسمی انجام می‌شود؟',
        'officialNoticeDesc':
            'به منظور رعایت شفافیت مالی بین‌المللی، بالاترین پروتکل‌های امنیتی بانکی، و صدور رسید رسمی مالیاتی، تمامی پرداخت‌ها منحصراً از طریق پورتال مرکزی ما در safiacademy.org/en/donate پردازش می‌شوند. اپلیکیشن موبایل هیچ‌گونه اطلاعات بانکی را ذخیره نمی‌کند.',
        'openWebsiteButton': 'ورود به پورتال پرداخت در وب‌سایت رسمی',
        'copyLinkButton': 'کپی لینک رسمی دونیت',
        'shareCampaignButton': 'اشتراک‌گذاری پویش با دوستان',
        'linkCopied': 'لینک رسمی دونیت با موفقیت کپی شد!',
        'studentVoicesTitle': 'صدای شجاعت و امید',
        'studentVoicesSub': 'روایت واقعی دخترانی که با وجود تمام موانع به یادگیری ادامه می‌دهند',
        'quote1':
            '«وقتی در مکتب را به روی ما بستند، تمام دنیای من تاریک شد. سافی آکادمی پنجره‌ای به سوی کل جهان به روی من گشود. امروز من با پایتون کد می‌نویسم و آرزو دارم روزی با فناوری کشورم را بسازم.»',
        'quote1Author': '— فاطمه، ۱۹ ساله، دانش‌آموز برنامه‌نویسی، کابل',
        'quote2':
            '«آن‌ها صنف‌های درس، لباس مکتب و کتابخانه‌های ما را گرفتند، اما مغز و تفکر ما را هرگز نمی‌توانند بگیرند. سافی آکادمی پناهگاه دیجیتال آزادی ماست.»',
        'quote2Author': '— زهرا، ۲۱ ساله، دانشجوی هوش مصنوعی، هرات',
        'quote3':
            '«وقتی بسته اینترنت از طرف یک فرد خیر به من رسید، احساس کردم زنجیرها از دستانم باز شد. از اینکه ما را فراموش نکردید صمیمانه سپاسگزارم.»',
        'quote3Author': '— شبنم، ۱۸ ساله، طراحی وب، مزار شریف',
        'faqTitle': 'پرسش‌های متداول',
        'faq1Q': 'چگونه مطمئن شوم کمک مالی من به دست دختران می‌رسد؟',
        'faq1A':
            'سافی آکادمی گزارش‌های دوره‌ای شفافیت منتشر می‌کند. ۱۰۰٪ کمک‌ها مستقیماً صرف بسته‌های اینترنت شاگردان، اهدای تجهیزات و زیرساخت‌های سرور آموزشی می‌شود.',
        'faq2Q': 'چه روش‌های پرداختی در وب‌سایت رسمی پشتیبانی می‌شود؟',
        'faq2A':
            'انواع کارت‌های بانکی بین‌المللی (ویزا، مسترکارت از طریق استرایپ)، پی‌پال (PayPal)، اپل پی، گوگل پی، حواله مستقیم بانکی و ارزهای دیجیتال.',
        'faq3Q': 'آیا از خارج از افغانستان می‌توانم دونیت کنم؟',
        'faq3A':
            'بله! خیرین از بیش از ۴۵ کشور دنیا از جمله آمریکا، آلمان، انگلیس، کانادا، استرالیا و ترکیه به راحتی و با امنیت کامل از طریق وب‌سایت دونیت می‌کنند.',
        'floatingDonate': 'حمایت مالی در وب‌سایت رسمی',
        'floatingSub': 'safiacademy.org/en/donate • پرداخت امن و شفاف',
        'shareText':
            'از آموزش دختران محروم از مکتب در افغانستان حمایت کنید! سافی آکادمی دوره‌های ۱۰۰٪ رایگان برنامه‌نویسی و هوش مصنوعی را برای هزاران دختر شجاع فراهم کرده است. حمایت مالی امن در وب‌سایت رسمی: https://www.safiacademy.org/en/donate',
      },
      'ps': {
        'pageTitle': 'د نجونو د زده‌کړو د ملاتړ صندوق',
        'officialInitiative': 'رسمي غیر انتفاعي خیریه نوښت',
        'heroBadge': 'د پوهنې ژغورنه • د افغان نجونو پیاوړتیا',
        'heroTitle': 'زده‌کړه یو انساني حق دی، امتیاز نه دی',
        'heroDesc':
            'له ۱۰۰۰ ورځو زیات د ښوونځیو او پوهنتونونو بندیز د افغان نجونو هوډ مات نه کړ. صافي اکاډمۍ په پټه له خپلو کورونو څخه د زرګونو زړورو نجونو لپاره د هوښ مصنوعی، پروګرامینګ، ټکنالوژۍ او ژبو ۱۰۰٪ وړیا زده‌کړې برابرې کړې دي.',
        'donateViaWebsite': 'د رسمي وېبپاڼې له لارې مرسته وکړئ',
        'donateViaWebsiteSub': 'په safiacademy.org کې ۱۰۰٪ خوندي او باوري تادیه',
        'theUrgentReality': 'په افغانستان کې د زړه بوږنوونکی حقیقت',
        'theUrgentRealitySub': 'ولې نن ستاسو بېړنۍ مرسته ژوند بدلوي',
        'challenge1Title': 'له ۲.۵ میلیونو زیاتې نجونې له زده‌کړو محرومې شوې',
        'challenge1Desc':
            'افغانستان په نړۍ کې یوازینی هېواد دی چې نجونې پکې له ثانوي ښوونځیو او پوهنتونونو څخه په سیستماتیک ډول منع شوي دي.',
        'challenge2Title': 'د برښنا او قیمتي انټرنېټ سخت بحران',
        'challenge2Desc':
            'زده‌کوونکې هره ورځ له برښنايي ستونزو او د آنلاین درسونو لپاره د انټرنېټي کڅوړو له لوړ لګښت سره مخ دي.',
        'challenge3Title': 'روحي انزوا او بندې پاتې هیلې',
        'challenge3Desc':
            'د کور په څلورو دیوالونو کې قید پاتې کېدل د نجونو رواني روغتیا ګواښي؛ زده‌کړه د خپګان او اجباري ودونو پر وړاندې یوازینۍ تکیه ده.',
        'challenge4Title': 'د کمپیوټر او لپ‌ټاپونو سخته کمبود',
        'challenge4Desc':
            'ډېری وخت ۴ یا ۵ خویندې له یوه زوړ سمارټ‌فون څخه کار اخلي او زرګونه تکړه نجونې د پروګرامینګ لپاره د یوه لپ‌ټاپ له نشتوالي سره مخ دي.',
        'howWeHelp': 'صافي اکاډمۍ څنګه تیاره ماتوي',
        'howWeHelpSub': 'د علم او وړتیا له لارې د آزادۍ ولسي ډیجیټل پاڅون',
        'feature1Title': 'د تل لپاره ۱۰۰٪ وړیا',
        'feature1Desc':
            'هیڅ فیس نشته. لوړ معیار لرونکی نصاب په ټولو ۳۴ ولایتونو کې د کمزوري ګرځنده انټرنېټ له لارې د لاسرسي وړ دی.',
        'feature2Title': 'د نړيوال کاري بازار معاصر مهارتونه',
        'feature2Desc':
            'د پایتون پروګرامینګ، وېب ډیزاین، مصنوعي استخبارات، ډیټا ساینس او انګلیسي ژبه.',
        'feature3Title': 'نړیوال رضاکار استادان او پوهان',
        'feature3Desc':
            'له هېواده بهر مېشت افغان پوهان او نړیوال استادان چې خپل وخت او پوهه یې په پوره مینه وقف کړې ده.',
        'feature4Title': 'باوري او معتبر نړیوال اسناد',
        'feature4Desc':
            'باوري سندونه چې نجونو ته له کوره بهرنیو پروژو (فریلانسنګ) او بهرنیو بورسونو ته لار هواروي.',
        'impactSectionTitle': 'ستاسو د هرې مرستې مستقیم اغېز',
        'impactSectionSub': 'سل په سلو کې روڼتیا؛ ستاسو هره مرسته نېغه د زده‌کوونکو ټولګي ته رسېږي.',
        'tier1Amount': '\$۱۵',
        'tier1Title': 'د یوې میاشتې 4G چټک انټرنېټ',
        'tier1Desc': 'د یوې زده‌کوونکې لپاره د انټرنېټ میاشتنۍ کڅوړه ترڅو په ژوندیو درسونو کې ګډون وکړي.',
        'tier2Amount': '\$۴۵',
        'tier2Title': 'د یوه بشپړ سمستر تعلیمي وسایل',
        'tier2Desc': 'د یوه بشپړ سمستر لپاره د ۳ زده‌کوونکو د ډیجیټل کتابونو او کلاوډ سرورونو لګښت.',
        'tier3Amount': '\$۱۵۰',
        'tier3Title': 'د لپ‌ټاپ یا ټابلیټ مرسته',
        'tier3Desc': 'په لرو پرتو سیمو کې یوې تکړه زده‌کوونکې ته د کوډینګ لپاره د یوه لپ‌ټاپ یا ټابلیټ برابرول.',
        'tier4Amount': '\$۳۵۰',
        'tier4Title': 'د سافټویر انجینرۍ کلنی بورس',
        'tier4Desc': 'د یوه کال لپاره بشپړ ملاتړ، لارښوونه، تخنیکي روزنه او د لرې پرتو کارونو د موندلو زمینه برابرول.',
        'sponsorTier': 'په رسمي وېبپاڼه کې دا برخه سپانسر کړئ',
        'statsStudents': '+۱۰,۰۰۰',
        'statsStudentsLabel': 'فعالې ښځینه زده‌کوونکې',
        'statsCourses': '+۱۲۰',
        'statsCoursesLabel': 'وړیا مسلکي کورسونه',
        'statsFree': '۱۰۰٪',
        'statsFreeLabel': 'وړیا او غیر انتفاعي',
        'statsProvinces': '۳۴',
        'statsProvincesLabel': 'تر پوښښ لاندې ولایتونه',
        'officialNoticeTitle': 'ولې مرستې یوازې د رسمي وېبپاڼې له لارې کېږي؟',
        'officialNoticeDesc':
            'د نړیوالې مالي روڼتیا، د بانکي معلوماتو د ۱۰۰٪ خوندي ساتلو او د رسمي رسیدونو د ورکړې لپاره، ټولې تادیات یوازې زموږ په رسمي وېبپاڼه safiacademy.org/en/donate کې ترسره کېږي. دا اپلیکیشن ستاسو کارت معلومات نه ثبتوي.',
        'openWebsiteButton': 'رسمي وېبپاڼې ته ورشئ او مرسته وکړئ',
        'copyLinkButton': 'د رسمي مرستې لینک کاپي کړئ',
        'shareCampaignButton': 'دا کمپاین له ملګرو سره شریک کړئ',
        'linkCopied': 'د رسمي مرستې لینک کاپي شو!',
        'studentVoicesTitle': 'د زړورتیا او هیلو غږونه',
        'studentVoicesSub': 'د هغو نجونو له خولې چې د ستونزو پر وړاندې مقاومت کوي',
        'quote1':
            '«کله یې چې ښوونځي بند کړل، زما ټول راتلونکی تیاره شو. صافي اکاډمۍ راته د نړۍ پر لور نوې دروازه پرانیسته. نن زه په پایتون پروګرام لیکم او د هېواد د بیارغونې خوبونه وینم.»',
        'quote1Author': '— فاطمه، ۱۹ کلنه، کابل',
        'quote2':
            '«دوی زموږ ښوونځي واخیستل، خو زموږ فکرونه او پوهه هیڅکله نشي اخیستلی. صافي اکاډمۍ زموږ د هیلو ډیجیټل پناه ځای دی.»',
        'quote2Author': '— زهرا، ۲۱ کلنه، هرات',
        'quote3':
            '«د یوه خیرپاله لخوا ماته د انټرنېټ کڅوړې راکړه داسې وه لکه له لاسونو مې چې ځنځیرونه خلاص شول. مننه چې موږ مو نه یاست هېر کړي.»',
        'quote3Author': '— شبنم، ۱۸ کلنه، مزار شریف',
        'faqTitle': 'عامې پوښتنې',
        'faq1Q': 'زه څنګه باوري شم چې زما مرسته افغان نجونو ته رسېږي؟',
        'faq1A':
            'صافي اکاډمۍ دوره يي مالي راپورونه خپروي. ۱۰۰٪ عامه مرستې نېغ په نېغه د انټرنېټ بستو، لپ‌ټاپونو او تعلیمي سرورونو لګښتونو ته ځانګړې کېږي.',
        'faq2Q': 'په رسمي وېبپاڼه کې د تادیاتو کومې لارې شتون لري؟',
        'faq2A':
            'ویزا، ماسټرکارډ، سټرایپ، پی‌پال (PayPal)، ایپل پې، ګوګل پې، د نړیوال بانک له لارې حواله او ډیجیټل پیسې (Crypto).',
        'faq3Q': 'ایا له افغانستان څخه بهر هم مرسته کولی شم؟',
        'faq3A':
            'هو! د نړۍ له ۴۵ څخه زیاتو هېوادونو لکه امریکا، برتانیا، جرمني، کاناډا او اسټرالیا څخه خلک په خوندي ډول له safiacademy.org له لارې مرسته کوي.',
        'floatingDonate': 'په رسمي وېبپاڼه کې مرسته وکړئ',
        'floatingSub': 'safiacademy.org/en/donate • باوري او خوندي',
        'shareText':
            'له هغو افغان نجونو سره مرسته وکړئ چې له ښوونځیو منع شوې دي! صافي اکاډمۍ زرګونو زړورو نجونو ته ۱۰۰٪ وړیا آنلاین زده‌کړې برابروي. خوندي مرسته په رسمي وېبپاڼه کې: https://www.safiacademy.org/en/donate',
      },
      'ar': {
        'pageTitle': 'صندوق دعم تعليم الفتيات',
        'officialInitiative': 'مبادرة رسمية غير ربحية',
        'heroBadge': 'أنقذوا التعليم • ادعموا فتيات أفغانستان',
        'heroTitle': 'التعليم حق إنساني أصيل، وليس امتيازاً',
        'heroDesc':
            'أكثر من 1000 يوم من الحرمان من المدارس والجامعات لم يكسر عزيمتهن. تقدم أكاديمية صافي تعليماً مجانياً 100% عبر الإنترنت في البرمجة والذكاء الاصطناعي واللغات لآلاف الفتيات الشجاعات من منازلهن.',
        'donateViaWebsite': 'التبرع عبر الموقع الرسمي',
        'donateViaWebsiteSub': 'safiacademy.org/en/donate • دفع آمن ومشفر 100%',
        'theUrgentReality': 'الواقع المأساوي في أفغانستان',
        'theUrgentRealitySub': 'لماذا يغير تضامنكم الفوري اليوم مصائر أجيال',
        'challenge1Title': 'أكثر من 2.5 مليون فتاة محرومات من التعليم',
        'challenge1Desc': 'أفغانستان هي الدولة الوحيدة في العالم التي تُمنع فيها الفتيات رسمياً من ارتياد المدارس الثانوية والجامعات.',
        'challenge2Title': 'أزمة خانقة في الكهرباء والإنترنت',
        'challenge2Desc': 'انقطاع مستمر في التيار الكهربائي وصعوبة بالغة في تحمل تكاليف باقات الإنترنت لحضور المحاضرات المباشرة.',
        'challenge3Title': 'عزلة نفسية وأحلام مهددة',
        'challenge3Desc': 'الاحتجاز المنزلي القسري يهدد الصحة النفسية؛ التعليم هو طوق النجاة الوحيد ضد الاكتئاب والزواج المبكر.',
        'challenge4Title': 'نقص حاد في الأجهزة والحواسيب',
        'challenge4Desc': 'تتشارك عدة أخوات هاتفاً ذكياً قديماً، وتفتقر آلاف العقول المبدعة إلى حاسوب محمول لممارسة البرمجة.',
        'howWeHelp': 'كيف تبدد أكاديمية صافي هذا الظلام؟',
        'howWeHelpSub': 'ثورة رقمية قائمة على التضامن الإنساني نحو الحرية بالمعرفة',
        'feature1Title': 'مجاني 100% وإلى الأبد',
        'feature1Desc': 'بدون أي رسوم دراسية. مناهج متطورة متاحة حتى مع سرعات الإنترنت المنخفضة في جميع الولايات الـ 34.',
        'feature2Title': 'مهارات تقنية حديثة ومطلوبة عالمياً',
        'feature2Desc': 'برمجة بايثون، تطوير الويب، الذكاء الاصطناعي، علم البيانات، التصميم الجرافيكي، واللغة الإنجليزية.',
        'feature3Title': 'هيئة تدريسية تطوعية عالمية',
        'feature3Desc': 'أساتذة وعلماء أفغان وخبراء دوليون يتطوعون بوقتهم وخبراتهم لتعليم هؤلاء الفتيات بأعلى المعايير.',
        'feature4Title': 'شهادات مهنية معتمدة',
        'feature4Desc': 'شهادات رقمية موثقة تمكن الخريجات من العمل عن بعد عبر الإنترنت مع شركات عالمية ونيل منح دولية.',
        'impactSectionTitle': 'الأثر المباشر والشفاف لتبرعكم',
        'impactSectionSub': 'شفافية كاملة 100%؛ كل دولار يذهب مباشرة لتغطية احتياجات الطالبات التعليمية.',
        'tier1Amount': '\$15',
        'tier1Title': 'شهر إنترنت فائق السرعة 4G',
        'tier1Desc': 'يوفر باقة بيانات شهرية لطالبة لحضور المحاضرات المباشرة وتحميل الكتب الدراسية.',
        'tier2Amount': '\$45',
        'tier2Title': 'أدوات الفصل الدراسي والمختبرات السحابية',
        'tier2Desc': 'تغطية بيئات البرمجة السحابية والمراجع التعليمية لـ 3 طالبات لمدة فصل دراسي كامل.',
        'tier3Amount': '\$150',
        'tier3Title': 'تأمين جهاز حاسوب محمول (لابتوب)',
        'tier3Desc': 'شراء وإهداء حاسوب محمول لطالبة متفوقة في المناطق النائية لتمكينها من كتابة الأكواد وتطوير البرمجيات.',
        'tier4Amount': '\$350',
        'tier4Title': 'منحة دراسية سنوية كاملة في هندسة البرمجيات',
        'tier4Desc': 'رعاية شاملة لمدة عام تتضمن التدريب والمعدات والمشاريع العملية والتأهيل للعمل عن بعد.',
        'sponsorTier': 'رعاية هذا البند عبر الموقع الرسمي',
        'statsStudents': '+10,000',
        'statsStudentsLabel': 'طالبة نشطة ومستفيدة',
        'statsCourses': '+120',
        'statsCoursesLabel': 'دورة متقدمة مجانية',
        'statsFree': '100%',
        'statsFreeLabel': 'مجاني وغير ربحي',
        'statsProvinces': '34',
        'statsProvincesLabel': 'ولاية تم تغطيتها',
        'officialNoticeTitle': 'لماذا يتم التبرع حصراً عبر الموقع الرسمي؟',
        'officialNoticeDesc':
            'لضمان الشفافية المالية الدولية، وتطبيق أعلى معايير التشفير المصرفي، وإصدار إيصالات ضريبية رسمية، تتم جميع التبرعات عبر بوابتنا الرسمية safiacademy.org/en/donate. لا يقوم التطبيق بتخزين أي بيانات مصرفية.',
        'openWebsiteButton': 'الانتقال إلى بوابة التبرع الرسمية',
        'copyLinkButton': 'نسخ رابط التبرع الرسمي',
        'shareCampaignButton': 'مشاركة الحملة مع الأصدقاء',
        'linkCopied': 'تم نسخ رابط التبرع الرسمي بنجاح!',
        'studentVoicesTitle': 'أصوات الشجاعة والأمل',
        'studentVoicesSub': 'شهادات حقيقية لفتيات يواصلن التعلم رغم كل التحديات',
        'quote1':
            '«عندما أغلقت أبواب مدارسنا، انهار مستقبلي تماماً. فتحت أكاديمية صافي نافذة إلى الكون بأسره. اليوم أكتب أكواد بايثون وأحلم بإعادة إعمار وطني بالتقنية.»',
        'quote1Author': '— فاطمة، 19 سنة، كابل',
        'quote2':
            '«سلبوا منا صفوفنا وكتبنا وزينا المدرسي، لكنهم لن يستطيعوا سلب عقولنا. أكاديمية صافي هي ملاذنا الرقمي نحو الحرية.»',
        'quote2Author': '— زهراء، 21 سنة، هرات',
        'quote3':
            '«حصولي على باقة إنترنت من متبرع كريم كان بمثابة فك القيود عن يدي. شكراً لكل من لم ينسَ فتيات أفغانستان.»',
        'quote3Author': '— شبنم، 18 سنة، مزار شريف',
        'faqTitle': 'الأسئلة الشائعة',
        'faq1Q': 'كيف أضمن وصول تبرعي للفتيات؟',
        'faq1A':
            'تنشر الأكاديمية تقارير دورية للشفافية. تُخصص التبرعات 100% لباقات الإنترنت والأجهزة المحمولة والخوادم التعليمية.',
        'faq2Q': 'ما هي طرق الدفع المدعومة على الموقع؟',
        'faq2A':
            'البطاقات الائتمانية (Visa, MasterCard عبر Stripe)، PayPal، Apple Pay، Google Pay، التحويلات البنكية الدولية والعملات المشفرة.',
        'faq3Q': 'هل يمكنني التبرع من خارج أفغانستان؟',
        'faq3A':
            'نعم بكل تأكيد! يتبرع الداعمون من أكثر من 45 دولة حول العالم بكل أمان وموثوقية عبر موقعنا الرسمي.',
        'floatingDonate': 'التبرع عبر الموقع الرسمي',
        'floatingSub': 'safiacademy.org/en/donate • آمن وموثوق',
        'shareText':
            'ادعموا تعليم الفتيات المحرومات في أفغانستان! تقدم أكاديمية صافي دورات مجانية 100% في التكنولوجيا والذكاء الاصطناعي لآلاف الطالبات. تبرعوا بأمان عبر: https://www.safiacademy.org/en/donate',
      },
      'ru': {
        'pageTitle': 'Образовательный фонд Академии Сафи',
        'officialInitiative': 'Официальная некоммерческая инициатива',
        'heroBadge': 'Спасите образование • Помогите афганским девушкам',
        'heroTitle': 'Образование — это право человека, а не привилегия',
        'heroDesc':
            'Более 1000 дней запрета на посещение школ не сломили их дух. Академия Сафи предоставляет 100% бесплатное качественное онлайн-образование в сфере IT, ИИ, программирования и наук для тысяч смелых афганских девушек, обучающихся дома.',
        'donateViaWebsite': 'Пожертвовать на официальном сайте',
        'donateViaWebsiteSub': 'safiacademy.org/en/donate • 100% защищено и проверено',
        'theUrgentReality': 'Горькая реальность в Афганистане',
        'theUrgentRealitySub': 'Почему ваша солидарность меняет жизни сегодня',
        'challenge1Title': 'Более 2.5 млн девушек лишены школ',
        'challenge1Desc': 'Афганистан — единственная страна в мире, где девушкам законодательно запрещено среднее и высшее образование.',
        'challenge2Title': 'Тяжелый дефицит электричества и интернета',
        'challenge2Desc': 'Студентки учатся при постоянных отключениях света и с трудом оплачивают мобильный трафик для онлайн-уроков.',
        'challenge3Title': 'Психологическая изоляция и сломанные мечты',
        'challenge3Desc': 'Заточение в четырех стенах разрушает надежды. Обучение — единственный путь спасения от депрессии и ранних браков.',
        'challenge4Title': 'Острая нехватка компьютеров и ноутбуков',
        'challenge4Desc': 'Несколько сестер делят один старый смартфон. Тысячам талантливых девушек не на чем писать код.',
        'howWeHelp': 'Как Академия Сафи пробивает тьму',
        'howWeHelpSub': 'Цифровая революция знаний во имя свободы и будущего',
        'feature1Title': '100% бесплатно навсегда',
        'feature1Desc': 'Никакой платы за обучение. Курсы оптимизированы для слабого мобильного интернета во всех 34 провинциях.',
        'feature2Title': 'Востребованные цифровые профессии',
        'feature2Desc': 'Python, веб-разработка, искусственный интеллект, анализ данных, графический дизайн и английский язык.',
        'feature3Title': 'Международные преподаватели-волонтеры',
        'feature3Desc': 'Ученые и программисты афганской диаспоры и мировых университетов, бесплатно отдающие свое время.',
        'feature4Title': 'Международные верифицированные сертификаты',
        'feature4Desc': 'Дипломы, дающие возможность удаленной работы на зарубежные компании и поступления на международные стипендии.',
        'impactSectionTitle': 'Прозрачное воздействие каждого пожертвования',
        'impactSectionSub': '100% прозрачность: каждый доллар идет непосредственно на нужды студенток.',
        'tier1Amount': '\$15',
        'tier1Title': '1 месяц 4G интернета',
        'tier1Desc': 'Обеспечивает студентку стабильным пакетом мобильного интернета для онлайн-лекций и книг.',
        'tier2Amount': '\$45',
        'tier2Title': 'Семестр учебных материалов и облака',
        'tier2Desc': 'Оплата облачных сред разработки и электронных библиотек для 3 студенток на весь семестр.',
        'tier3Amount': '\$150',
        'tier3Title': 'Ноутбук или планшет',
        'tier3Desc': 'Приобретение и доставка ноутбука талантливой студентке в отдаленную провинцию для практики программирования.',
        'tier4Amount': '\$350',
        'tier4Title': 'Годовая инженерная стипендия',
        'tier4Desc': 'Полная поддержка на 1 год: наставничество, техника, практические проекты и содействие в удаленном трудоустройстве.',
        'sponsorTier': 'Спонсировать на официальном сайте',
        'statsStudents': '10,000+',
        'statsStudentsLabel': 'Активных студенток',
        'statsCourses': '120+',
        'statsCoursesLabel': 'Бесплатных курсов',
        'statsFree': '100%',
        'statsFreeLabel': 'Бесплатно и некоммерчески',
        'statsProvinces': '34',
        'statsProvincesLabel': 'Охваченные провинции',
        'officialNoticeTitle': 'Почему пожертвования принимаются только на сайте?',
        'officialNoticeDesc':
            'Для гарантии полной финансовой прозрачности, банковского шифрования и выдачи официальных квитанций все платежи осуществляются через сайт safiacademy.org/en/donate. Мобильное приложение не хранит банковские данные.',
        'openWebsiteButton': 'Перейти на официальный портал пожертвований',
        'copyLinkButton': 'Скопировать ссылку для доната',
        'shareCampaignButton': 'Поделиться кампанией с друзьями',
        'linkCopied': 'Официальная ссылка скопирована в буфер обмена!',
        'studentVoicesTitle': 'Голоса мужества и надежды',
        'studentVoicesSub': 'Истории афганских девушек, продолжающих учиться вопреки всему',
        'quote1':
            '«Когда закрыли школы, мой мир рухнул. Академия Сафи открыла мне окно во Вселенную. Сегодня я пишу на Python и мечтаю восстанавливать свою страну.»',
        'quote1Author': '— Фатима, 19 лет, Кабул',
        'quote2':
            '«Они отняли наши классы и форму, но они не могут отнять наш разум. Академия Сафи — наше цифровое убежище свободы.»',
        'quote2Author': '— Захра, 21 год, Герат',
        'quote3':
            '«Интернет-пакет от донора стал для меня спасением. Спасибо всем, кто не забывает о нас.»',
        'quote3Author': '— Шабнам, 18 лет, Мазари-Шариф',
        'faqTitle': 'Часто задаваемые вопросы',
        'faq1Q': 'Как узнать, что пожертвование доходит до студенток?',
        'faq1A': 'Академия публикует регулярные отчеты. Все средства идут на оплату интернета, покупку ноутбуков и поддержку серверов.',
        'faq2Q': 'Какие способы оплаты поддерживаются?',
        'faq2A': 'Банковские карты (Visa, MasterCard через Stripe), PayPal, Apple Pay, Google Pay, банковские переводы и криптовалюта.',
        'faq3Q': 'Можно ли пожертвовать из-за пределов Афганистана?',
        'faq3A': 'Да! Доноры из более чем 45 стран мира безопасно и быстро поддерживают проект через наш сайт.',
        'floatingDonate': 'Пожертвовать на официальном сайте',
        'floatingSub': 'safiacademy.org/en/donate • Безопасно',
        'shareText':
            'Поддержите афганских девушек, лишенных права на образование! Академия Сафи обучает тысячи девушек дома бесплатно. Пожертвовать: https://www.safiacademy.org/en/donate',
      },
      'tr': {
        'pageTitle': 'Safi Akademi Eğitim Fonu',
        'officialInitiative': 'Resmi Kâr Amacı Gütmeyen Girişim',
        'heroBadge': 'Eğitimi Kurtar • Afgan Kızlarını Güçlendir',
        'heroTitle': 'Eğitim Bir İnsan Hakkıdır, Ayrıcalık Değildir',
        'heroDesc':
            '1.000 günden fazla süren okul yasağı onların azmini kıramadı. Safi Akademi, evlerinde gizlice öğrenen binlerce cesur Afgan kızına Teknoloji, Yapay Zekâ ve Kodlama alanlarında %100 ücretsiz eğitim sunuyor.',
        'donateViaWebsite': 'Resmi Web Sitesinden Bağış Yap',
        'donateViaWebsiteSub': 'safiacademy.org/en/donate • %100 Güvenli ve Şifreli',
        'theUrgentReality': 'Afganistan’daki Yürek Burkan Gerçek',
        'theUrgentRealitySub': 'Dayanışmanız bugün neden hayatları değiştiriyor',
        'challenge1Title': '2.5 Milyondan Fazla Kız Okuldan Men Edildi',
        'challenge1Desc': 'Afganistan, kız çocuklarının ortaokul ve üniversiteye gitmesinin resmi olarak yasaklandığı tek ülkedir.',
        'challenge2Title': 'Ağır Elektrik Kesintileri ve İnternet Sorunu',
        'challenge2Desc': 'Öğrenciler derslere katılabilmek için yetersiz mobil veri paketlerine büyük paralar ödemek zorunda kalıyor.',
        'challenge3Title': 'Psikolojik İzolasyon ve Kırılan Hayaller',
        'challenge3Desc': 'Evlere hapsedilmek ruh sağlığını tehdit ediyor; eğitim, erken yaşta evlilik ve umutsuzluğa karşı tek kalkandır.',
        'challenge4Title': 'Cihaz ve Bilgisayar Yetersizliği',
        'challenge4Desc': 'Birçok evde 4-5 kız kardeş tek bir eski telefonu paylaşıyor; kod yazabilecekleri bilgisayarları bulunmuyor.',
        'howWeHelp': 'Safi Akademi Karanlığı Nasıl Yıkıyor?',
        'howWeHelpSub': 'Bilgi ve teknoloji yoluyla özgürlük için dijital halk hareketi',
        'feature1Title': 'Sonsuza Kadar %100 Ücretsiz',
        'feature1Desc': 'Hiçbir ücret talep edilmez. 34 vilayetin tamamında düşük hızlı mobil bağlantılarla erişilebilir müfredat.',
        'feature2Title': 'Geleceğin Dijital Meslekleri',
        'feature2Desc': 'Python, Web Geliştirme, Yapay Zekâ, Veri Bilimi, Grafik Tasarım ve İngilizce.',
        'feature3Title': 'Gönüllü Uluslararası Akademisyenler',
        'feature3Desc': 'Dünyanın dört bir yanından zamanlarını ve bilgilerini bu genç kızlara adayan fedakâr profesörler.',
        'feature4Title': 'Uluslararası Geçerli Sertifikalar',
        'feature4Desc': 'Öğrencilerin küresel şirketlerde uzaktan çalışmasını ve burs kazanmasını sağlayan resmi belgeler.',
        'impactSectionTitle': 'Bağışınızın Doğrudan ve Şeffaf Etkisi',
        'impactSectionSub': '%100 şeffaflık: Her kuruş doğrudan öğrencilerin eğitim ihtiyaçlarına harcanır.',
        'tier1Amount': '\$15',
        'tier1Title': '1 Aylık 4G Hızlı İnternet Paketi',
        'tier1Desc': 'Bir öğrencinin canlı derslere katılması ve eğitim materyallerini indirmesi için aylık internet desteği.',
        'tier2Amount': '\$45',
        'tier2Title': 'Dönemlik Bulut ve Eğitim Araçları',
        'tier2Desc': '3 öğrencinin bir dönem boyunca bulut kodlama laboratuvarlarına ve kaynaklara erişimini sağlar.',
        'tier3Amount': '\$150',
        'tier3Title': 'Dizüstü Bilgisayar Desteği',
        'tier3Desc': 'Kırsal bölgelerdeki üstün başarılı bir öğrenciye kod yazabilmesi için dizüstü bilgisayar sağlanması.',
        'tier4Amount': '\$350',
        'tier4Title': '1 Yıllık Tam Mühendislik Bursu',
        'tier4Desc': 'Donanım, mentorluk, proje danışmanlığı ve uzaktan iş bulma desteğini içeren 1 yıllık kapsamlı burs.',
        'sponsorTier': 'Resmi Sitede Destek Ol',
        'statsStudents': '10,000+',
        'statsStudentsLabel': 'Aktif Kız Öğrenci',
        'statsCourses': '120+',
        'statsCoursesLabel': 'Ücretsiz Kurs',
        'statsFree': '%100',
        'statsFreeLabel': 'Ücretsiz & Kâr Amacı Gütmeyen',
        'statsProvinces': '34',
        'statsProvincesLabel': 'Kapsanan Vilayet',
        'officialNoticeTitle': 'Neden Sadece Resmi Web Sitemizden Bağış Alıyoruz?',
        'officialNoticeDesc':
            'Uluslararası finansal şeffaflığı ve banka düzeyinde güvenliği sağlamak için tüm bağışlar safiacademy.org/en/donate adresindeki resmi portalımızdan gerçekleştirilir. Mobil uygulamamız kart bilgilerinizi asla toplamaz.',
        'openWebsiteButton': 'Resmi Bağış Portalına Git',
        'copyLinkButton': 'Resmi Bağış Linkini Kopyala',
        'shareCampaignButton': 'Kampanyayı Paylaş',
        'linkCopied': 'Resmi bağış linki panoya kopyalandı!',
        'studentVoicesTitle': 'Cesaret ve Umudun Sesi',
        'studentVoicesSub': 'Tüm engellere rağmen öğrenmeye devam eden Afgan kızlarının sözleri',
        'quote1':
            '«Okul kapıları yüzümüze kapandığında tüm dünyam karardı. Safi Akademi bana dünyaya açılan bir kapı sundu. Şimdi Python ile kod yazıyorum.»',
        'quote1Author': '— Fatıma, 19, Kabil',
        'quote2':
            '«Sınıflarımızı ve formalarımızı aldılar ama aklımızı asla alamazlar. Safi Akademi bizim özgürlük sığınağımızdır.»',
        'quote2Author': '— Zehra, 21, Herat',
        'quote3':
            '«Bir bağışçıdan internet paketi almak kollarımızdaki zincirlerin kırılması gibiydi. Bizi unutmayan herkese teşekkürler.»',
        'quote3Author': '— Şebnem, 18, Mezar-ı Şerif',
        'faqTitle': 'Sıkça Sorulan Sorular',
        'faq1Q': 'Bağışımın öğrencilere ulaştığından nasıl emin olabilirim?',
        'faq1A': 'Akademimiz düzenli şeffaflık raporları yayınlar. Fonlar internet paketlerine, bilgisayarlara ve sunuculara harcanır.',
        'faq2Q': 'Web sitesinde hangi ödeme yöntemleri geçerlidir?',
        'faq2A': 'Kredi/Banka Kartları (Stripe), PayPal, Apple Pay, Google Pay, Uluslararası Banka Havalesi ve Kripto.',
        'faq3Q': 'Yurtdışından bağış yapabilir miyim?',
        'faq3A': 'Evet! 45\'ten fazla ülkeden destekçilerimiz safiacademy.org üzerinden güvenle bağış yapmaktadır.',
        'floatingDonate': 'Resmi Siteden Bağış Yap',
        'floatingSub': 'safiacademy.org/en/donate • Güvenli',
        'shareText':
            'Eğitimden mahrum bırakılan Afgan kızlarını destekleyin! Safi Akademi binlerce genç kıza evlerinde %100 ücretsiz kodlama eğitimi veriyor. Güvenli bağış: https://www.safiacademy.org/en/donate',
      },
      'de': {
        'pageTitle': 'Safi Akademie Bildungsfonds',
        'officialInitiative': 'Offizielle gemeinnützige Initiative',
        'heroBadge': 'Bildung retten • Afghanische Mädchen stärken',
        'heroTitle': 'Bildung ist ein Menschenrecht, kein Privileg',
        'heroDesc':
            'Über 1.000 Tage Schulverbot haben ihren Willen nicht gebrochen. Die Safi Academy bietet Tausenden mutigen afghanischen Mädchen zu Hause 100% kostenlose Online-Bildung in KI, Coding und Tech.',
        'donateViaWebsite': 'Über offizielle Website spenden',
        'donateViaWebsiteSub': 'safiacademy.org/en/donate • 100% verschlüsselt & verifiziert',
        'theUrgentReality': 'Die erschütternde Realität in Afghanistan',
        'theUrgentRealitySub': 'Warum Ihre Solidarität heute Zukunft schenkt',
        'challenge1Title': 'Über 2,5 Mio. Mädchen von Schulen ausgeschlossen',
        'challenge1Desc': 'Afghanistan ist das einzige Land der Welt, in dem Mädchen der Zugang zu weiterführenden Schulen und Universitäten verboten ist.',
        'challenge2Title': 'Drastische Strom- und Internetnot',
        'challenge2Desc': 'Schülerinnen kämpfen mit Stromausfällen und teuren Mobilfunkdaten, um an Vorlesungen teilzunehmen.',
        'challenge3Title': 'Psychische Isolation und erstickte Träume',
        'challenge3Desc': 'Das Einsperren in die eigenen vier Wände gefährdet die seelische Gesundheit; Bildung ist der einzige Schutz.',
        'challenge4Title': 'Akuter Mangel an Computern & Laptops',
        'challenge4Desc': 'Mehrere Schwestern teilen sich oft ein altes Smartphone; es fehlen Laptops zum Programmieren.',
        'howWeHelp': 'Wie die Safi Academy die Dunkelheit durchbricht',
        'howWeHelpSub': 'Eine digitale Bildungsrevolution für Selbstbestimmung und Freiheit',
        'feature1Title': '100% kostenlos für immer',
        'feature1Desc': 'Keine Gebühren. Barrierefreier Lehrplan über Mobilfunk in allen 34 Provinzen zugänglich.',
        'feature2Title': 'Zukunftsorientierte IT-Kompetenzen',
        'feature2Desc': 'Python, Webentwicklung, Künstliche Intelligenz, Data Science, Design und Englisch.',
        'feature3Title': 'Internationale ehrenamtliche Dozenten',
        'feature3Desc': 'Wissenschaftler und Ingenieure der Diaspora, die ihr Wissen mit vollem Herzen spenden.',
        'feature4Title': 'Zertifizierte Abschlüsse',
        'feature4Desc': 'Anerkannte Qualifikationen, die Absolventinnen weltweite Remote-Jobs und Stipendien ermöglichen.',
        'impactSectionTitle': 'Transparente Wirkung Ihrer Spende',
        'impactSectionSub': '100% Transparenz: Jeder Euro kommt direkt den Schülerinnen zugute.',
        'tier1Amount': '\$15',
        'tier1Title': '1 Monat 4G-Highspeed-Internet',
        'tier1Desc': 'Finanziert das Datenvolumen einer Schülerin für Live-Vorlesungen und Lehrmaterialien.',
        'tier2Amount': '\$45',
        'tier2Title': 'Semester-Lehrmittel & Cloud-Tools',
        'tier2Desc': 'Deckt Cloud-Programmierumgebungen und Bibliotheken für 3 Schülerinnen für ein volles Semester ab.',
        'tier3Amount': '\$150',
        'tier3Title': 'Laptop-Patenschaft',
        'tier3Desc': 'Finanziert einen Laptop für eine talentierte Schülerin in abgelegenen Regionen.',
        'tier4Amount': '\$350',
        'tier4Title': '1-Jahres-Vollstipendium IT-Engineering',
        'tier4Desc': 'Einjähriges Mentoring, Hardware, praktische Projekte und Unterstützung bei der Jobvermittlung.',
        'sponsorTier': 'Auf offizieller Website fördern',
        'statsStudents': '10.000+',
        'statsStudentsLabel': 'Aktive Schülerinnen',
        'statsCourses': '120+',
        'statsCoursesLabel': 'Kostenlose Kurse',
        'statsFree': '100%',
        'statsFreeLabel': 'Gemeinnützig & Frei',
        'statsProvinces': '34',
        'statsProvincesLabel': 'Erreichte Provinzen',
        'officialNoticeTitle': 'Warum Spenden nur über unsere Website laufen?',
        'officialNoticeDesc':
            'Um absolute finanzielle Transparenz, Bankensicherheit und offizielle Quittungen zu garantieren, werden alle Spenden sicher über safiacademy.org/en/donate abgewickelt. Die App erfasst keine Zahlungsdaten.',
        'openWebsiteButton': 'Zum offiziellen Spendenportal',
        'copyLinkButton': 'Offiziellen Link kopieren',
        'shareCampaignButton': 'Kampagne teilen',
        'linkCopied': 'Offizieller Spendenlink in Zwischenablage kopiert!',
        'studentVoicesTitle': 'Stimmen des Mutes',
        'studentVoicesSub': 'Worte afghanischer Mädchen, die allen Widerständen trotzen',
        'quote1':
            '«Als die Schulen geschlossen wurden, schien alles verloren. Die Safi Academy öffnete mir ein Tor zur Welt. Heute programmiere ich in Python.»',
        'quote1Author': '— Fatima, 19, Kabul',
        'quote2':
            '«Sie nahmen uns unsere Schulen, aber unseren Verstand können sie uns nicht nehmen. Die Safi Academy ist unser Zufluchtsort.»',
        'quote2Author': '— Zahra, 21, Herat',
        'quote3':
            '«Ein Internetpaket gespendet zu bekommen, war wie das Sprengen von Fesseln. Danke an alle, die an uns glauben.»',
        'quote3Author': '— Shabnam, 18, Mazar-i-Sharif',
        'faqTitle': 'Häufig gestellte Fragen',
        'faq1Q': 'Wie wird sichergestellt, dass meine Spende ankommt?',
        'faq1A': 'Die Akademie veröffentlicht transparente Berichte. Spenden fließen direkt in Internetpakete, Laptops und Server.',
        'faq2Q': 'Welche Zahlungsmethoden gibt es auf der Website?',
        'faq2A': 'Kreditkarten (Stripe), PayPal, Apple Pay, Google Pay, SEPA-Banküberweisung und Krypto.',
        'faq3Q': 'Kann ich aus dem Ausland spenden?',
        'faq3A': 'Ja! Förderer aus über 45 Ländern spenden sicher über safiacademy.org.',
        'floatingDonate': 'Auf Website spenden',
        'floatingSub': 'safiacademy.org/en/donate • Sicher',
        'shareText':
            'Unterstützen Sie afghanische Mädchen! Die Safi Academy bietet 100% kostenlose Online-Ausbildung in Tech & Coding. Jetzt sicher spenden: https://www.safiacademy.org/en/donate',
      },
      'fr': {
        'pageTitle': 'Fonds d’Éducation Académie Safi',
        'officialInitiative': 'Initiative officielle à but non lucratif',
        'heroBadge': 'Sauver l’éducation • Autonomiser les filles afghanes',
        'heroTitle': 'L’éducation est un droit humain, pas un privilège',
        'heroDesc':
            'Plus de 1 000 jours d’interdiction scolaire n’ont pas brisé leur volonté. L’Académie Safi offre une formation en ligne 100% gratuite en IA, programmation et sciences à des milliers de filles courageuses.',
        'donateViaWebsite': 'Faire un don sur le site officiel',
        'donateViaWebsiteSub': 'safiacademy.org/en/donate • 100% sécurisé et vérifié',
        'theUrgentReality': 'La réalité déchirante en Afghanistan',
        'theUrgentRealitySub': 'Pourquoi votre solidarité change des vies aujourd’hui',
        'challenge1Title': 'Plus de 2,5 millions de filles privées d’école',
        'challenge1Desc': 'L’Afghanistan est le seul pays au monde où l’enseignement secondaire et supérieur est interdit aux femmes.',
        'challenge2Title': 'Coupures d’électricité et coût d’Internet',
        'challenge2Desc': 'Les étudiantes étudient dans l’obscurité et peinent à payer les forfaits mobiles pour assister aux cours.',
        'challenge3Title': 'Isolement psychologique et espoirs brisés',
        'challenge3Desc': 'L’enfermement menace la santé mentale ; l’éducation est leur seul rempart contre le désespoir.',
        'challenge4Title': 'Pénurie critique d’ordinateurs portables',
        'challenge4Desc': 'Plusieurs sœurs partagent un vieux smartphone ; elles manquent d’ordinateurs pour coder.',
        'howWeHelp': 'Comment l’Académie Safi éclaire l’avenir',
        'howWeHelpSub': 'Une révolution numérique communautaire pour la liberté par le savoir',
        'feature1Title': '100% gratuit pour toujours',
        'feature1Desc': 'Aucun frais. Cours accessibles avec une connexion mobile modeste dans les 34 provinces.',
        'feature2Title': 'Compétences numériques de pointe',
        'feature2Desc': 'Python, développement web, intelligence artificielle, science des données, design et anglais.',
        'feature3Title': 'Corps professoral bénévole mondial',
        'feature3Desc': 'Des universitaires et ingénieurs dévoués de la diaspora qui offrent gracieusement leur temps.',
        'feature4Title': 'Certifications professionnelles reconnues',
        'feature4Desc': 'Des diplômes vérifiables permettant aux diplômées de décrocher des emplois freelance internationaux.',
        'impactSectionTitle': 'L’impact direct et transparent de votre don',
        'impactSectionSub': 'Transparence totale : chaque don est investi directement dans la formation des étudiantes.',
        'tier1Amount': '\$15',
        'tier1Title': '1 mois d’Internet 4G haut débit',
        'tier1Desc': 'Fournit le forfait mobile nécessaire pour suivre tous les cours en direct et télécharger les manuels.',
        'tier2Amount': '\$45',
        'tier2Title': 'Outils d’apprentissage & Cloud pour un semestre',
        'tier2Desc': 'Finance les environnements cloud et les ressources pédagogiques pour 3 étudiantes pendant un semestre.',
        'tier3Amount': '\$150',
        'tier3Title': 'Parrainage d’un ordinateur portable',
        'tier3Desc': 'Offre un ordinateur à une étudiante méritante en province pour coder concrètement.',
        'tier4Amount': '\$350',
        'tier4Title': 'Bourse annuelle complète en ingénierie logicielle',
        'tier4Desc': 'Un an de mentorat, matériel, projets pratiques et insertion professionnelle à distance.',
        'sponsorTier': 'Parrainer sur le site officiel',
        'statsStudents': '10 000+',
        'statsStudentsLabel': 'Étudiantes actives',
        'statsCourses': '120+',
        'statsCoursesLabel': 'Cours gratuits',
        'statsFree': '100%',
        'statsFreeLabel': 'Gratuit et solidaire',
        'statsProvinces': '34',
        'statsProvincesLabel': 'Provinces couvertes',
        'officialNoticeTitle': 'Pourquoi les dons se font uniquement sur le site ?',
        'officialNoticeDesc':
            'Pour garantir une transparence financière totale, la sécurité bancaire SSL et la délivrance de reçus fiscaux, tous les dons sont traités sur safiacademy.org/en/donate. L’application mobile ne collecte aucune coordonnée bancaire.',
        'openWebsiteButton': 'Aller sur le portail officiel de don',
        'copyLinkButton': 'Copier le lien officiel',
        'shareCampaignButton': 'Partager la campagne',
        'linkCopied': 'Lien officiel copié dans le presse-papiers !',
        'studentVoicesTitle': 'Voix de courage et d’espoir',
        'studentVoicesSub': 'Témoignages de jeunes filles étudiant malgré l’adversité',
        'quote1':
            '« Quand ils ont fermé nos écoles, tout s’est effondré. L’Académie Safi m’a ouvert une fenêtre sur le monde. Aujourd’hui, je code en Python. »',
        'quote1Author': '— Fatima, 19 ans, Kaboul',
        'quote2':
            '« Ils nous ont pris nos classes, mais ils ne pourront jamais nous prendre nos esprits. L’Académie Safi est notre sanctuaire. »',
        'quote2Author': '— Zahra, 21 ans, Hérat',
        'quote3':
            '« Recevoir un forfait Internet a été comme briser mes chaînes. Merci à ceux qui ne nous oublient pas. »',
        'quote3Author': '— Shabnam, 18 ans, Mazar-i-Sharif',
        'faqTitle': 'Questions fréquentes',
        'faq1Q': 'Comment être sûr que mon don parvient aux étudiantes ?',
        'faq1A': 'L’Académie publie des rapports financiers réguliers. Les fonds financent les connexions, les ordinateurs et les serveurs.',
        'faq2Q': 'Quels moyens de paiement sont acceptés sur le site ?',
        'faq2A': 'Cartes bancaires (Stripe), PayPal, Apple Pay, Google Pay, virement bancaire et cryptomonnaies.',
        'faq3Q': 'Puis-je donner depuis l’étranger ?',
        'faq3A': 'Oui ! Des donateurs de plus de 45 pays soutiennent nos étudiantes en toute sécurité via safiacademy.org.',
        'floatingDonate': 'Donner sur le site officiel',
        'floatingSub': 'safiacademy.org/en/donate • Sécurisé',
        'shareText':
            'Soutenez l’éducation des filles afghanes privées d’école ! L’Académie Safi forme gratuitement des milliers de filles au numérique. Don sécurisé : https://www.safiacademy.org/en/donate',
      },
      'ur': {
        'pageTitle': 'صافی اکیڈمی ایجوکیشن فنڈ',
        'officialInitiative': 'سرکاری غیر منافع بخش اقدام',
        'heroBadge': 'تعلیم بچائیں • افغان لڑکیوں کو بااختیار بنائیں',
        'heroTitle': 'تعلیم بنیادی انسانی حق ہے، کوئی رعایت نہیں',
        'heroDesc':
            '1000 دن سے زیادہ اسکولوں پر پابندی ان کے جذبوں کو نہ توڑ سکی۔ صافی اکیڈمی ہزاروں بہادر افغان بچیوں کو گھر بیٹھے آئی ٹی، کوڈنگ، اے آئی اور زبانوں کی 100 فیصد مفت آن لائن تعلیم فراہم کر رہی ہے۔',
        'donateViaWebsite': 'سرکاری ویب سائٹ سے عطیہ کریں',
        'donateViaWebsiteSub': 'safiacademy.org/en/donate • محفوظ اور شفاف ادائیگی',
        'theUrgentReality': 'افغانستان میں دل دہلا دینے والی حقیقت',
        'theUrgentRealitySub': 'آپ کا بروقت تعاون آج کیوں زندگیاں بدل رہا ہے',
        'challenge1Title': '25 لاکھ سے زائد بچیاں اسکولوں سے محروم',
        'challenge1Desc': 'افغانستان دنیا کا واحد ملک ہے جہاں بچیوں کے سیکنڈری اسکول اور یونیورسٹی جانے پر سرکاری پابندی ہے۔',
        'challenge2Title': 'بجلی کے بحران اور مہنگے انٹرنیٹ کی پریشانی',
        'challenge2Desc': 'طالبات بجلی کی بندش اور آن لائن کلاسز کے لیے انٹرنیٹ پیکجز کے اخراجات برداشت کرنے میں بے حد پریشان ہیں۔',
        'challenge3Title': 'ذہنی تنہائی اور دبی ہوئی امیدیں',
        'challenge3Desc': 'گھر کی چاردیواری میں قید رہنا ذہنی صحت کو خطرے میں ڈال رہا ہے؛ تعلیم ہی ان کی واحد امید ہے۔',
        'challenge4Title': 'کمپیوٹر اور لیپ ٹاپ کی شدید قلت',
        'challenge4Desc': 'اکثر چار پانچ بہنیں ایک پرانے اسمارٹ فون پر پڑھتی ہیں؛ کوڈنگ کے لیے لیپ ٹاپ میسر نہیں۔',
        'howWeHelp': 'صافی اکیڈمی تاریکی کو کیسے دور کرتی ہے',
        'howWeHelpSub': 'علم اور ہنر کے ذریعے آزادی کا ایک ڈیجیٹل عوامی انقلاب',
        'feature1Title': 'ہمیشہ کے لیے 100٪ مفت',
        'feature1Desc': 'کوئی فیس نہیں۔ تمام 34 صوبوں میں موبائل انٹرنیٹ پر آسانی سے دستیاب نصاب۔',
        'feature2Title': 'عالمی مارکیٹ کے جدید ترین ہنر',
        'feature2Desc': 'پائتھن پروگرامنگ، ویب ڈیولپمنٹ، مصنوعی ذہانت، ڈیٹا سائنس اور انگریزی۔',
        'feature3Title': 'دنیا بھر سے رضا کار اساتذہ',
        'feature3Desc': 'بیرون ملک مقیم افغان اسکالرز اور بین الاقوامی اساتذہ جو اپنا قیمتی وقت وقف کر رہے ہیں۔',
        'feature4Title': 'مصدقہ بین الاقوامی اسناد',
        'feature4Desc': 'ایسی اسناد جن سے طالبات گھر بیٹھے آن لائن بین الاقوامی جابز اور اسکالرشپس حاصل کر سکیں۔',
        'impactSectionTitle': 'آپ کے ہر عطیے کا براہ راست اثر',
        'impactSectionSub': '100٪ شفافیت: آپ کا ایک ایک روپیہ سیدھا طالبات کی تعلیم پر خرچ ہوتا ہے۔',
        'tier1Amount': '\$15',
        'tier1Title': '1 ماہ کا تیز رفتار 4G انٹرنیٹ',
        'tier1Desc': 'طالبہ کے لیے ماہانہ ڈیٹا پیکج تاکہ وہ تمام لائیو کلاسز اور کتب حاصل کر سکے۔',
        'tier2Amount': '\$45',
        'tier2Title': 'سمسٹر کے تعلیمی وسائل اور کلاؤڈ سرورز',
        'tier2Desc': 'پورے سمسٹر کے لیے 3 طالبات کے ڈیجیٹل ٹولز اور کلاؤڈ لیبز کے اخراجات۔',
        'tier3Amount': '\$150',
        'tier3Title': 'لیپ ٹاپ کی فراہمی',
        'tier3Desc': 'دور دراز علاقے کی باصلاحیت طالبہ کو کوڈنگ کے لیے لیپ ٹاپ مہیا کرنا۔',
        'tier4Amount': '\$350',
        'tier4Title': '1 سال کا مکمل انجینئرنگ وظیفہ',
        'tier4Desc': 'ایک سال کی رہنمائی، ہارڈویئر، عملی پروجیکٹس اور آن لائن ملازمت کی تیاری۔',
        'sponsorTier': 'سرکاری ویب سائٹ پر اسپانسر کریں',
        'statsStudents': '+10,000',
        'statsStudentsLabel': 'طالبات زیر تعلیم',
        'statsCourses': '+120',
        'statsCoursesLabel': 'مفت کورسز',
        'statsFree': '100%',
        'statsFreeLabel': 'مفت اور فلاحی',
        'statsProvinces': '34',
        'statsProvincesLabel': 'صوبے زیر احاطہ',
        'officialNoticeTitle': 'عطیات صرف سرکاری ویب سائٹ سے کیوں؟',
        'officialNoticeDesc':
            'بین الاقوامی مالیاتی شفافیت اور بینکنگ سیکیورٹی کو یقینی بنانے کے لیے تمام عطیات صرف ہماری مرکزی ویب سائٹ safiacademy.org/en/donate پر وصول کیے جاتے ہیں۔ موبائل ایپ کارڈ کی تفصیلات محفوظ نہیں کرتی۔',
        'openWebsiteButton': 'سرکاری ڈونیشن پورٹل پر جائیں',
        'copyLinkButton': 'عطیہ لنک کاپی کریں',
        'shareCampaignButton': 'مہم شیئر کریں',
        'linkCopied': 'عطیہ کا لنک کاپی ہو گیا!',
        'studentVoicesTitle': 'حوصلے اور امید کی آوازیں',
        'studentVoicesSub': 'تمام تر مشکلات کے باوجود پڑھنے والی افغان بچیوں کے تاثرات',
        'quote1':
            '«جب اسکول بند ہوئے تو دنیا تاریک ہو گئی۔ صافی اکیڈمی نے میرے لیے دنیا کے دروازے کھول دیے۔ آج میں پائتھن پر کوڈ کرتی ہوں۔»',
        'quote1Author': '— فاطمہ، 19 سال، کابل',
        'quote2':
            '«انہوں نے ہمارے اسکول چھین لیے مگر وہ ہماری عقل اور سوچ کو قید نہیں کر سکتے۔ صافی اکیڈمی ہماری آزادی کی پناہ گاہ ہے۔»',
        'quote2Author': '— زہرا، 21 سال، ہرات',
        'quote3':
            '«انٹرنیٹ پیکج ملنے پر محسوس ہوا جیسے میرے ہاتھوں کی زنجیریں کھل گئی ہوں۔ ہمیں نہ بھولنے پر شکریہ۔»',
        'quote3Author': '— شبنم، 18 سال، مزار شریف',
        'faqTitle': 'عام سوالات',
        'faq1Q': 'میں کیسے جانوں کہ میرا عطیہ طالبات تک پہنچا؟',
        'faq1A': 'اکیڈمی باقاعدہ رپورٹ شائع کرتی ہے۔ تمام رقوم انٹرنیٹ، لیپ ٹاپ اور سرورز پر خرچ ہوتی ہیں۔',
        'faq2Q': 'ویب سائٹ پر ادائیگی کے کون سے طریقے ہیں؟',
        'faq2A': 'ویزا، ماسٹر کارڈ (Stripe)، پے پال (PayPal)، ایپل پے، گوگل پے اور بینک ٹرانسفر۔',
        'faq3Q': 'کیا میں افغانستان سے باہر سے عطیہ دے سکتا ہوں؟',
        'faq3A': 'جی ہاں! دنیا کے 45 سے زائد ممالک سے خیر خواہ ویب سائٹ کے ذریعے محفوظ عطیہ بھیجتے ہیں۔',
        'floatingDonate': 'سرکاری ویب سائٹ سے عطیہ کریں',
        'floatingSub': 'safiacademy.org/en/donate • محفوظ',
        'shareText':
            'تعلیم سے محروم افغان بچیوں کا ساتھ دیں! صافی اکیڈمی ہزاروں بچیوں کو مفت آئی ٹی تعلیم دے رہی ہے۔ محفوظ عطیہ کریں: https://www.safiacademy.org/en/donate',
      },
      'es': {
        'pageTitle': 'Fondo de Educación Academia Safi',
        'officialInitiative': 'Iniciativa oficial sin fines de lucro',
        'heroBadge': 'Salva la educación • Empodera a las niñas afganas',
        'heroTitle': 'La educación es un derecho humano, no un privilegio',
        'heroDesc':
            'Más de 1.000 días de prohibición escolar no han quebrado su espíritu. Safi Academy brinda educación en línea 100% gratuita en tecnología, IA y programación a miles de valientes niñas afganas.',
        'donateViaWebsite': 'Donar a través del sitio web oficial',
        'donateViaWebsiteSub': 'safiacademy.org/en/donate • 100% seguro y verificado',
        'theUrgentReality': 'La desgarradora realidad en Afganistán',
        'theUrgentRealitySub': 'Por qué tu solidaridad transforma vidas hoy',
        'challenge1Title': 'Más de 2.5 millones de niñas sin escuela',
        'challenge1Desc': 'Afganistán es el único país del mundo donde se prohíbe formalmente la educación secundaria y superior a las mujeres.',
        'challenge2Title': 'Cortes de electricidad y costoso internet',
        'challenge2Desc': 'Las estudiantes enfrentan apagones y les cuesta pagar datos móviles para asistir a clases virtuales.',
        'challenge3Title': 'Aislamiento psicológico y sueños truncados',
        'challenge3Desc': 'El encierro amenaza su salud mental; la educación es su único refugio contra la depresión.',
        'challenge4Title': 'Grave escasez de computadoras',
        'challenge4Desc': 'Varias hermanas comparten un único teléfono; carecen de portátiles para programar.',
        'howWeHelp': 'Cómo Safi Academy disipa la oscuridad',
        'howWeHelpSub': 'Una revolución digital comunitaria por la libertad a través del saber',
        'feature1Title': '100% gratuita para siempre',
        'feature1Desc': 'Sin tarifas. Accesible con conexiones móviles modestas en las 34 provincias.',
        'feature2Title': 'Habilidades tecnológicas de vanguardia',
        'feature2Desc': 'Python, desarrollo web, inteligencia artificial, ciencia de datos, diseño e inglés.',
        'feature3Title': 'Docentes voluntarios internacionales',
        'feature3Desc': 'Académicos e ingenieros de la diáspora que donan su tiempo y conocimiento con pasión.',
        'feature4Title': 'Certificaciones con validez internacional',
        'feature4Desc': 'Acreditaciones que permiten a las graduadas acceder a empleos remotos internacionales y becas.',
        'impactSectionTitle': 'Impacto directo y transparente de tu donación',
        'impactSectionSub': '100% transparente: cada dólar va directamente a la formación de las estudiantes.',
        'tier1Amount': '\$15',
        'tier1Title': '1 mes de internet móvil 4G',
        'tier1Desc': 'Otorga paquete de datos a una estudiante para asistir a clases en vivo y descargar libros.',
        'tier2Amount': '\$45',
        'tier2Title': 'Herramientas y laboratorios en la nube por un semestre',
        'tier2Desc': 'Cubre recursos digitales y entornos de programación para 3 alumnas durante un semestre.',
        'tier3Amount': '\$150',
        'tier3Title': 'Patrocinio de una laptop',
        'tier3Desc': 'Provee una computadora portátil a una alumna talentosa en zonas remotas para practicar código.',
        'tier4Amount': '\$350',
        'tier4Title': 'Beca anual completa de ingeniería de software',
        'tier4Desc': 'Un año completo de tutoría, equipo, proyectos prácticos e inserción laboral remota.',
        'sponsorTier': 'Patrocinar en el sitio oficial',
        'statsStudents': '10,000+',
        'statsStudentsLabel': 'Estudiantes activas',
        'statsCourses': '120+',
        'statsCoursesLabel': 'Cursos gratuitos',
        'statsFree': '100%',
        'statsFreeLabel': 'Sin fines de lucro',
        'statsProvinces': '34',
        'statsProvincesLabel': 'Provincias alcanzadas',
        'officialNoticeTitle': '¿Por qué donar solo a través de nuestro sitio web?',
        'officialNoticeDesc':
            'Para garantizar máxima transparencia financiera, cifrado bancario y recibos oficiales, todas las donaciones se realizan en safiacademy.org/en/donate. La app no recopila datos de pago.',
        'openWebsiteButton': 'Ir al portal oficial de donaciones',
        'copyLinkButton': 'Copiar enlace oficial de donación',
        'shareCampaignButton': 'Compartir campaña con amigos',
        'linkCopied': '¡Enlace oficial copiado al portapapeles!',
        'studentVoicesTitle': 'Voces de valentía y esperanza',
        'studentVoicesSub': 'Testimonios de niñas afganas que desafían la adversidad',
        'quote1':
            '«Cuando cerraron las escuelas, mi futuro desapareció. Safi Academy me abrió las puertas al mundo. Hoy programo en Python.»',
        'quote1Author': '— Fatima, 19 años, Kabul',
        'quote2':
            '«Nos quitaron las aulas, pero jamás nos quitarán nuestras mentes. Safi Academy es nuestro refugio digital.»',
        'quote2Author': '— Zahra, 21 años, Herat',
        'quote3':
            '«Recibir internet de un donante fue como romper cadenas. Gracias a quienes no nos olvidan.»',
        'quote3Author': '— Shabnam, 18 años, Mazar-i-Sharif',
        'faqTitle': 'Preguntas frecuentes',
        'faq1Q': '¿Cómo sé que mi donación llega a las alumnas?',
        'faq1A': 'La academia publica informes periódicos de transparencia. El 100% financia internet, laptops y servidores.',
        'faq2Q': '¿Qué métodos de pago acepta el sitio oficial?',
        'faq2A': 'Tarjetas (Visa, MasterCard vía Stripe), PayPal, Apple Pay, Google Pay, transferencia y criptomonedas.',
        'faq3Q': '¿Puedo donar desde fuera de Afganistán?',
        'faq3A': '¡Sí! Donantes de más de 45 países donan con seguridad a través de safiacademy.org.',
        'floatingDonate': 'Donar en el sitio oficial',
        'floatingSub': 'safiacademy.org/en/donate • Seguro',
        'shareText':
            '¡Apoya la educación de las niñas afganas! Safi Academy brinda formación gratuita en tecnología y programación. Dona de forma segura en: https://www.safiacademy.org/en/donate',
      },
      'zh': {
        'pageTitle': '萨菲学院教育基金',
        'officialInitiative': '官方非营利公益计划',
        'heroBadge': '拯救教育 • 赋能阿富汗女性',
        'heroTitle': '受教育是基本人权，而非特权',
        'heroDesc':
            '长达1000多天的禁学并未击垮她们的信念。萨菲学院为数千名在家秘密求学的阿富汗女孩提供人工智能、编程、科技与语言100%全免费在线教育。',
        'donateViaWebsite': '通过官方网站进行捐款',
        'donateViaWebsiteSub': 'safiacademy.org/en/donate • 100%安全加密渠道',
        'theUrgentReality': '阿富汗令人心碎的教育困境',
        'theUrgentRealitySub': '为什么您今天的援助正在改写生命轨迹',
        'challenge1Title': '250多万女孩被剥夺进校权利',
        'challenge1Desc': '阿富汗是全球唯一官方禁止女性接受中学和大学教育的国家。',
        'challenge2Title': '电力极度匮乏与高昂网络资费',
        'challenge2Desc': '学生们在频繁停电中摸黑苦读，微薄的家庭收入难以承担在线听课的手机流量费。',
        'challenge3Title': '精神幽禁与被泯灭的未来',
        'challenge3Desc': '困于四壁严重摧残身心健康；教育是她们免于抑郁和早婚的唯一希望灯塔。',
        'challenge4Title': '电子设备与电脑严重短缺',
        'challenge4Desc': '往往四五个姐妹共用一部破旧手机；缺乏能够用于编程实操的笔记本电脑。',
        'howWeHelp': '萨菲学院如何冲破黑暗',
        'howWeHelpSub': '以知识与技能赋能自由的全民数字教育革命',
        'feature1Title': '永久100%免费入学',
        'feature1Desc': '不收分文。适配低带宽手机网络的优质课程已覆盖全国全部34个省份。',
        'feature2Title': '全球热门数字前沿技能',
        'feature2Desc': 'Python编程、全栈开发、人工智能、数据科学、视觉设计及高级英语。',
        'feature3Title': '国际顶尖学者志愿执教',
        'feature3Desc': '阿富汗海外学者与全球知名大学教授无私奉献时间与专业知识。',
        'feature4Title': '国际官方认证学业证书',
        'feature4Desc': '可验证的权威学历认证，助力学员承接国际远程自由职业并赢取全球留学奖学金。',
        'impactSectionTitle': '每一笔善款的透明去向与实效',
        'impactSectionSub': '100%资金公开透明，每一分善款直接转化为学员的课堂资源。',
        'tier1Amount': '\$15',
        'tier1Title': '1个月 4G 高速移动流量',
        'tier1Desc': '资助一名学员全月参加实时网络直播大课并下载核心专业教材。',
        'tier2Amount': '\$45',
        'tier2Title': '单学期云端实训与教学工具',
        'tier2Desc': '为3名学员提供整整一个学期的云端编程沙箱、数字图书及教学服务。',
        'tier3Amount': '\$150',
        'tier3Title': '笔记本电脑赞助',
        'tier3Desc': '为偏远省份品学兼优的女孩购置一台实用的笔记本电脑，使其真正掌握软件编程。',
        'tier4Amount': '\$350',
        'tier4Title': '1年期软件工程全额奖学金',
        'tier4Desc': '包含全年一对一导师辅导、硬件支持、实战项目指导以及海外远程就业对接。',
        'sponsorTier': '在官方网站赞助此项目',
        'statsStudents': '10,000+',
        'statsStudentsLabel': '在读女学员',
        'statsCourses': '120+',
        'statsCoursesLabel': '全免费精品课',
        'statsFree': '100%',
        'statsFreeLabel': '全免费公益',
        'statsProvinces': '34',
        'statsProvincesLabel': '覆盖全国省份',
        'officialNoticeTitle': '为什么捐款必须通过官方网站进行？',
        'officialNoticeDesc':
            '为保障国际财务透明度、最高银行级加密以及官方捐款凭据的开具，所有善款统一在官网 safiacademy.org/en/donate 结算。本移动应用绝不搜集任何支付卡敏感数据。',
        'openWebsiteButton': '进入官方捐赠安全门户',
        'copyLinkButton': '复制官方捐款网址',
        'shareCampaignButton': '分享此行动给朋友',
        'linkCopied': '官方捐赠链接已成功复制到剪贴板！',
        'studentVoicesTitle': '勇气与希望之声',
        'studentVoicesSub': '冲破阻碍坚守求学之路的阿富汗女孩心声',
        'quote1':
            '“当校门在我们眼前关闭时，世界化作一片漆黑。萨菲学院为我打开了一扇通往全宇宙的窗。今天我能写Python代码，并梦想用科技重塑我的家园。”',
        'quote1Author': '— 法蒂玛，19岁，喀布尔',
        'quote2':
            '“他们夺走了我们的教室与校服，但永远夺不走我们的头脑。萨菲学院是我们守护自由的数字圣殿。”',
        'quote2Author': '— 扎赫拉，21岁，赫拉特',
        'quote3':
            '“收到好心人资助的流量包，就像解开了捆绑在我双手上的绳索。谢谢大家从未忘记我们。”',
        'quote3Author': '— 莎布娜姆，18岁，马扎里沙里夫',
        'faqTitle': '常见问题解答',
        'faq1Q': '如何确认我的善款切实验之于学员？',
        'faq1A': '学院定期发布详尽审计报告，100%善款直接投向流量补贴、电脑采购与云端教学。',
        'faq2Q': '官方网站支持哪些安全支付方式？',
        'faq2A': '国际信用卡（Visa、MasterCard通过Stripe）、PayPal、Apple Pay、Google Pay、国际电汇和加密货币。',
        'faq3Q': '阿富汗境外人士可以捐款吗？',
        'faq3A': '完全可以！全球45个以上的国家爱心人士均在 safiacademy.org 安全便捷完成捐助。',
        'floatingDonate': '在官方网站进行捐助',
        'floatingSub': 'safiacademy.org/en/donate • 官方正规',
        'shareText':
            '支持被剥夺受教育权的阿富汗女孩！萨菲学院为数千名女孩提供免费AI与编程课程。官方捐赠通道：https://www.safiacademy.org/en/donate',
      },
      'hi': {
        'pageTitle': 'साफ़ी अकादमी शिक्षा कोष',
        'officialInitiative': 'आधिकारिक गैर-लाभकारी पहल',
        'heroBadge': 'शिक्षा बचाएं • अफगान बेटियों को सशक्त बनाएं',
        'heroTitle': 'शिक्षा हर इंसान का मौलिक अधिकार है, कोई विशेषाधिकार नहीं',
        'heroDesc':
            '1000 से अधिक दिनों के स्कूल प्रतिबंध ने उनके हौसलों को नहीं तोड़ा। साफ़ी अकादमी हजारों बहादुर अफगान बेटियों को घर बैठे एआई, कोडिंग और तकनीक की 100% मुफ्त शिक्षा प्रदान कर रही है।',
        'donateViaWebsite': 'आधिकारिक वेबसाइट के माध्यम से दान करें',
        'donateViaWebsiteSub': 'safiacademy.org/en/donate • 100% सुरक्षित और सत्यापित',
        'theUrgentReality': 'अफगानिस्तान में शिक्षा का गंभीर संकट',
        'theUrgentRealitySub': 'आपकी एकजुटता आज क्यों जीवन बदल रही है',
        'challenge1Title': '25 लाख से अधिक लड़कियां स्कूलों से वंचित',
        'challenge1Desc': 'अफगानिस्तान दुनिया का एकमात्र देश है जहां लड़कियों के माध्यमिक स्कूल और विश्वविद्यालय जाने पर पूर्ण प्रतिबंध है।',
        'challenge2Title': 'बिजली कटौती और महंगे इंटरनेट का संकट',
        'challenge2Desc': 'छात्राएं अंधेरे में पढ़ने को मजबूर हैं और ऑनलाइन कक्षाओं के लिए मोबाइल डेटा का खर्च उठाना भारी पड़ रहा है।',
        'challenge3Title': 'मानसिक अलगाव और दम तोड़ते सपने',
        'challenge3Desc': 'चारदीवारी में बंद रहना मानसिक स्वास्थ्य के लिए खतरा है; शिक्षा ही उनके स्वाभिमान और उम्मीद की किरण है।',
        'challenge4Title': 'कंप्यूटर और लैपटॉप की भारी कमी',
        'challenge4Desc': 'परिवार में कई बहनें एक पुराना फोन साझा करती हैं; कोडिंग अभ्यास के लिए लैपटॉप उपलब्ध नहीं हैं।',
        'howWeHelp': 'साफ़ी अकादमी अंधेरे को कैसे मिटा रही है',
        'howWeHelpSub': 'ज्ञान और हुनर के जरिए आजादी की एक डिजिटल क्रांति',
        'feature1Title': 'हमेशा के लिए 100% मुफ्त',
        'feature1Desc': 'कोई शुल्क नहीं। सभी 34 प्रांतों में धीमे मोबाइल इंटरनेट पर भी आसानी से चलने वाला पाठ्यक्रम।',
        'feature2Title': 'भविष्य के आधुनिक तकनीकी कौशल',
        'feature2Desc': 'पायथन प्रोग्रामिंग, वेब डेवलपमेंट, आर्टिफिशियल इंटेलिजेंस, डेटा साइंस और अंग्रेजी।',
        'feature3Title': 'वैश्विक स्वयंसेवी शिक्षक',
        'feature3Desc': 'विदेशों में रहने वाले विद्वान और तकनीकी विशेषज्ञ जो अपना समय निस्वार्थ भाव से दे रहे हैं।',
        'feature4Title': 'प्रमाणित अंतर्राष्ट्रीय डिग्रियां',
        'feature4Desc': 'मान्यता प्राप्त प्रमाणपत्र जिससे छात्राएं घर बैठे अंतर्राष्ट्रीय फ्रीलांस काम और छात्रवृत्तियां पा सकें।',
        'impactSectionTitle': 'आपके हर योगदान का सीधा और पारदर्शी प्रभाव',
        'impactSectionSub': '100% पारदर्शिता: आपका एक-एक डॉलर सीधे छात्राओं की पढ़ाई पर खर्च होता है।',
        'tier1Amount': '\$15',
        'tier1Title': '1 महीने का हाई-स्पीड 4G इंटरनेट',
        'tier1Desc': 'एक छात्रा को लाइव कक्षाओं और पुस्तकों के लिए पूरे महीने का डेटा पैक प्रदान करता है।',
        'tier2Amount': '\$45',
        'tier2Title': 'पूरे सेमेस्टर के डिजिटल टूल्स',
        'tier2Desc': '3 छात्राओं के लिए पूरे सेमेस्टर के क्लाउड लैब और अध्ययन सामग्री का खर्च।',
        'tier3Amount': '\$150',
        'tier3Title': 'लैपटॉप प्रायोजन',
        'tier3Desc': 'दूरदराज के इलाके की प्रतिभाशाली छात्रा को कोडिंग अभ्यास के लिए एक उपयोगी लैपटॉप भेंट करना।',
        'tier4Amount': '\$350',
        'tier4Title': '1 वर्ष की पूर्ण सॉफ्टवेयर इंजीनियरिंग छात्रवृत्ति',
        'tier4Desc': 'एक वर्ष का पूर्ण मार्गदर्शन, हार्डवेयर सहायता, प्रोजेक्ट्स और रिमोट जॉब की तैयारी।',
        'sponsorTier': 'आधिकारिक वेबसाइट पर प्रायोजित करें',
        'statsStudents': '10,000+',
        'statsStudentsLabel': 'सक्रिय छात्राएं',
        'statsCourses': '120+',
        'statsCoursesLabel': 'मुफ्त ऑनलाइन कोर्स',
        'statsFree': '100%',
        'statsFreeLabel': 'मुफ्त व गैर-लाभकारी',
        'statsProvinces': '34',
        'statsProvincesLabel': 'कवर किए गए प्रांत',
        'officialNoticeTitle': 'दान केवल आधिकारिक वेबसाइट से ही क्यों?',
        'officialNoticeDesc':
            'वित्तीय पारदर्शिता, बैंक स्तर की सुरक्षा और आधिकारिक रसीद के लिए सभी दान safiacademy.org/en/donate पर स्वीकार किए जाते हैं। मोबाइल ऐप पर कोई बैंकिंग डेटा नहीं लिया जाता।',
        'openWebsiteButton': 'आधिकारिक दान पोर्टल पर जाएं',
        'copyLinkButton': 'दान का लिंक कॉपी करें',
        'shareCampaignButton': 'अभियान दोस्तों के साथ साझा करें',
        'linkCopied': 'आधिकारिक दान लिंक कॉपी हो गया!',
        'studentVoicesTitle': 'साहस और उम्मीद की आवाजें',
        'studentVoicesSub': 'मुश्किलों के बीच पढ़ाई जारी रखने वाली अफगान बेटियों के शब्द',
        'quote1':
            '«जब स्कूल बंद हुए, तो ऐसा लगा दुनिया खत्म हो गई। साफ़ी अकादमी ने मेरे लिए पूरी दुनिया के दरवाजे खोल दिए। आज मैं पायथन में कोड लिखती हूं।»',
        'quote1Author': '— फातिमा, 19 वर्ष, काबुल',
        'quote2':
            '«उन्होंने हमारी कक्षाएं छीन लीं, लेकिन वे हमारे दिमाग को कभी नहीं छीन सकते। साफ़ी अकादमी हमारी आजादी की पनाहगाह है।»',
        'quote2Author': '— ज़हरा, 21 वर्ष, हेरात',
        'quote3':
            '«किसी नेक इंसान से इंटरनेट पैक मिलना मेरी जंजीरें टूटने जैसा था। हमें न भूलने के लिए दिल से शुक्रिया।»',
        'quote3Author': '— शबनम, 18 वर्ष, मजार-ए-शरीफ',
        'faqTitle': 'अक्सर पूछे जाने वाले सवाल',
        'faq1Q': 'मुझे कैसे पता चलेगा कि मेरा दान छात्राओं तक पहुंचा?',
        'faq1A': 'अकादमी नियमित रिपोर्ट प्रकाशित करती है। 100% दान इंटरनेट पैक, लैपटॉप और सर्वर पर खर्च होता है।',
        'faq2Q': 'वेबसाइट पर भुगतान के कौन से तरीके हैं?',
        'faq2A': 'क्रेडिट/डेबिट कार्ड (Stripe), PayPal, Apple Pay, Google Pay, बैंक ट्रांसफर और क्रिप्टो।',
        'faq3Q': 'क्या मैं भारत या अन्य देशों से दान कर सकता हूं?',
        'faq3A': 'जी हां! 45 से अधिक देशों के लोग safiacademy.org के जरिए सुरक्षित दान करते हैं।',
        'floatingDonate': 'आधिकारिक वेबसाइट पर दान करें',
        'floatingSub': 'safiacademy.org/en/donate • सुरक्षित',
        'shareText':
            'शिक्षा से वंचित अफगान बेटियों का साथ दें! साफ़ी अकादमी हजारों लड़कियों को मुफ्त कोडिंग सिखा रही है। सुरक्षित दान करें: https://www.safiacademy.org/en/donate',
      },
      'it': {
        'pageTitle': 'Fondo per l’Istruzione Accademia Safi',
        'officialInitiative': 'Iniziativa ufficiale senza scopo di lucro',
        'heroBadge': 'Salva l’istruzione • Dai potere alle ragazze afghane',
        'heroTitle': 'L’istruzione è un diritto umano, non un privilegio',
        'heroDesc':
            'Oltre 1.000 giorni di divieto scolastico non hanno spezzato la loro volontà. Safi Academy offre istruzione online gratuita al 100% in tecnologia, IA e coding a migliaia di coraggiose ragazze.',
        'donateViaWebsite': 'Dona tramite il sito ufficiale',
        'donateViaWebsiteSub': 'safiacademy.org/en/donate • 100% crittografato e verificato',
        'theUrgentReality': 'La straziante realtà in Afghanistan',
        'theUrgentRealitySub': 'Perché la tua solidarietà cambia la vita oggi',
        'challenge1Title': 'Oltre 2,5 milioni di ragazze senza scuola',
        'challenge1Desc': 'L’Afghanistan è l’unico paese al mondo in cui l’istruzione secondaria e superiore è vietata alle donne.',
        'challenge2Title': 'Gravi blackout e internet costoso',
        'challenge2Desc': 'Le studentesse lottano contro le interruzioni di corrente e faticano a pagare i dati mobili per le lezioni.',
        'challenge3Title': 'Isolamento mentale e sogni infranti',
        'challenge3Desc': 'La reclusione tra le mura domestiche mina la salute mentale; lo studio è l’unica via di fuga.',
        'challenge4Title': 'Grave carenza di computer portatili',
        'challenge4Desc': 'Più sorelle condividono un solo smartphone; mancano computer portatili per scrivere codice.',
        'howWeHelp': 'Come Safi Academy squarcia l’oscurità',
        'howWeHelpSub': 'Una rivoluzione digitale comunitaria per la libertà attraverso la conoscenza',
        'feature1Title': 'Gratuito al 100% per sempre',
        'feature1Desc': 'Nessuna retta. Programma accessibile su reti mobili modeste in tutte le 34 province.',
        'feature2Title': 'Competenze tecnologiche all’avanguardia',
        'feature2Desc': 'Python, sviluppo web, intelligenza artificiale, data science, grafica e inglese.',
        'feature3Title': 'Docenti volontari internazionali',
        'feature3Desc': 'Accademici e ingegneri della diaspora che donano il loro tempo e la loro passione.',
        'feature4Title': 'Certificazioni verificate e spendibili',
        'feature4Desc': 'Qualifiche che permettono alle studentesse di lavorare da remoto per aziende internazionali.',
        'impactSectionTitle': 'L’impatto trasparente di ogni donazione',
        'impactSectionSub': '100% di trasparenza: ogni donazione sostiene direttamente le studentesse.',
        'tier1Amount': '\$15',
        'tier1Title': '1 mese di connessione 4G ad alta velocità',
        'tier1Desc': 'Fornisce il traffico dati necessario per seguire le lezioni in diretta e scaricare i libri.',
        'tier2Amount': '\$45',
        'tier2Title': 'Risorse digitali e cloud per un semestre',
        'tier2Desc': 'Copre i laboratori di codice cloud e il materiale per 3 studentesse per un intero semestre.',
        'tier3Amount': '\$150',
        'tier3Title': 'Donazione di un computer portatile',
        'tier3Desc': 'Fornisce un computer a una studentessa meritevole per imparare a programmare concretamente.',
        'tier4Amount': '\$350',
        'tier4Title': 'Borsa di studio annuale in ingegneria del software',
        'tier4Desc': 'Un anno intero di tutoraggio, hardware, progetti pratici e orientamento al lavoro da remoto.',
        'sponsorTier': 'Sostieni sul sito ufficiale',
        'statsStudents': '10.000+',
        'statsStudentsLabel': 'Studentesse attive',
        'statsCourses': '120+',
        'statsCoursesLabel': 'Corsi gratuiti',
        'statsFree': '100%',
        'statsFreeLabel': 'Senza scopo di lucro',
        'statsProvinces': '34',
        'statsProvincesLabel': 'Province coperte',
        'officialNoticeTitle': 'Perché donare solo tramite il nostro sito web?',
        'officialNoticeDesc':
            'Per assicurare trasparenza finanziaria, crittografia bancaria e ricevute fiscali, tutte le donazioni vengono effettuate su safiacademy.org/en/donate. L’app non memorizza dati di pagamento.',
        'openWebsiteButton': 'Vai al portale ufficiale delle donazioni',
        'copyLinkButton': 'Copia link ufficiale di donazione',
        'shareCampaignButton': 'Condividi la campagna',
        'linkCopied': 'Link ufficiale copiato negli appunti!',
        'studentVoicesTitle': 'Voci di coraggio e speranza',
        'studentVoicesSub': 'Le parole delle ragazze afghane che studiano contro ogni ostacolo',
        'quote1':
            '«Quando hanno chiuso le nostre scuole, il mio futuro è svanito. Safi Academy mi ha aperto una finestra sul mondo. Oggi programmo in Python.»',
        'quote1Author': '— Fatima, 19 anni, Kabul',
        'quote2':
            '«Ci hanno tolto le aule, ma non potranno mai toglierci le nostre menti. Safi Academy è il nostro santuario digitale.»',
        'quote2Author': '— Zahra, 21 anni, Herat',
        'quote3':
            '«Ricevere un pacchetto internet è stato come spezzare le catene. Grazie a chi non ci dimentica.»',
        'quote3Author': '— Shabnam, 18 anni, Mazar-i-Sharif',
        'faqTitle': 'Domande frequenti',
        'faq1Q': 'Come posso essere sicuro che la donazione arrivi alle studentesse?',
        'faq1A': 'L’accademia pubblica report trasparenti. I fondi coprono internet, computer e infrastrutture cloud.',
        'faq2Q': 'Quali metodi di pagamento sono supportati?',
        'faq2A': 'Carte di credito (Stripe), PayPal, Apple Pay, Google Pay, bonifico bancario e criptovalute.',
        'faq3Q': 'Posso donare dall’estero?',
        'faq3A': 'Sì! Donatori da oltre 45 paesi sostengono il progetto in sicurezza tramite safiacademy.org.',
        'floatingDonate': 'Dona sul sito ufficiale',
        'floatingSub': 'safiacademy.org/en/donate • Sicuro',
        'shareText':
            'Sostieni l’istruzione delle ragazze afghane! Safi Academy insegna coding e intelligenza artificiale gratuitamente a migliaia di ragazze. Dona ora: https://www.safiacademy.org/en/donate',
      },
      'pt': {
        'pageTitle': 'Fundo de Educação da Academia Safi',
        'officialInitiative': 'Iniciativa oficial sem fins lucrativos',
        'heroBadge': 'Salve a educação • Empodere as meninas afegãs',
        'heroTitle': 'A educação é um direito humano, não um privilégio',
        'heroDesc':
            'Mais de 1.000 dias de proibição escolar não abalaram sua determinação. A Safi Academy oferece educação online 100% gratuita em tecnologia, IA e programação para milhares de jovens corajosas.',
        'donateViaWebsite': 'Doar através do site oficial',
        'donateViaWebsiteSub': 'safiacademy.org/en/donate • 100% seguro e verificado',
        'theUrgentReality': 'A comovente realidade no Afeganistão',
        'theUrgentRealitySub': 'Por que sua solidariedade transforma vidas hoje',
        'challenge1Title': 'Mais de 2,5 milhões de meninas sem escola',
        'challenge1Desc': 'O Afeganistão é o único país do mundo onde o ensino secundário e superior é proibido para mulheres.',
        'challenge2Title': 'Falta de energia e internet de alto custo',
        'challenge2Desc': 'As estudantes enfrentam apagões e não têm recursos para comprar pacotes de dados para assistir às aulas.',
        'challenge3Title': 'Isolamento emocional e sonhos silenciados',
        'challenge3Desc': 'O confinamento ameaça a saúde mental; a educação é seu único refúgio contra o desespero e o casamento infantil.',
        'challenge4Title': 'Falta grave de computadores e laptops',
        'challenge4Desc': 'Várias irmãs dividem um único smartphone antigo; faltam notebooks para praticar desenvolvimento de software.',
        'howWeHelp': 'Como a Safi Academy rompe a escuridão',
        'howWeHelpSub': 'Uma revolução digital comunitária pela liberdade por meio do conhecimento',
        'feature1Title': '100% gratuita para sempre',
        'feature1Desc': 'Sem custos. Currículo acessível em conexões móveis simples em todas as 34 províncias.',
        'feature2Title': 'Habilidades tecnológicas de ponta',
        'feature2Desc': 'Python, desenvolvimento web, inteligência artificial, ciência de dados, design e inglês.',
        'feature3Title': 'Corpo docente voluntário global',
        'feature3Desc': 'Professores e especialistas da diáspora que doam seu tempo e talento com grande paixão.',
        'feature4Title': 'Certificados com validação internacional',
        'feature4Desc': 'Credenciais que permitem às alunas trabalhar remotamente para empresas estrangeiras e conseguir bolsas.',
        'impactSectionTitle': 'Impacto direto e transparente da sua doação',
        'impactSectionSub': '100% de transparência: cada recurso é investido diretamente no ensino das alunas.',
        'tier1Amount': '\$15',
        'tier1Title': '1 mês de internet 4G de alta velocidade',
        'tier1Desc': 'Garante o pacote de dados para uma aluna assistir a todas as aulas e baixar os livros.',
        'tier2Amount': '\$45',
        'tier2Title': 'Ferramentas de nuvem para um semestre',
        'tier2Desc': 'Cobre laboratórios em nuvem e materiais digitais para 3 alunas por um semestre inteiro.',
        'tier3Amount': '\$150',
        'tier3Title': 'Patrocínio de um notebook',
        'tier3Desc': 'Oferece um notebook para uma aluna talentosa no interior para que ela aprenda a programar na prática.',
        'tier4Amount': '\$350',
        'tier4Title': 'Bolsa anual de engenharia de software',
        'tier4Desc': 'Um ano de mentoria, hardware, projetos práticos e orientação para trabalho remoto internacional.',
        'sponsorTier': 'Apoiar no site oficial',
        'statsStudents': '10.000+',
        'statsStudentsLabel': 'Alunas ativas',
        'statsCourses': '120+',
        'statsCoursesLabel': 'Cursos gratuitos',
        'statsFree': '100%',
        'statsFreeLabel': 'Sem fins lucrativos',
        'statsProvinces': '34',
        'statsProvincesLabel': 'Províncias atendidas',
        'officialNoticeTitle': 'Por que doar exclusivamente pelo nosso site?',
        'officialNoticeDesc':
            'Para garantir total transparência internacional, criptografia bancária e emissão de recibos fiscais, todas as doações são realizadas em safiacademy.org/en/donate. O aplicativo não coleta dados de pagamento.',
        'openWebsiteButton': 'Ir ao portal oficial de doação',
        'copyLinkButton': 'Copiar link oficial de doação',
        'shareCampaignButton': 'Compartilhar campanha',
        'linkCopied': 'Link oficial copiado para a área de transferência!',
        'studentVoicesTitle': 'Vozes de coragem e esperança',
        'studentVoicesSub': 'Depoimentos de jovens afegãs que continuam estudando apesar de tudo',
        'quote1':
            '«Quando fecharam nossas escolas, meu futuro desmoronou. A Safi Academy abriu uma janela para o mundo. Hoje programo em Python.»',
        'quote1Author': '— Fatima, 19 anos, Cabul',
        'quote2':
            '«Eles tiraram nossas salas de aula, mas nunca tirarão nossas mentes. A Safi Academy é nosso santuário digital.»',
        'quote2Author': '— Zahra, 21 anos, Herat',
        'quote3':
            '«Receber um pacote de internet foi como quebrar correntes. Obrigado a todos que não se esquecem de nós.»',
        'quote3Author': '— Shabnam, 18 anos, Mazar-i-Sharif',
        'faqTitle': 'Perguntas frequentes',
        'faq1Q': 'Como sei que minha doação chega às alunas?',
        'faq1A': 'A academia publica relatórios de transparência regulares. 100% dos fundos vão para internet, computadores e servidores.',
        'faq2Q': 'Quais formas de pagamento são aceitas no site?',
        'faq2A': 'Cartões de crédito (Stripe), PayPal, Apple Pay, Google Pay, transferência bancária e criptomoedas.',
        'faq3Q': 'Posso doar morando fora do Afeganistão?',
        'faq3A': 'Sim! Doadores de mais de 45 países apoiam o projeto de forma segura em safiacademy.org.',
        'floatingDonate': 'Doar pelo site oficial',
        'floatingSub': 'safiacademy.org/en/donate • Seguro',
        'shareText':
            'Apoie a educação de meninas afegãs! A Safi Academy ensina programação e IA gratuitamente para milhares de jovens. Doe com segurança: https://www.safiacademy.org/en/donate',
      },
      'ja': {
        'pageTitle': 'サフィ・アカデミー教育基金',
        'officialInitiative': '公式非営利教育イニシアチブ',
        'heroBadge': '教育を救おう • アフガニスタンの少女たちに力を',
        'heroTitle': '教育は特権ではなく、すべての人の基本的人権です',
        'heroDesc':
            '1000日以上にわたる通学禁止令も彼女たちの学ぶ意志を奪えませんでした。サフィ・アカデミーは自宅で学ぶアフガニスタンの少女たちにAIやプログラミングの完全無料教育を提供しています。',
        'donateViaWebsite': '公式サイトから寄付する',
        'donateViaWebsiteSub': 'safiacademy.org/en/donate • 100%安全で暗号化された決済',
        'theUrgentReality': 'アフガニスタンにおける深刻な教育危機',
        'theUrgentRealitySub': 'あなたの温かい支援が彼女たちの明日を切り拓きます',
        'challenge1Title': '250万人以上の女子生徒が通学を禁止されています',
        'challenge1Desc': 'アフガニスタンは中等教育および大学への女子の通学が禁止されている世界唯一の国です。',
        'challenge2Title': '頻発する停電と高額な通信費の負担',
        'challenge2Desc': '暗闇の中で勉強し、講義を受けるためのモバイルデータ通信費の支払いに苦しんでいます。',
        'challenge3Title': '精神的な孤立と閉ざされた夢',
        'challenge3Desc': '外出禁止は心の健康を奪います。教育こそが絶望や早期結婚から彼女たちを守る唯一の希望です。',
        'challenge4Title': 'パソコンやタブレット端末の深刻な不足',
        'challenge4Desc': '古いスマホを姉妹で共有しており、実際にコードを書いて学ぶためのノートパソコンがありません。',
        'howWeHelp': 'サフィ・アカデミーが灯す希望の光',
        'howWeHelpSub': '知識とテクノロジーで自由を掴むためのデジタル教育革命',
        'feature1Title': '生涯完全無料の教育',
        'feature1Desc': '授業料は一切不要。低速回線でも全国34州どこからでも受講できます。',
        'feature2Title': 'グローバルに通用する先端ITスキル',
        'feature2Desc': 'Pythonプログラミング、Web開発、AI、データサイエンス、英語など。',
        'feature3Title': '世界中のボランティア講師陣',
        'feature3Desc': '海外在住のアフガン人学者や世界各国のエンジニアが無償で指導にあたっています。',
        'feature4Title': '国際認証デジタル修了証明書',
        'feature4Desc': '海外の遠隔フリーランス案件の獲得や海外大学への奨学金申請に直結する修了証を発行。',
        'impactSectionTitle': '寄付金がもたらす直接的で透明な成果',
        'impactSectionSub': '100%の透明性。いただいたご支援はすべて生徒たちの学習環境に還元されます。',
        'tier1Amount': '\$15',
        'tier1Title': '1ヶ月分の4G高速インターネット',
        'tier1Desc': 'オンライン講義の受講や教材ダウンロードに必要な1ヶ月分の通信データを提供します。',
        'tier2Amount': '\$45',
        'tier2Title': '1学期分のクラウド学習環境',
        'tier2Desc': '生徒3人分の1学期にわたるクラウド開発環境とデジタル教材の費用を賄います。',
        'tier3Amount': '\$150',
        'tier3Title': 'ノートパソコン1台の提供',
        'tier3Desc': '地方の優秀な生徒に実際のプログラミングを行うためのノートパソコンを届けます。',
        'tier4Amount': '\$350',
        'tier4Title': '1年間のソフトウェア工学フル奨学金',
        'tier4Desc': '1年間の個別メンター指導、実戦開発プロジェクト、海外リモート就職支援を含みます。',
        'sponsorTier': '公式サイトでこの枠を支援する',
        'statsStudents': '10,000+',
        'statsStudentsLabel': '在籍中の女子生徒',
        'statsCourses': '120+',
        'statsCoursesLabel': '無料専門講座',
        'statsFree': '100%',
        'statsFreeLabel': '完全無料・非営利',
        'statsProvinces': '34',
        'statsProvincesLabel': '支援対象州',
        'officialNoticeTitle': '公式サイト限定で寄付を募る理由',
        'officialNoticeDesc':
            '国際的な透明性の確保、最高レベルの決済セキュリティ、公的な寄付受領書の発行のため、寄付手続きはすべて公式サイト safiacademy.org/en/donate にて行われます。アプリ内でカード情報は保持されません。',
        'openWebsiteButton': '公式寄付ポータルへ移動する',
        'copyLinkButton': '公式寄付URLをコピー',
        'shareCampaignButton': 'この活動を友人にシェアする',
        'linkCopied': '公式寄付リンクをクリップボードにコピーしました！',
        'studentVoicesTitle': '勇気と希望の声',
        'studentVoicesSub': '困難の中でも学び続けるアフガニスタンの少女たちの言葉',
        'quote1':
            '«学校の門が閉ざされたとき、私の世界は終わったと思いました。サフィ・アカデミーが世界への扉を開いてくれました。今日、私はPythonでコードを書いています。»',
        'quote1Author': '— ファティマ（19歳）、カブール',
        'quote2':
            '«教室や制服は奪われても、私たちの知性を奪うことは誰にもできません。サフィ・アカデミーは私たちの自由の聖域です。»',
        'quote2Author': '— ザフラ（21歳）、ヘラート',
        'quote3':
            '«インターネットの支援を受けたとき、手かせが外れたような気がしました。私たちを忘れないでいてくれてありがとう。»',
        'quote3Author': '— シャブナム（18歳）、マザーリシャリーフ',
        'faqTitle': 'よくあるご質問',
        'faq1Q': '寄付金が確実に生徒に届いているか確認できますか？',
        'faq1A': '定期的に透明性レポートを発行しています。寄付金の100%が通信費、PC、教育サーバーに充てられます。',
        'faq2Q': '公式サイトではどのような決済方法が使えますか？',
        'faq2A': 'クレジットカード（Stripe）、PayPal、Apple Pay、Google Pay、国際銀行振込、暗号資産に対応しています。',
        'faq3Q': '日本や海外から寄付できますか？',
        'faq3A': 'はい！世界45か国以上の支援者が公式サイトから安全に寄付を行っています。',
        'floatingDonate': '公式サイトから寄付する',
        'floatingSub': 'safiacademy.org/en/donate • 安全・確実',
        'shareText':
            'アフガニスタンの女子教育を応援してください！サフィ・アカデミーは数千人の少女に無料でプログラミングを教えています。安全な公式寄付窓口：https://www.safiacademy.org/en/donate',
      },
      'ko': {
        'pageTitle': '사피 아카데미 교육 기금',
        'officialInitiative': '공식 비영리 교육 이니셔티브',
        'heroBadge': '교육을 구합시다 • 아프간 소녀들에게 희망을',
        'heroTitle': '교육은 특권이 아니라 모든 인간의 기본 권리입니다',
        'heroDesc':
            '1,000일이 넘는 교육 금지 조치도 소녀들의 꿈을 꺾지 못했습니다. 사피 아카데미는 자택에서 비밀리에 학업을 이어가는 아프간 소녀들에게 100% 무료 온라인 IT 및 코딩 교육을 제공합니다.',
        'donateViaWebsite': '공식 웹사이트를 통해 기부하기',
        'donateViaWebsiteSub': 'safiacademy.org/en/donate • 100% 안전하고 검증된 결제',
        'theUrgentReality': '아프가니스탄의 안타까운 현실',
        'theUrgentRealitySub': '여러분의 따뜻한 연대가 왜 오늘 생명을 구하는지',
        'challenge1Title': '250만 명 이상의 여학생 학교 출입 금지',
        'challenge1Desc': '아프가니스탄은 여학생의 중등 및 대학교육이 공식적으로 금지된 전 세계 유일한 국가입니다.',
        'challenge2Title': '극심한 전력난과 비싼 통신비',
        'challenge2Desc': '학생들은 어둠 속에서 공부하며, 원격 수업을 듣기 위한 모바일 데이터를 구매하는 데 큰 어려움을 겪고 있습니다.',
        'challenge3Title': '정신적 고립과 꺾여버린 꿈',
        'challenge3Desc': '집안에만 갇혀 지내는 것은 정신 건강을 위협합니다. 배움이야말로 우울증과 조혼을 막는 유일한 방패입니다.',
        'challenge4Title': '컴퓨터 및 노트북의 극심한 부족',
        'challenge4Desc': '낡은 스마트폰 하나를 여러 자매가 돌려쓰며, 실제 프로그래밍을 연습할 노트북이 없습니다.',
        'howWeHelp': '사피 아카데미가 어둠을 밝히는 방법',
        'howWeHelpSub': '지식과 기술을 통해 자유를 되찾는 디지털 교육 혁명',
        'feature1Title': '평생 100% 전액 무료',
        'feature1Desc': '수업료는 0원입니다. 34개 전 주에서 저속 인터넷 환경에서도 수강할 수 있도록 설계되었습니다.',
        'feature2Title': '미래 유망 첨단 IT 기술 교육',
        'feature2Desc': '파이썬, 웹 개발, 인공지능, 데이터 사이언스, 그래픽 디자인 및 비즈니스 영어.',
        'feature3Title': '글로벌 자원봉사 교수진',
        'feature3Desc': '해외 거주 아프간 지식인들과 전 세계 유수 대학의 연구원들이 재능 기부로 강의합니다.',
        'feature4Title': '검증 가능한 국제 인증 수료증',
        'feature4Desc': '해외 기업 원격 프리랜서 취업 및 해외 대학 장학금 지원이 가능한 공인 수료증 발급.',
        'impactSectionTitle': '모든 후원금의 투명하고 직접적인 결실',
        'impactSectionSub': '100% 투명성: 단 1달러도 빠짐없이 학생들의 교육 환경에 직접 투입됩니다.',
        'tier1Amount': '\$15',
        'tier1Title': '1개월 4G 초고속 인터넷 지원',
        'tier1Desc': '학생이 온라인 실시간 강의에 참석하고 교재를 다운로드할 수 있는 1달러 모바일 데이터를 지원합니다.',
        'tier2Amount': '\$45',
        'tier2Title': '한 학기 클라우드 학습 도구 지원',
        'tier2Desc': '학생 3명이 한 학기 동안 클라우드 프로그래밍 환경과 전자 도서관을 이용할 수 있도록 지원합니다.',
        'tier3Amount': '\$150',
        'tier3Title': '노트북 1대 후원',
        'tier3Desc': '지방에 거주하는 우수한 학생에게 실제 소프트웨어를 코딩할 수 있는 노트북을 전달합니다.',
        'tier4Amount': '\$350',
        'tier4Title': '1년 소프트웨어 엔지니어링 전액 장학금',
        'tier4Desc': '1년간의 전담 멘토링, 하드웨어 지원, 실무 프로젝트 및 해외 원격 취업 연계까지 제공합니다.',
        'sponsorTier': '공식 사이트에서 후원하기',
        'statsStudents': '10,000+',
        'statsStudentsLabel': '재학 중인 여학생',
        'statsCourses': '120+',
        'statsCoursesLabel': '무료 전문 강의',
        'statsFree': '100%',
        'statsFreeLabel': '비영리 전액 무료',
        'statsProvinces': '34',
        'statsProvincesLabel': '교육 지원 주',
        'officialNoticeTitle': '공식 웹사이트를 통해서만 기부를 받는 이유',
        'officialNoticeDesc':
            '국제적인 금융 투명성, 최고 수준의 은행 보안 암호화 및 공식 영수증 발급을 위해 모든 후원은 safiacademy.org/en/donate 공식 포털에서만 진행됩니다. 본 앱은 결제 정보를 수집하지 않습니다.',
        'openWebsiteButton': '공식 기부 포털로 이동',
        'copyLinkButton': '공식 기부 링크 복사',
        'shareCampaignButton': '이 캠페인을 친구들에게 공유',
        'linkCopied': '공식 기부 링크가 클립보드에 복사되었습니다!',
        'studentVoicesTitle': '용기와 희망의 목소리',
        'studentVoicesSub': '어떤 탄압 속에서도 배움을 멈추지 않는 아프간 소녀들의 실제 이야기',
        'quote1':
            '«학교 문이 닫혔을 때 내 세상도 끝난 줄 알았습니다. 사피 아카데미는 세상으로 통하는 창문을 열어주었습니다. 지금 저는 파이썬 코드를 작성합니다.»',
        'quote1Author': '— 파티마 (19세), 카불',
        'quote2':
            '«그들은 교실과 교복을 빼앗았지만, 우리의 생각과 지성은 결코 빼앗을 수 없습니다. 사피 아카데미는 우리의 자유로운 안식처입니다.»',
        'quote2Author': '— 자흐라 (21세), 헤라트',
        'quote3':
            '«후원자분으로부터 인터넷 지원을 받았을 때 손에 묶인 사슬이 풀리는 것 같았습니다. 저희를 잊지 않아 주셔서 감사합니다.»',
        'quote3Author': '— 샤브남 (18세), 마자르이샤리프',
        'faqTitle': '자주 묻는 질문',
        'faq1Q': '기부금이 학생들에게 제대로 전달되는지 어떻게 확인하나요?',
        'faq1A': '아카데미는 정기적인 투명성 보고서를 발행합니다. 후원금 전액은 인터넷 요금, 노트북 구매, 서버 운영에 쓰입니다.',
        'faq2Q': '웹사이트에서 지원하는 결제 수단은 무엇인가요?',
        'faq2A': '신용카드(Stripe), PayPal, Apple Pay, Google Pay, 해외 계좌 송금 및 암호화폐 결제를 지원합니다.',
        'faq3Q': '해외에서도 기부할 수 있나요?',
        'faq3A': '네! 전 세계 45개국 이상의 후원자분들이 safiacademy.org를 통해 안전하게 후원에 동참하고 계십니다.',
        'floatingDonate': '공식 웹사이트에서 기부하기',
        'floatingSub': 'safiacademy.org/en/donate • 안전한 후원',
        'shareText':
            '교육을 빼앗긴 아프간 소녀들을 도와주세요! 사피 아카데미는 수천 명의 소녀들에게 무료 코딩 교육을 제공합니다. 안전한 공식 후원: https://www.safiacademy.org/en/donate',
      },
      'nl': {
        'pageTitle': 'Safi Academie Onderwijsfonds',
        'officialInitiative': 'Officieel non-profit initiatief',
        'heroBadge': 'Red onderwijs • Versterk Afghaanse meisjes',
        'heroTitle': 'Onderwijs is een mensenrecht, geen privilege',
        'heroDesc':
            'Meer dan 1.000 dagen schoolverbod hebben hun moed niet gebroken. Safi Academy biedt duizenden dappere Afghaanse meisjes 100% gratis digitaal onderwijs in AI, coderen en technologie.',
        'donateViaWebsite': 'Doneer via officiële website',
        'donateViaWebsiteSub': 'safiacademy.org/en/donate • 100% veilig en gecertificeerd',
        'theUrgentReality': 'De schrijnende realiteit in Afghanistan',
        'theUrgentRealitySub': 'Waarom uw steun vandaag levens verandert',
        'challenge1Title': 'Meer dan 2,5 miljoen meisjes uitgesloten van school',
        'challenge1Desc': 'Afghanistan is het enige land ter wereld waar middelbaar en universitair onderwijs voor vrouwen verboden is.',
        'challenge2Title': 'Grote stroomuitval en dure internetkosten',
        'challenge2Desc': 'Studentes studeren in het donker en hebben moeite om mobiele bundels te betalen voor online lessen.',
        'challenge3Title': 'Psychisch isolement en gebroken dromen',
        'challenge3Desc': 'Opgesloten zitten binnen vier muren bedreigt hun welzijn; onderwijs is hun enige houvast.',
        'challenge4Title': 'Ernstig tekort aan laptops en computers',
        'challenge4Desc': 'Meerdere zussen delen één oude telefoon; er ontbreken laptops om daadwerkelijk te leren programmeren.',
        'howWeHelp': 'Hoe Safi Academy de duisternis doorbreekt',
        'howWeHelpSub': 'Een digitale onderwijsrevolutie voor vrijheid en zelfstandigheid',
        'feature1Title': 'Altijd 100% gratis',
        'feature1Desc': 'Geen enkel lesgeld. Toegankelijk via mobiel internet in alle 34 provincies.',
        'feature2Title': 'Toekomstgerichte IT-vaardigheden',
        'feature2Desc': 'Python, webontwikkeling, kunstmatige intelligentie, data science, grafisch ontwerp en Engels.',
        'feature3Title': 'Wereldwijde vrijwillige docenten',
        'feature3Desc': 'Afghaanse academici uit de diaspora en internationale professoren die belangeloos lesgeven.',
        'feature4Title': 'Erkende internationale certificaten',
        'feature4Desc': 'Waardevolle diploma’s waarmee afgestudeerden op afstand freelance werk en internationale beurzen kunnen krijgen.',
        'impactSectionTitle': 'Transparante impact van elke donatie',
        'impactSectionSub': '100% transparantie: elke donatie gaat rechtstreeks naar de behoeften van studentes.',
        'tier1Amount': '\$15',
        'tier1Title': '1 maand 4G mobiel internet',
        'tier1Desc': 'Biedt een studente een databundel om online lessen te volgen en lesmateriaal te downloaden.',
        'tier2Amount': '\$45',
        'tier2Title': 'Cloud-tools & lesmateriaal voor een semester',
        'tier2Desc': 'Dekt cloud-programmeeromgevingen en bibliotheken voor 3 studentes gedurende een heel semester.',
        'tier3Amount': '\$150',
        'tier3Title': 'Sponsoring van een laptop',
        'tier3Desc': 'Voorziet een getalenteerde studente in een afgelegen gebied van een laptop om te leren coderen.',
        'tier4Amount': '\$350',
        'tier4Title': 'Volledige 1-jarige IT-studiebeurs',
        'tier4Desc': 'Een heel jaar mentorschap, hardware, praktijkprojecten en begeleiding naar een online baan.',
        'sponsorTier': 'Sponsor op officiële website',
        'statsStudents': '10.000+',
        'statsStudentsLabel': 'Actieve studentes',
        'statsCourses': '120+',
        'statsCoursesLabel': 'Gratis cursussen',
        'statsFree': '100%',
        'statsFreeLabel': 'Non-profit & Gratis',
        'statsProvinces': '34',
        'statsProvincesLabel': 'Bereikte provincies',
        'officialNoticeTitle': 'Waarom donaties uitsluitend via de website verlopen',
        'officialNoticeDesc':
            'Om volledige internationale transparantie, bankveiligheid en officiële betalingsbewijzen te waarborgen, worden donaties verwerkt via safiacademy.org/en/donate. De mobiele app slaat geen betaalgegevens op.',
        'openWebsiteButton': 'Ga naar het officiële donatieportaal',
        'copyLinkButton': 'Kopieer officiële donatielink',
        'shareCampaignButton': 'Deel campagne met vrienden',
        'linkCopied': 'Officiële donatielink gekopieerd naar klembord!',
        'studentVoicesTitle': 'Stemmen van moed en hoop',
        'studentVoicesSub': 'Verhalen van Afghaanse meisjes die blijven leren ondanks alles',
        'quote1':
            '«Toen de scholen sloten, leek alles voorbij. Safi Academy opende een venster naar de wereld. Nu programmeer ik in Python.»',
        'quote1Author': '— Fatima, 19 jaar, Kabul',
        'quote2':
            '«Ze hebben onze klaslokalen afgepakt, maar onze gedachten kunnen ze niet afnemen. Safi Academy is onze veilige haven.»',
        'quote2Author': '— Zahra, 21 jaar, Herat',
        'quote3':
            '«Het ontvangen van een internetbundel voelde als het verbreken van ketenen. Dank aan iedereen die ons niet vergeet.»',
        'quote3Author': '— Shabnam, 18 jaar, Mazar-i-Sharif',
        'faqTitle': 'Veelgestelde vragen',
        'faq1Q': 'Hoe weet ik zeker dat mijn gift goed terechtkomt?',
        'faq1A': 'De academie publiceert transparante rapportages. Alle middelen gaan naar internet, laptops en servers.',
        'faq2Q': 'Welke betaalmethoden zijn beschikbaar op de website?',
        'faq2A': 'Creditcard (Stripe), PayPal, Apple Pay, Google Pay, bankoverschrijving (SEPA) en crypto.',
        'faq3Q': 'Kan ik vanuit het buitenland doneren?',
        'faq3A': 'Ja! Donateurs uit meer dan 45 landen doneren veilig via safiacademy.org.',
        'floatingDonate': 'Doneer op officiële website',
        'floatingSub': 'safiacademy.org/en/donate • Veilig',
        'shareText':
            'Help Afghaanse meisjes die niet naar school mogen! Safi Academy leidt duizenden meisjes gratis op in IT en coderen. Doneer veilig: https://www.safiacademy.org/en/donate',
      },
      'uz': {
        'pageTitle': 'Safi Akademiyasi Ta’lim Jamg‘armasi',
        'officialInitiative': 'Rasmiy notijorat tashabbus',
        'heroBadge': 'Ta’limni qutqaring • Afg‘on qizlarini qo‘llang',
        'heroTitle': 'Ta’lim insoniy huquqdir, imtiyoz emas',
        'heroDesc':
            '1000 kundan ortiq maktab taqiqi ularning irodasini sindira olmadi. Safi Akademiyasi minglab jasur afg‘on qizlariga IT, sun’iy intellekt va dasturlash bo‘yicha 100% bepul ta’lim bermoqda.',
        'donateViaWebsite': 'Rasmiy veb-sayt orqali xayriya qilish',
        'donateViaWebsiteSub': 'safiacademy.org/en/donate • 100% xavfsiz va shaffof',
        'theUrgentReality': 'Afg‘onistondagi achinarli haqiqat',
        'theUrgentRealitySub': 'Nima uchun bugun sizning yordamingiz hayotlarni o‘zgartiradi',
        'challenge1Title': '2,5 milliondan ortiq qiz maktabdan mahrum',
        'challenge1Desc': 'Afg‘oniston ayollarning o‘rta va oliy ta’lim olishi taqiqlangan dunyodagi yagona davlatdir.',
        'challenge2Title': 'Elektr uzilishlari va qimmat internet',
        'challenge2Desc': 'Talaba qizlar darslarga qatnashish uchun internet paketlarini sotib olishga qiynalmoqda.',
        'challenge3Title': 'Ruhiy yakkalanish va so‘ngan umidlar',
        'challenge3Desc': 'To‘rt devor ichida qolish ruhiy tushkunlikka olib keladi; ta’lim ularning yagona najotidir.',
        'challenge4Title': 'Kompyuter va noutbuklarning yetishmasligi',
        'challenge4Desc': 'Bir nechta opa-singil bitta eski telefondan foydalanadi; dasturlash uchun noutbuklar yetishmaydi.',
        'howWeHelp': 'Safi Akademiyasi zulmatni qanday yoradi',
        'howWeHelpSub': 'Bilim orqali ozodlik sari xalqona raqamli inqilob',
        'feature1Title': 'Doimo 100% bepul',
        'feature1Desc': 'Hech qanday to‘lov olinmaydi. Barcha 34 viloyatda oddiy mobil internet orqali o‘qish mumkin.',
        'feature2Title': 'Zamonaviy IT kasblari',
        'feature2Desc': 'Python, veb-dasturlash, sun’iy intellekt, ma’lumotlar ilmi va ingliz tili.',
        'feature3Title': 'Xalqaro ko‘ngilli professorlar',
        'feature3Desc': 'Chet eldagi afg‘on olimlari va xalqaro mutaxassislar o‘z vaqtlarini beminnat bag‘ishlamoqda.',
        'feature4Title': 'Xalqaro tasdiqlangan sertifikatlar',
        'feature4Desc': 'Bitiruvchilarga xorijiy kompaniyalarda masofadan ishlash va xalqaro stipendiyalar yutish imkonini beradi.',
        'impactSectionTitle': 'Har bir xayriyaning aniq va shaffof samarasi',
        'impactSectionSub': '100% shaffoflik: har bir dollar bevosita talabalarning ta’lim ehtiyojlariga sarflanadi.',
        'tier1Amount': '\$15',
        'tier1Title': '1 oylik 4G tezyurar internet',
        'tier1Desc': 'Talaba qizga jonli darslarga qatnashish va darsliklarni yuklab olish uchun oylik internet taqdim etadi.',
        'tier2Amount': '\$45',
        'tier2Title': 'Bir semestrlik bulutli vositalar',
        'tier2Desc': '3 nafar talaba uchun to‘liq bir semestr davomida bulutli dasturlash laboratoriyasini qoplaydi.',
        'tier3Amount': '\$150',
        'tier3Title': 'Noutbuk sovg‘a qilish',
        'tier3Desc': 'Chekka hududdagi iqtidorli talabaga dasturlashni amalda o‘rganishi uchun noutbuk taqdim etish.',
        'tier4Amount': '\$350',
        'tier4Title': '1 yillik to‘liq muhandislik granti',
        'tier4Desc': 'Bir yillik ustozlik, texnik ta’minot, amaliy loyihalar va masofaviy ish topishda yordam berish.',
        'sponsorTier': 'Rasmiy saytda homiylik qilish',
        'statsStudents': '10,000+',
        'statsStudentsLabel': 'Faol talaba qizlar',
        'statsCourses': '120+',
        'statsCoursesLabel': 'Bepul kurslar',
        'statsFree': '100%',
        'statsFreeLabel': 'Notijorat va bepul',
        'statsProvinces': '34',
        'statsProvincesLabel': 'Qamrab olingan viloyat',
        'officialNoticeTitle': 'Nega xayriyalar faqat veb-sayt orqali amalga oshiriladi?',
        'officialNoticeDesc':
            'Xalqaro moliyaviy shaffoflik, bank darajasidagi xavfsizlik va rasmiy hisobotlarni ta’minlash uchun barcha to‘lovlar safiacademy.org/en/donate portali orqali o‘tkaziladi. Ilova bank kartasi ma’lumotlarini saqlamaydi.',
        'openWebsiteButton': 'Rasmiy xayriya portaliga o‘tish',
        'copyLinkButton': 'Rasmiy havolani nusxalash',
        'shareCampaignButton': 'Kompaniyani ulashish',
        'linkCopied': 'Rasmiy havola xotiraga nusxalandi!',
        'studentVoicesTitle': 'Jasorat va umid ovozlari',
        'studentVoicesSub': 'Barcha to‘siqlarga qaramay o‘qiyotgan qizlarning yurak so‘zlari',
        'quote1':
            '«Maktablarimiz yopilganda hayotim to‘xtab qolgandek bo‘ldi. Safi Akademiyasi dunyoga darcha ochdi. Bugun men Python tilida kod yozaman.»',
        'quote1Author': '— Fotima, 19 yosh, Kobul',
        'quote2':
            '«Ular bizdan sinfxonalarimizni tortib olishdi, lekin aqlimizni tortib ololmaydilar. Safi Akademiyasi bizning erkinlik maskanimizdir.»',
        'quote2Author': '— Zahro, 21 yosh, Hirot',
        'quote3':
            '«Internet paketi yordamini olganimda qo‘limdagi zanjirlar yechilgandek bo‘ldi. Bizni unutmagan barcha insonlarga rahmat.»',
        'quote3Author': '— Shabnam, 18 yosh, Mozori Sharif',
        'faqTitle': 'Ko‘p beriladigan savollar',
        'faq1Q': 'Yordamim talabalarga yetib borishiga qanday ishonch hosil qilish mumkin?',
        'faq1A': 'Akademiya muntazam hisobotlarni e’lon qiladi. Mablag‘lar internet, noutbuklar va serverlarga sarflanadi.',
        'faq2Q': 'Saytda qanday to‘lov usullari mavjud?',
        'faq2A': 'Bank kartalari (Stripe), PayPal, Apple Pay, Google Pay, bank o‘tkazmasi va kriptovalyuta.',
        'faq3Q': 'Chet eldan turib xayriya qilsam bo‘ladimi?',
        'faq3A': 'Ha! 45 dan ortiq mamlakatdan saxovatpesha insonlar safiacademy.org orqali xavfsiz xayriya qilmoqdalar.',
        'floatingDonate': 'Rasmiy saytda xayriya qilish',
        'floatingSub': 'safiacademy.org/en/donate • Xavfsiz',
        'shareText':
            'O‘qishdan mahrum qilingan afg‘on qizlarini qo‘llab-quvvatlang! Safi Akademiyasi minglab qizlarga bepul IT ta’limini bermoqda. Rasmiy xayriya: https://www.safiacademy.org/en/donate',
      },
      'id': {
        'pageTitle': 'Dana Pendidikan Akademi Safi',
        'officialInitiative': 'Inisiatif Nirlaba Resmi',
        'heroBadge': 'Selamatkan Pendidikan • Berdayakan Perempuan Afghan',
        'heroTitle': 'Pendidikan adalah Hak Asasi Manusia, Bukan Hak Istimewa',
        'heroDesc':
            'Lebih dari 1.000 hari larangan bersekolah tidak mematahkan tekad mereka. Safi Academy menyediakan pendidikan daring 100% gratis dalam bidang AI, coding, dan teknologi untuk ribuan perempuan Afghan.',
        'donateViaWebsite': 'Berdonasi via Situs Resmi',
        'donateViaWebsiteSub': 'safiacademy.org/en/donate • 100% Aman & Terverifikasi',
        'theUrgentReality': 'Kenyataan Memilukan di Afghanistan',
        'theUrgentRealitySub': 'Mengapa kepedulian Anda hari ini mengubah jalan hidup mereka',
        'challenge1Title': 'Lebih dari 2,5 Juta Anak Perempuan Dilarang Sekolah',
        'challenge1Desc': 'Afghanistan adalah satu-satunya negara di dunia di mana perempuan secara resmi dilarang mengenyam pendidikan menengah dan universitas.',
        'challenge2Title': 'Krisis Listrik Padam dan Kuota Internet Mahal',
        'challenge2Desc': 'Para siswi harus belajar dalam gelap dan kesulitan membeli paket data internet untuk mengikuti kelas langsung.',
        'challenge3Title': 'Isolasi Psikologis dan Pupusnya Harapan',
        'challenge3Desc': 'Terkurung di dalam rumah mengancam kesehatan mental; pendidikan adalah benteng pertahanan mereka melawan keputusasaan.',
        'challenge4Title': 'Kekurangan Perangkat Komputer dan Laptop',
        'challenge4Desc': 'Beberapa bersaudara harus berbagi satu ponsel lama; mereka tidak memiliki laptop untuk praktik menulis kode program.',
        'howWeHelp': 'Bagaimana Safi Academy Menerangi Kegelapan',
        'howWeHelpSub': 'Revolusi pendidikan digital berbasis komunitas demi kemerdekaan melalui ilmu',
        'feature1Title': '100% Gratis Selamanya',
        'feature1Desc': 'Tanpa biaya apa pun. Kurikulum dapat diakses dengan koneksi ponsel sederhana di seluruh 34 provinsi.',
        'feature2Title': 'Keahlian Teknologi Masa Depan',
        'feature2Desc': 'Pemrograman Python, Web Development, AI, Data Science, Desain Grafis, dan Bahasa Inggris.',
        'feature3Title': 'Dosen Relawan Internasional',
        'feature3Desc': 'Cendekiawan diaspora dan para insinyur internasional yang mendedikasikan waktu mereka secara sukarela.',
        'feature4Title': 'Sertifikasi Karier yang Terverifikasi',
        'feature4Desc': 'Kredensial resmi yang memungkinkan para lulusan mendapatkan pekerjaan lepas internasional dan beasiswa luar negeri.',
        'impactSectionTitle': 'Dampak Langsung dan Transparan dari Setiap Donasi',
        'impactSectionSub': 'Transparansi 100%: setiap rupiah disalurkan langsung untuk kebutuhan belajar siswi.',
        'tier1Amount': '\$15',
        'tier1Title': '1 Bulan Internet 4G Kecepatan Tinggi',
        'tier1Desc': 'Menyediakan kuota data bulanan bagi seorang siswi untuk mengikuti seluruh kuliah langsung dan mengunduh materi.',
        'tier2Amount': '\$45',
        'tier2Title': 'Akses Cloud & Fasilitas Belajar 1 Semester',
        'tier2Desc': 'Membiayai lingkungan cloud coding dan perpustakaan digital untuk 3 siswi selama satu semester penuh.',
        'tier3Amount': '\$150',
        'tier3Title': 'Sponsor Pengadaan Laptop',
        'tier3Desc': 'Menyediakan sebuah laptop layak pakai bagi siswi berprestasi di pelosok daerah agar dapat memprogram secara nyata.',
        'tier4Amount': '\$350',
        'tier4Title': 'Beasiswa Penuh 1 Tahun Software Engineering',
        'tier4Desc': 'Mentoring intensif selama setahun, dukungan perangkat, proyek riil, dan bimbingan karier jarak jauh.',
        'sponsorTier': 'Sponsori di Situs Resmi',
        'statsStudents': '10.000+',
        'statsStudentsLabel': 'Siswi Aktif',
        'statsCourses': '120+',
        'statsCoursesLabel': 'Kursus Gratis',
        'statsFree': '100%',
        'statsFreeLabel': 'Nirlaba & Gratis',
        'statsProvinces': '34',
        'statsProvincesLabel': 'Provinsi Terjangkau',
        'officialNoticeTitle': 'Mengapa Donasi Hanya Diproses Melalui Situs Resmi?',
        'officialNoticeDesc':
            'Demi menjaga transparansi keuangan internasional, enkripsi standar perbankan, dan bukti donasi resmi, semua transaksi diproses melalui portal resmi di safiacademy.org/en/donate. Aplikasi seluler tidak menyimpan data perbankan Anda.',
        'openWebsiteButton': 'Buka Portal Donasi Resmi',
        'copyLinkButton': 'Salin Tautan Donasi Resmi',
        'shareCampaignButton': 'Bagikan Kampanye Ini',
        'linkCopied': 'Tautan donasi resmi berhasil disalin!',
        'studentVoicesTitle': 'Suara Keberanian dan Harapan',
        'studentVoicesSub': 'Kisah nyata para siswi yang pantang menyerah menuntut ilmu',
        'quote1':
            '«Ketika sekolah kami ditutup, seluruh masa depan saya terasa hancur. Safi Academy membukakan jendela ke seluruh dunia. Sekarang saya menulis kode Python.»',
        'quote1Author': '— Fatima, 19 tahun, Kabul',
        'quote2':
            '«Mereka mengambil kelas dan seragam kami, namun mereka tidak akan pernah bisa merebut akal budi kami. Safi Academy adalah suaka kebebasan kami.»',
        'quote2Author': '— Zahra, 21 tahun, Herat',
        'quote3':
            '«Mendapatkan bantuan paket internet dari donatur serasa melepaskan rantai di tangan saya. Terima kasih bagi yang tidak melupakan kami.»',
        'quote3Author': '— Shabnam, 18 tahun, Mazar-i-Sharif',
        'faqTitle': 'Pertanyaan yang Sering Diajukan',
        'faq1Q': 'Bagaimana saya yakin donasi saya sampai ke siswi?',
        'faq1A': 'Akademi menerbitkan laporan transparansi berkala. Seluruh donasi digunakan untuk paket internet, laptop, dan server.',
        'faq2Q': 'Metode pembayaran apa saja yang didukung di situs web?',
        'faq2A': 'Kartu Kredit (Visa, MasterCard via Stripe), PayPal, Apple Pay, Google Pay, transfer bank, dan kripto.',
        'faq3Q': 'Dapatkah saya berdonasi dari luar Afghanistan?',
        'faq3A': 'Tentu saja! Donatur dari lebih dari 45 negara berdonasi secara aman melalui safiacademy.org.',
        'floatingDonate': 'Berdonasi di Situs Resmi',
        'floatingSub': 'safiacademy.org/en/donate • Aman & Resmi',
        'shareText':
            'Dukung pendidikan perempuan Afghanistan yang dilarang bersekolah! Safi Academy memberikan pelatihan coding dan AI gratis bagi ribuan anak perempuan. Donasi aman di: https://www.safiacademy.org/en/donate',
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

/// Official Donation and Advocacy Screen for Safi Academy
class DonationCampaignsScreen extends StatefulWidget {
  const DonationCampaignsScreen({super.key});

  @override
  State<DonationCampaignsScreen> createState() => _DonationCampaignsScreenState();
}

class _DonationCampaignsScreenState extends State<DonationCampaignsScreen> {
  static const Color brandPrimary = Color(0xFF6C5CE7);
  static const Color surfaceWhite = Color(0xFFFFFFFF);
  static const Color backgroundLight = Color(0xFFF8F9FE);
  static const Color textDark = Color(0xFF0F172A);
  static const Color textGrey = Color(0xFF64748B);
  static const Color cardBorder = Color(0xFFE2E8F0);
  static const Color goldAccent = Color(0xFFD97706);
  static const Color emeraldGreen = Color(0xFF10B981);
  static const Color roseAccent = Color(0xFFE11D48);

  static const String officialDonateUrl = 'https://www.safiacademy.org/en/donate';

  String get _currentLangCode => LanguageService.instance.currentLanguageCode;
  String _s(String key, {Map<String, String>? params}) =>
      _DonationStrings.get(key, _currentLangCode, params: params);

  Future<void> _openOfficialDonateUrl() async {
    HapticFeedback.mediumImpact();
    final Uri uri = Uri.parse(officialDonateUrl);
    try {
      final launched = await launchUrl(uri, mode: LaunchMode.externalApplication);
      if (!launched) {
        await launchUrl(uri, mode: LaunchMode.platformDefault);
      }
    } catch (e) {
      debugPrint('Could not launch donate URL: $e');
      if (mounted) {
        _copyDonateUrl();
      }
    }
  }

  void _copyDonateUrl() {
    Clipboard.setData(const ClipboardData(text: officialDonateUrl));
    HapticFeedback.lightImpact();
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.check_circle_rounded, color: Colors.white, size: 20),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                _s('linkCopied'),
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
              ),
            ),
          ],
        ),
        backgroundColor: textDark,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        duration: const Duration(seconds: 3),
      ),
    );
  }

  void _shareCampaign() {
    Clipboard.setData(ClipboardData(text: _s('shareText')));
    HapticFeedback.lightImpact();
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.share_rounded, color: Colors.white, size: 20),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                _s('linkCopied'),
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
              ),
            ),
          ],
        ),
        backgroundColor: textDark,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        duration: const Duration(seconds: 3),
      ),
    );
  }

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
              centerTitle: true,
              title: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: brandPrimary.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(Icons.favorite_rounded, color: roseAccent, size: 16),
                  ),
                  const SizedBox(width: 8),
                  Flexible(
                    child: Text(
                      _s('pageTitle'),
                      style: const TextStyle(
                        color: textDark,
                        fontSize: 15,
                        fontWeight: FontWeight.w900,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
              actions: [
                IconButton(
                  tooltip: _s('copyLinkButton'),
                  icon: const Icon(Icons.link_rounded, color: textDark, size: 20),
                  onPressed: _copyDonateUrl,
                ),
                IconButton(
                  tooltip: _s('shareCampaignButton'),
                  icon: const Icon(Icons.share_rounded, color: brandPrimary, size: 20),
                  onPressed: _shareCampaign,
                ),
                const SizedBox(width: 6),
              ],
            ),
            body: LayoutBuilder(
              builder: (context, constraints) {
                final isTablet = constraints.maxWidth >= 700;
                final horizontalPadding = isTablet ? 32.0 : 16.0;

                return Stack(
                  children: [
                    SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      padding: EdgeInsets.fromLTRB(
                        horizontalPadding,
                        20,
                        horizontalPadding,
                        isTablet ? 120 : 110,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          // 1. HERO BANNER
                          _buildHeroSection(isTablet: isTablet),
                          const SizedBox(height: 24),

                          // 2. STATISTICS COUNTERS
                          _buildImpactStatsGrid(isTablet: isTablet),
                          const SizedBox(height: 28),

                          // 3. THE HEARTBREAKING REALITY IN AFGHANISTAN
                          _buildSectionTitle(
                            icon: Icons.error_outline_rounded,
                            iconColor: roseAccent,
                            title: _s('theUrgentReality'),
                            subtitle: _s('theUrgentRealitySub'),
                          ),
                          const SizedBox(height: 14),
                          _buildChallengesList(isTablet: isTablet),
                          const SizedBox(height: 32),

                          // 4. HOW SAFI ACADEMY LIGHTS THE WAY
                          _buildSectionTitle(
                            icon: Icons.lightbulb_outline_rounded,
                            iconColor: goldAccent,
                            title: _s('howWeHelp'),
                            subtitle: _s('howWeHelpSub'),
                          ),
                          const SizedBox(height: 14),
                          _buildSolutionsGrid(isTablet: isTablet),
                          const SizedBox(height: 32),

                          // 5. DIRECT IMPACT OF YOUR CONTRIBUTION (TIERS)
                          _buildSectionTitle(
                            icon: Icons.volunteer_activism_rounded,
                            iconColor: emeraldGreen,
                            title: _s('impactSectionTitle'),
                            subtitle: _s('impactSectionSub'),
                          ),
                          const SizedBox(height: 14),
                          _buildImpactTiersList(isTablet: isTablet),
                          const SizedBox(height: 32),

                          // 6. OFFICIAL WEBSITE DONATION NOTICE CARD
                          _buildOfficialPortalCard(isTablet: isTablet),
                          const SizedBox(height: 32),

                          // 7. REAL STUDENT VOICES
                          _buildSectionTitle(
                            icon: Icons.record_voice_over_rounded,
                            iconColor: brandPrimary,
                            title: _s('studentVoicesTitle'),
                            subtitle: _s('studentVoicesSub'),
                          ),
                          const SizedBox(height: 14),
                          _buildStudentQuotes(isTablet: isTablet),
                          const SizedBox(height: 32),

                          // 8. FAQ SECTION
                          _buildSectionTitle(
                            icon: Icons.help_outline_rounded,
                            iconColor: textGrey,
                            title: _s('faqTitle'),
                            subtitle: null,
                          ),
                          const SizedBox(height: 14),
                          _buildFaqList(isTablet: isTablet),
                          const SizedBox(height: 36),
                        ],
                      ),
                    ),

                    // STICKY BOTTOM FLOATING CTA BAR
                    Positioned(
                      left: horizontalPadding,
                      right: horizontalPadding,
                      bottom: 16,
                      child: Center(
                        child: ConstrainedBox(
                          constraints: BoxConstraints(maxWidth: isTablet ? 560 : double.infinity),
                          child: _buildStickyFloatingBar(isTablet: isTablet),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        );
      },
    );
  }

  // ===========================================================================
  // 1. HERO SECTION
  // ===========================================================================
  Widget _buildHeroSection({required bool isTablet}) {
    if (isTablet) {
      return Container(
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF1E1B4B), Color(0xFF312E81), Color(0xFF4338CA)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(28),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF312E81).withValues(alpha: 0.35),
              blurRadius: 24,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        padding: const EdgeInsets.all(28),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              flex: 3,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Badge
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.white.withValues(alpha: 0.25)),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.auto_awesome_rounded, color: Color(0xFFFBBF24), size: 14),
                        const SizedBox(width: 6),
                        Text(
                          _s('heroBadge'),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10.5,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    _s('heroTitle'),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.w900,
                      height: 1.35,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    _s('heroDesc'),
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.88),
                      fontSize: 13,
                      height: 1.6,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 28),
            Expanded(
              flex: 2,
              child: Container(
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(color: Colors.white.withValues(alpha: 0.22)),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.18),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.favorite_rounded, color: Color(0xFFF43F5E), size: 30),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      _s('officialInitiative'),
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12.5,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      _s('donateViaWebsiteSub'),
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.72),
                        fontSize: 10.5,
                      ),
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: const Color(0xFF312E81),
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(vertical: 13),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                        ),
                        onPressed: _openOfficialDonateUrl,
                        icon: const Icon(Icons.open_in_new_rounded, size: 17, color: Color(0xFF4338CA)),
                        label: Text(
                          _s('donateViaWebsite'),
                          style: const TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w900,
                            color: Color(0xFF1E1B4B),
                          ),
                        ),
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

    return Container(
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
      padding: const EdgeInsets.all(22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Badge
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.white.withValues(alpha: 0.25)),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.auto_awesome_rounded, color: Color(0xFFFBBF24), size: 14),
                    const SizedBox(width: 6),
                    Text(
                      _s('heroBadge'),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),

          // Title
          Text(
            _s('heroTitle'),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 19,
              fontWeight: FontWeight.w900,
              height: 1.35,
            ),
          ),
          const SizedBox(height: 10),

          // Description
          Text(
            _s('heroDesc'),
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.88),
              fontSize: 12.5,
              height: 1.6,
              fontWeight: FontWeight.w400,
            ),
          ),
          const SizedBox(height: 20),

          // Primary CTA Button to Official Website
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: const Color(0xFF312E81),
                elevation: 0,
                padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              ),
              onPressed: _openOfficialDonateUrl,
              icon: const Icon(Icons.open_in_new_rounded, size: 18, color: Color(0xFF4338CA)),
              label: Text(
                _s('donateViaWebsite'),
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w900,
                  color: Color(0xFF1E1B4B),
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Center(
            child: Text(
              _s('donateViaWebsiteSub'),
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.7),
                fontSize: 10.5,
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }

  // ===========================================================================
  // 2. STATISTICS COUNTERS
  // ===========================================================================
  Widget _buildImpactStatsGrid({required bool isTablet}) {
    final stats = [
      {'val': _s('statsStudents'), 'lbl': _s('statsStudentsLabel'), 'icon': Icons.groups_rounded, 'col': brandPrimary},
      {'val': _s('statsCourses'), 'lbl': _s('statsCoursesLabel'), 'icon': Icons.menu_book_rounded, 'col': emeraldGreen},
      {'val': _s('statsFree'), 'lbl': _s('statsFreeLabel'), 'icon': Icons.volunteer_activism_rounded, 'col': roseAccent},
      {'val': _s('statsProvinces'), 'lbl': _s('statsProvincesLabel'), 'icon': Icons.map_rounded, 'col': goldAccent},
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: stats.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: isTablet ? 4 : 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: isTablet ? 2.3 : 1.9,
      ),
      itemBuilder: (context, index) {
        final item = stats[index];
        final col = item['col'] as Color;

        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            color: surfaceWhite,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: cardBorder, width: 1.2),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.02),
                blurRadius: 8,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(9),
                decoration: BoxDecoration(
                  color: col.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(item['icon'] as IconData, color: col, size: 20),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item['val'] as String,
                      style: TextStyle(
                        color: col,
                        fontWeight: FontWeight.w900,
                        fontSize: isTablet ? 17 : 16,
                        height: 1.1,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      item['lbl'] as String,
                      style: const TextStyle(
                        color: textGrey,
                        fontSize: 9.5,
                        fontWeight: FontWeight.w600,
                        height: 1.2,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // ===========================================================================
  // 3. THE HEARTBREAKING REALITY
  // ===========================================================================
  Widget _buildChallengesList({required bool isTablet}) {
    final challenges = [
      {'title': _s('challenge1Title'), 'desc': _s('challenge1Desc'), 'icon': Icons.school_outlined, 'color': roseAccent},
      {'title': _s('challenge2Title'), 'desc': _s('challenge2Desc'), 'icon': Icons.bolt_rounded, 'color': const Color(0xFFD97706)},
      {'title': _s('challenge3Title'), 'desc': _s('challenge3Desc'), 'icon': Icons.favorite_border_rounded, 'color': const Color(0xFF7C3AED)},
      {'title': _s('challenge4Title'), 'desc': _s('challenge4Desc'), 'icon': Icons.laptop_chromebook_rounded, 'color': const Color(0xFF0284C7)},
    ];

    Widget buildCard(Map<String, dynamic> c) {
      final col = c['color'] as Color;
      return Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: surfaceWhite,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: cardBorder, width: 1.2),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: col.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(c['icon'] as IconData, color: col, size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    c['title'] as String,
                    style: const TextStyle(
                      color: textDark,
                      fontSize: 13,
                      fontWeight: FontWeight.w900,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    c['desc'] as String,
                    style: const TextStyle(
                      color: textGrey,
                      fontSize: 11.5,
                      height: 1.45,
                    ),
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    }

    if (isTablet) {
      return GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: challenges.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 14,
          mainAxisSpacing: 14,
          mainAxisExtent: 110,
        ),
        itemBuilder: (context, index) => buildCard(challenges[index]),
      );
    }

    return Column(
      children: challenges.map((c) => Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: buildCard(c),
      )).toList(),
    );
  }

  // ===========================================================================
  // 4. HOW SAFI ACADEMY LIGHTS THE WAY
  // ===========================================================================
  Widget _buildSolutionsGrid({required bool isTablet}) {
    final solutions = [
      {'title': _s('feature1Title'), 'desc': _s('feature1Desc'), 'icon': Icons.all_inclusive_rounded, 'color': emeraldGreen},
      {'title': _s('feature2Title'), 'desc': _s('feature2Desc'), 'icon': Icons.code_rounded, 'color': brandPrimary},
      {'title': _s('feature3Title'), 'desc': _s('feature3Desc'), 'icon': Icons.public_rounded, 'color': const Color(0xFF2563EB)},
      {'title': _s('feature4Title'), 'desc': _s('feature4Desc'), 'icon': Icons.verified_rounded, 'color': goldAccent},
    ];

    Widget buildSolutionCard(Map<String, dynamic> s) {
      final col = s['color'] as Color;
      return Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: surfaceWhite,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: col.withValues(alpha: 0.25), width: 1.2),
          boxShadow: [
            BoxShadow(
              color: col.withValues(alpha: 0.04),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: col.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(s['icon'] as IconData, color: col, size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    s['title'] as String,
                    style: const TextStyle(
                      color: textDark,
                      fontSize: 13,
                      fontWeight: FontWeight.w900,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    s['desc'] as String,
                    style: const TextStyle(
                      color: textGrey,
                      fontSize: 11.5,
                      height: 1.45,
                    ),
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    }

    if (isTablet) {
      return GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: solutions.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 14,
          mainAxisSpacing: 14,
          mainAxisExtent: 110,
        ),
        itemBuilder: (context, index) => buildSolutionCard(solutions[index]),
      );
    }

    return Column(
      children: solutions.map((s) => Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: buildSolutionCard(s),
      )).toList(),
    );
  }

  // ===========================================================================
  // 5. DIRECT IMPACT TIERS
  // ===========================================================================
  Widget _buildImpactTiersList({required bool isTablet}) {
    final tiers = [
      {'amount': _s('tier1Amount'), 'title': _s('tier1Title'), 'desc': _s('tier1Desc'), 'icon': Icons.wifi_rounded, 'color': const Color(0xFF0284C7)},
      {'amount': _s('tier2Amount'), 'title': _s('tier2Title'), 'desc': _s('tier2Desc'), 'icon': Icons.cloud_done_rounded, 'color': const Color(0xFF7C3AED)},
      {'amount': _s('tier3Amount'), 'title': _s('tier3Title'), 'desc': _s('tier3Desc'), 'icon': Icons.laptop_mac_rounded, 'color': const Color(0xFFD97706)},
      {'amount': _s('tier4Amount'), 'title': _s('tier4Title'), 'desc': _s('tier4Desc'), 'icon': Icons.workspace_premium_rounded, 'color': roseAccent},
    ];

    Widget buildTierCard(Map<String, dynamic> tier) {
      final col = tier['color'] as Color;
      return Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: surfaceWhite,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: cardBorder, width: 1.2),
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
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: col.withValues(alpha: 0.12),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Icon(tier['icon'] as IconData, color: col, size: 18),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              tier['title'] as String,
                              style: const TextStyle(
                                color: textDark,
                                fontSize: 13,
                                fontWeight: FontWeight.w900,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: col.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        tier['amount'] as String,
                        style: TextStyle(
                          color: col,
                          fontSize: 14,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  tier['desc'] as String,
                  style: const TextStyle(
                    color: textGrey,
                    fontSize: 11.5,
                    height: 1.45,
                  ),
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  foregroundColor: col,
                  side: BorderSide(color: col.withValues(alpha: 0.4), width: 1.2),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  padding: const EdgeInsets.symmetric(vertical: 10),
                ),
                onPressed: _openOfficialDonateUrl,
                icon: const Icon(Icons.open_in_new_rounded, size: 15),
                label: Text(
                  _s('sponsorTier'),
                  style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 11.5),
                ),
              ),
            ),
          ],
        ),
      );
    }

    if (isTablet) {
      return GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: tiers.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 14,
          mainAxisSpacing: 14,
          mainAxisExtent: 170,
        ),
        itemBuilder: (context, index) => buildTierCard(tiers[index]),
      );
    }

    return Column(
      children: tiers.map((tier) => Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: buildTierCard(tier),
      )).toList(),
    );
  }

  // ===========================================================================
  // 6. OFFICIAL WEBSITE PORTAL NOTICE CARD
  // ===========================================================================
  Widget _buildOfficialPortalCard({required bool isTablet}) {
    return Container(
      padding: EdgeInsets.all(isTablet ? 24 : 20),
      decoration: BoxDecoration(
        color: surfaceWhite,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: brandPrimary.withValues(alpha: 0.3), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: brandPrimary.withValues(alpha: 0.08),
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
                  color: emeraldGreen.withValues(alpha: 0.12),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.verified_user_rounded, color: emeraldGreen, size: 22),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _s('officialNoticeTitle'),
                      style: TextStyle(
                        color: textDark,
                        fontSize: isTablet ? 15 : 14,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      _s('officialInitiative'),
                      style: const TextStyle(
                        color: textGrey,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            _s('officialNoticeDesc'),
            style: const TextStyle(
              color: textGrey,
              fontSize: 11.5,
              height: 1.55,
            ),
          ),
          const SizedBox(height: 18),

          if (isTablet)
            Row(
              children: [
                Expanded(
                  flex: 2,
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: brandPrimary,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    ),
                    onPressed: _openOfficialDonateUrl,
                    icon: const Icon(Icons.open_in_new_rounded, size: 18),
                    label: Text(
                      _s('openWebsiteButton'),
                      style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w900),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: textDark,
                      side: const BorderSide(color: cardBorder, width: 1.2),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    onPressed: _copyDonateUrl,
                    icon: const Icon(Icons.copy_rounded, size: 16),
                    label: Text(
                      _s('copyLinkButton'),
                      style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                IconButton.filledTonal(
                  style: IconButton.styleFrom(
                    backgroundColor: backgroundLight,
                    padding: const EdgeInsets.all(14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                      side: const BorderSide(color: cardBorder),
                    ),
                  ),
                  tooltip: _s('shareCampaignButton'),
                  icon: const Icon(Icons.share_rounded, color: brandPrimary, size: 20),
                  onPressed: _shareCampaign,
                ),
              ],
            )
          else ...[
            // Primary Big Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: brandPrimary,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
                onPressed: _openOfficialDonateUrl,
                icon: const Icon(Icons.open_in_new_rounded, size: 18),
                label: Text(
                  _s('openWebsiteButton'),
                  style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w900),
                ),
              ),
            ),
            const SizedBox(height: 10),

            // Secondary Row of Actions: Copy Link & Share
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: textDark,
                      side: const BorderSide(color: cardBorder, width: 1.2),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      padding: const EdgeInsets.symmetric(vertical: 10),
                    ),
                    onPressed: _copyDonateUrl,
                    icon: const Icon(Icons.copy_rounded, size: 15),
                    label: Text(
                      _s('copyLinkButton'),
                      style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                IconButton.filledTonal(
                  style: IconButton.styleFrom(
                    backgroundColor: backgroundLight,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                      side: const BorderSide(color: cardBorder),
                    ),
                  ),
                  tooltip: _s('shareCampaignButton'),
                  icon: const Icon(Icons.share_rounded, color: brandPrimary, size: 18),
                  onPressed: _shareCampaign,
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  // ===========================================================================
  // 7. REAL STUDENT VOICES
  // ===========================================================================
  Widget _buildStudentQuotes({required bool isTablet}) {
    final quotes = [
      {'quote': _s('quote1'), 'author': _s('quote1Author'), 'avatar': Icons.laptop_chromebook_rounded, 'color': brandPrimary},
      {'quote': _s('quote2'), 'author': _s('quote2Author'), 'avatar': Icons.psychology_rounded, 'color': const Color(0xFF7C3AED)},
      {'quote': _s('quote3'), 'author': _s('quote3Author'), 'avatar': Icons.wifi_protected_setup_rounded, 'color': emeraldGreen},
    ];

    Widget buildQuoteCard(Map<String, dynamic> q) {
      final col = q['color'] as Color;
      return Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: surfaceWhite,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: cardBorder, width: 1.2),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: col.withValues(alpha: 0.12),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(q['avatar'] as IconData, color: col, size: 14),
                    ),
                    const SizedBox(width: 8),
                    const Icon(Icons.format_quote_rounded, color: textGrey, size: 18),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  q['quote'] as String,
                  style: const TextStyle(
                    color: textDark,
                    fontSize: 12,
                    fontStyle: FontStyle.italic,
                    height: 1.55,
                  ),
                  maxLines: 4,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
            const SizedBox(height: 8),
            Align(
              alignment: Alignment.centerRight,
              child: Text(
                q['author'] as String,
                style: TextStyle(
                  color: col,
                  fontWeight: FontWeight.w900,
                  fontSize: 11,
                ),
              ),
            ),
          ],
        ),
      );
    }

    if (isTablet) {
      return GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: quotes.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 14,
          mainAxisSpacing: 14,
          mainAxisExtent: 180,
        ),
        itemBuilder: (context, index) => buildQuoteCard(quotes[index]),
      );
    }

    return Column(
      children: quotes.map((q) => Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: buildQuoteCard(q),
      )).toList(),
    );
  }

  // ===========================================================================
  // 8. FAQ SECTION
  // ===========================================================================
  Widget _buildFaqList({required bool isTablet}) {
    final faqs = [
      {'q': _s('faq1Q'), 'a': _s('faq1A')},
      {'q': _s('faq2Q'), 'a': _s('faq2A')},
      {'q': _s('faq3Q'), 'a': _s('faq3A')},
    ];

    return Column(
      children: faqs.map((faq) {
        return Container(
          margin: const EdgeInsets.only(bottom: 8),
          decoration: BoxDecoration(
            color: surfaceWhite,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: cardBorder, width: 1.2),
          ),
          child: Theme(
            data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
            child: ExpansionTile(
              tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
              childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
              iconColor: brandPrimary,
              collapsedIconColor: textGrey,
              title: Text(
                faq['q']!,
                style: const TextStyle(
                  color: textDark,
                  fontSize: 12.5,
                  fontWeight: FontWeight.w800,
                ),
              ),
              children: [
                Text(
                  faq['a']!,
                  style: const TextStyle(
                    color: textGrey,
                    fontSize: 11.5,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  // ===========================================================================
  // SECTION TITLE HELPER
  // ===========================================================================
  Widget _buildSectionTitle({
    required IconData icon,
    required Color iconColor,
    required String title,
    String? subtitle,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: iconColor.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, color: iconColor, size: 16),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  color: textDark,
                  fontSize: 15,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
          ],
        ),
        if (subtitle != null && subtitle.isNotEmpty) ...[
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: const TextStyle(
              color: textGrey,
              fontSize: 11,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ],
    );
  }

  // ===========================================================================
  // STICKY FLOATING BOTTOM BAR
  // ===========================================================================
  Widget _buildStickyFloatingBar({required bool isTablet}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: surfaceWhite,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: cardBorder, width: 1.5),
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
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: roseAccent.withValues(alpha: 0.12),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.favorite_rounded, color: roseAccent, size: 18),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  _s('floatingDonate'),
                  style: const TextStyle(
                    color: textDark,
                    fontSize: 12,
                    fontWeight: FontWeight.w900,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  _s('floatingSub'),
                  style: const TextStyle(
                    color: textGrey,
                    fontSize: 9.5,
                    fontWeight: FontWeight.bold,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: brandPrimary,
              foregroundColor: Colors.white,
              elevation: 0,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            ),
            onPressed: _openOfficialDonateUrl,
            icon: const Icon(Icons.open_in_new_rounded, size: 15),
            label: Text(
              _s('donateViaWebsite'),
              style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w900),
            ),
          ),
        ],
      ),
    );
  }
}
