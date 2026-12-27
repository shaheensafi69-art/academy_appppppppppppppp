import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../core/services/cloudflare_storage_service.dart';
import '../../../core/services/language_service.dart';
import '../../../core/localization/l10n_extensions.dart';
import '../../../core/utils/app_media_picker.dart';
import 'student_assignments_screen.dart';

// ==========================================
// 🌍 MULTILINGUAL DICTIONARY FOR DETAIL SCREEN
// ==========================================

class _DetailStrings {
  static String get(String key) {
    final lang = LanguageService.instance.currentLanguageCode;
    final Map<String, Map<String, String>> dict = {
      'fa': {
        'pageTitle': 'جزئیات و ارسال پاسخ تکلیف',
        'course': 'دوره آموزشی',
        'points': 'نمره',
        'deadline': 'مهلت قانونی ارسال',
        'hoursLeft': 'ساعت باقی‌مانده',
        'daysLeft': 'روز باقی‌مانده',
        'overdueTitle': 'مهلت تحویل به پایان رسیده است',
        'overdueSubtitle':
            'شما همچنان می‌توانید پاسخ خود را ثبت کنید؛ اما ممکن است با کسر امتیاز همراه باشد.',
        'pendingTitle': 'تکلیف در انتظار ارسال پاسخ',
        'pendingSubtitle':
            'لطفاً پیش از اتمام مهلت زمانی، فایل تمرین خود را بارگذاری و ارسال فرمایید.',
        'submittedTitle': 'پاسخ شما با موفقیت دریافت شد',
        'submittedSubtitle':
            'تکلیف شما در صف بررسی استاد قرار دارد. پس از تصحیح، نتیجه در این صفحه نمایش داده می‌شود.',
        'gradedTitle': 'ارزیابی استاد نهایی و کارنامه صادر شد',
        'gradedSubtitle':
            'استاد مربوطه فایل شما را بررسی کرده و نمره و بازخورد علمی خود را ثبت نموده است.',
        'instructions': 'دستورالعمل و شرح تکلیف',
        'detailsGrid': 'مشخصات فنی تکلیف',
        'dueDate': 'تاریخ و ساعت سررسید',
        'totalPoints': 'بارم کل نمره',
        'allowedFormats': 'فرمت‌های مجاز فایل',
        'allowedFormatsValue': 'PDF، فایل پروژه، ZIP، عکس، Word',
        'teacherAttachment': 'فایل راهنما و پیوست تمرین (ارسالی استاد)',
        'downloadAttachment': 'دانلود فایل پیوست',
        'submissionZone': 'پرتال بارگذاری و ارسال پاسخ دانشجو',
        'tapToUpload': 'برای انتخاب فایل پاسخ اینجا ضربه بزنید',
        'supportedFileTypes': 'پشتیبانی از PDF، ZIP، کد، اسناد ورد و تصاویر',
        'maxSize': 'حداکثر حجم مجاز: ۵۰ مگابایت',
        'selectedFile': 'فایل انتخاب‌شده:',
        'changeFile': 'تغییر فایل',
        'removeFile': 'حذف',
        'notesLabel': 'توضیحات یا یادداشت برای استاد (اختیاری)',
        'notesHint':
            'نکات کلیدی، توضیحات یا لینک گیتهاب/آنلاین پروژه را اینجا بنویسید...',
        'submitBtn': 'ارسال نهایی پاسخ تکلیف 🚀',
        'submittingBtn': 'در حال بارگذاری ایمن در فضای ابری...',
        'resubmitBtn': 'ویرایش یا ارسال مجدد پاسخ',
        'cancelResubmit': 'انصراف از ویرایش',
        'resubmitNotice':
            'توجه: ارسال فایل جدید، جایگزین فایل ارسالی قبلی شما خواهد شد.',
        'viewSubmittedFile': 'مشاهده و دانلود فایل ارسالی من',
        'submissionDate': 'تاریخ تحویل',
        'scoreEarned': 'نمره کسب‌شده',
        'passedStatus': 'قبول شده با موفقیت ✅',
        'feedbackTitle': 'یادداشت و بازخورد علمی استاد:',
        'noFeedback': 'بازخورد متنی برای این تکلیف درج نشده است.',
        'submitSuccess': 'پاسخ تکلیف شما با موفقیت ارسال شد 🎉',
        'submitFailed':
            'خطا در بارگذاری فایل. لطفاً اتصال اینترنت را بررسی فرمایید.',
        'selectFileFirst': 'لطفاً ابتدا فایل پاسخ خود را انتخاب نمایید.',
      },
      'ps': {
        'pageTitle': 'د دندې جزیات او د ځواب سپارل',
        'course': 'روزنیزه دوره',
        'points': 'نمرې',
        'deadline': 'د سپارلو قانوني مهلت',
        'hoursLeft': 'ساعتونه پاتې دي',
        'daysLeft': 'ورځې پاتې دي',
        'overdueTitle': 'د سپارلو وخت پای ته ورسېد',
        'overdueSubtitle':
            'تاسو لا هم کولای شئ خپل ځواب وسپارئ مګر ښايي نمرې کمې شي.',
        'pendingTitle': 'دنده د ځواب سپارلو په تمه ده',
        'pendingSubtitle':
            'مهرباني وکړئ د وخت له پای ته رسېدو مخکې خپل فایل پورته کړئ.',
        'submittedTitle': 'ستاسو ځواب په بریالیتوب سره ترلاسه شو',
        'submittedSubtitle':
            'ستاسو دنده د ښوونکي د کتنې په تمه ده. وروسته به پایله دلته خپره شي.',
        'gradedTitle': 'د ښوونکي ارزونه بشپړه او کارنامه صادره شوه',
        'gradedSubtitle': 'ښوونکي ستاسو فایل وکت او نمرې یې ورکړې.',
        'instructions': 'د دندې لارښوونې او تشریح',
        'detailsGrid': 'د دندې تخنیکي ځانګړتیاوې',
        'dueDate': 'ټاکلی وخت او نېټه',
        'totalPoints': 'ټولې نمرې',
        'allowedFormats': 'مجاز فارمټونه',
        'allowedFormatsValue': 'PDF، ZIP، عکس، Word',
        'teacherAttachment': 'د ښوونکي لخوا ضمیمه شوی فایل',
        'downloadAttachment': 'د فایل ډاونلوډ',
        'submissionZone': 'د ځواب پورته کولو او سپارلو ځای',
        'tapToUpload': 'د فایل غوره کولو لپاره دلته کلیک وکړئ',
        'supportedFileTypes': 'د PDF، ZIP او عکسونو ملاتړ',
        'maxSize': 'تر ټولو زیات اندازه: ۵۰ ایم بي',
        'selectedFile': 'غوره شوی فایل:',
        'changeFile': 'فایل بدلول',
        'removeFile': 'لرې کول',
        'notesLabel': 'ښوونکي ته توضیحات یا یادښت (اختیاري)',
        'notesHint': 'دلته خپل توضیحات یا د پروژې لینک ولیکئ...',
        'submitBtn': 'د دندې نهایی سپارل 🚀',
        'submittingBtn': 'په خوندي توګه پورته کیږي...',
        'resubmitBtn': 'ځواب بیا سپارل',
        'cancelResubmit': 'انصراف',
        'resubmitNotice': 'یادونه: نوی فایل به ستاسو د مخکني فایل ځای ونیسي.',
        'viewSubmittedFile': 'زما د سپارل شوي فایل لیدل',
        'submissionDate': 'د سپارلو نېټه',
        'scoreEarned': 'ترلاسه شوې نمرې',
        'passedStatus': 'کامیاب ✅',
        'feedbackTitle': 'د ښوونکي نظر او بازخورد:',
        'noFeedback': 'کوم نظر نه دی لیکل شوی.',
        'submitSuccess': 'ستاسو دنده وسپارل شوه 🎉',
        'submitFailed': 'د فایل پورته کولو کې ستونزه راغله.',
        'selectFileFirst': 'مهرباني وکړئ لومړی فایل غوره کړئ.',
      },
      'en': {
        'pageTitle': 'Assignment Details & Submission',
        'course': 'Course',
        'points': 'Pts',
        'deadline': 'Official Deadline',
        'hoursLeft': 'hours left',
        'daysLeft': 'days left',
        'overdueTitle': 'Submission Deadline Passed',
        'overdueSubtitle':
            'Late submission is still permitted, but may be subject to faculty score deductions.',
        'pendingTitle': 'Action Required: Submit Your Work',
        'pendingSubtitle':
            'Please upload and submit your completed assignment file before the deadline expires.',
        'submittedTitle': 'Submission Received & Under Review',
        'submittedSubtitle':
            'Your work has been safely recorded and queued for instructor evaluation.',
        'gradedTitle': 'Evaluation Complete & Grade Issued',
        'gradedSubtitle':
            'Your instructor has thoroughly evaluated your submission and posted your final score.',
        'instructions': 'Assignment Instructions & Briefing',
        'detailsGrid': 'Assignment Specifications',
        'dueDate': 'Due Date & Time',
        'totalPoints': 'Maximum Score',
        'allowedFormats': 'Allowed Formats',
        'allowedFormatsValue': 'PDF, Project files, ZIP, Images, Word',
        'teacherAttachment': 'Faculty Reference Attachment',
        'downloadAttachment': 'Download Attachment',
        'submissionZone': 'Student Submission Portal',
        'tapToUpload': 'Tap here to choose your solution file',
        'supportedFileTypes':
            'Supports PDF, ZIP, code archives, Word docs & Images',
        'maxSize': 'Max File Size: 50 MB',
        'selectedFile': 'Selected File:',
        'changeFile': 'Change File',
        'removeFile': 'Remove',
        'notesLabel': 'Notes or Comments for Instructor (Optional)',
        'notesHint':
            'Add repository links, live demos, or implementation notes...',
        'submitBtn': 'Submit Assignment 🚀',
        'submittingBtn': 'Uploading securely to cloud...',
        'resubmitBtn': 'Resubmit / Update Answer',
        'cancelResubmit': 'Cancel Resubmission',
        'resubmitNotice':
            'Note: Uploading a new file will replace your existing submission.',
        'viewSubmittedFile': 'View & Download My Submission',
        'submissionDate': 'Submitted At',
        'scoreEarned': 'Score Earned',
        'passedStatus': 'Passed & Verified ✅',
        'feedbackTitle': "Faculty Feedback & Review:",
        'noFeedback': 'No written feedback was posted for this submission.',
        'submitSuccess': 'Assignment submitted successfully! 🎉',
        'submitFailed': 'Failed to upload submission. Please retry.',
        'selectFileFirst': 'Please select a solution file first.',
      },
      'ru': {
        'pageTitle': 'Детали задания и отправка',
        'course': 'Курс',
        'points': 'баллов',
        'deadline': 'Официальный срок',
        'hoursLeft': 'ч. осталось',
        'daysLeft': 'дн. осталось',
        'overdueTitle': 'Срок сдачи истек',
        'overdueSubtitle': 'Вы можете отправить задание с опозданием.',
        'pendingTitle': 'Требуется отправка задания',
        'pendingSubtitle':
            'Пожалуйста, загрузите выполненное задание до истечения срока.',
        'submittedTitle': 'Задание принято и проверяется',
        'submittedSubtitle':
            'Ваша работа сохранена и ожидает проверки преподавателем.',
        'gradedTitle': 'Проверено, оценка выставлена',
        'gradedSubtitle':
            'Преподаватель проверил работу и оставил оценку и отзыв.',
        'instructions': 'Инструкция к заданию',
        'detailsGrid': 'Параметры задания',
        'dueDate': 'Срок сдачи',
        'totalPoints': 'Макс. балл',
        'allowedFormats': 'Допустимые форматы',
        'allowedFormatsValue': 'PDF, ZIP, документы, изображения',
        'teacherAttachment': 'Вложение от преподавателя',
        'downloadAttachment': 'Скачать файл',
        'submissionZone': 'Форма сдачи задания',
        'tapToUpload': 'Нажмите для выбора файла решения',
        'supportedFileTypes':
            'Поддерживаются PDF, ZIP, изображения и документы',
        'maxSize': 'Макс. размер: 50 МБ',
        'selectedFile': 'Выбранный файл:',
        'changeFile': 'Изменить',
        'removeFile': 'Удалить',
        'notesLabel': 'Комментарий для преподавателя (необязательно)',
        'notesHint': 'Ссылки на репозиторий, демо или примечания...',
        'submitBtn': 'Отправить задание 🚀',
        'submittingBtn': 'Безопасная загрузка в облако...',
        'resubmitBtn': 'Отправить заново',
        'cancelResubmit': 'Отмена',
        'resubmitNotice': 'Внимание: новый файл заменит предыдущую версию.',
        'viewSubmittedFile': 'Просмотреть отправленный файл',
        'submissionDate': 'Дата отправки',
        'scoreEarned': 'Получено баллов',
        'passedStatus': 'Зачтено ✅',
        'feedbackTitle': 'Отзыв преподавателя:',
        'noFeedback': 'Письменный отзыв отсутствует.',
        'submitSuccess': 'Задание успешно отправлено! 🎉',
        'submitFailed': 'Ошибка при отправке файла.',
        'selectFileFirst': 'Сначала выберите файл для отправки.',
      },
      'de': {
        'pageTitle': 'Aufgabendetails & Einreichung',
        'course': 'Kurs',
        'points': 'Punkte',
        'deadline': 'Offizielle Abgabefrist',
        'hoursLeft': 'Std. verbleibend',
        'daysLeft': 'Tage verbleibend',
        'overdueTitle': 'Abgabefrist abgelaufen',
        'overdueSubtitle':
            'Verspätete Abgabe ist möglich, führt eventuell zu Punkteabzug.',
        'pendingTitle': 'Abgabe erforderlich',
        'pendingSubtitle':
            'Bitte laden Sie Ihre Lösung vor Ablauf der Frist hoch.',
        'submittedTitle': 'Erfolgreich eingereicht',
        'submittedSubtitle': 'Ihre Lösung wird von der Lehrkraft geprüft.',
        'gradedTitle': 'Bewertung abgeschlossen',
        'gradedSubtitle': 'Die Lehrkraft hat Ihre Arbeit bewertet.',
        'instructions': 'Aufgabenstellung & Richtlinien',
        'detailsGrid': 'Aufgabendetails',
        'dueDate': 'Fälligkeitsdatum',
        'totalPoints': 'Maximale Punktzahl',
        'allowedFormats': 'Erlaubte Formate',
        'allowedFormatsValue': 'PDF, ZIP, Word, Bilder',
        'teacherAttachment': 'Anhang der Lehrkraft',
        'downloadAttachment': 'Anhang herunterladen',
        'submissionZone': 'Einreichungsbereich',
        'tapToUpload': 'Hier tippen, um Datei auszuwählen',
        'supportedFileTypes': 'Unterstützt PDF, ZIP, Bilder & Dokumente',
        'maxSize': 'Max. Dateigröße: 50 MB',
        'selectedFile': 'Ausgewählte Datei:',
        'changeFile': 'Ändern',
        'removeFile': 'Entfernen',
        'notesLabel': 'Hinweis für die Lehrkraft (optional)',
        'notesHint': 'Projektlinks oder Anmerkungen hier eintragen...',
        'submitBtn': 'Aufgabe einreichen 🚀',
        'submittingBtn': 'Wird sicher in die Cloud hochgeladen...',
        'resubmitBtn': 'Neu einreichen',
        'cancelResubmit': 'Abbrechen',
        'resubmitNotice':
            'Hinweis: Eine neue Datei ersetzt Ihre vorherige Einreichung.',
        'viewSubmittedFile': 'Meine Einreichung ansehen',
        'submissionDate': 'Eingereicht am',
        'scoreEarned': 'Erreichte Punktzahl',
        'passedStatus': 'Bestanden ✅',
        'feedbackTitle': 'Feedback der Lehrkraft:',
        'noFeedback': 'Kein schriftliches Feedback hinterlegt.',
        'submitSuccess': 'Aufgabe erfolgreich eingereicht! 🎉',
        'submitFailed': 'Fehler beim Hochladen der Datei.',
        'selectFileFirst': 'Bitte wählen Sie zuerst eine Datei aus.',
      },
    };

    final selectedDict = dict[lang] ?? dict['fa'] ?? {};
    return selectedDict[key] ?? dict['en']?[key] ?? key;
  }
}

// ==========================================
// 🚀 STUDENT ASSIGNMENT DETAIL SCREEN
// ==========================================

class StudentAssignmentDetailScreen extends StatefulWidget {
  final AssignmentItem assignment;
  const StudentAssignmentDetailScreen({super.key, required this.assignment});

  @override
  State<StudentAssignmentDetailScreen> createState() =>
      _StudentAssignmentDetailScreenState();
}

class _StudentAssignmentDetailScreenState
    extends State<StudentAssignmentDetailScreen> {
  final supabase = Supabase.instance.client;

  bool isUploading = false;
  bool isResubmissionMode = false;
  File? selectedFile;
  String? selectedFileName;
  int? selectedFileSize;

  String? existingSubmissionId;
  String? existingFileUrl;
  dynamic currentGrade;
  String? currentFeedback;
  String? submissionDate;

  // Ultra-premium Design Palette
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
  static const Color skyBlue = Color(0xFF0EA5E9);

  @override
  void initState() {
    super.initState();
    existingFileUrl = widget.assignment.fileUrl;
    existingSubmissionId = widget.assignment.submissionId;
    currentGrade = widget.assignment.grade;
    currentFeedback = widget.assignment.feedback;
    submissionDate = widget.assignment.submissionDate;

    _fetchLatestSubmission();
  }

  // دریافت تازه‌ترین وضعیت سابمیشن از دیتابیس
  Future<void> _fetchLatestSubmission() async {
    try {
      final user = supabase.auth.currentUser;
      if (user == null) return;

      final sub = await supabase
          .from('assignment_submissions')
          .select('*')
          .eq('assignment_id', widget.assignment.id)
          .eq('student_id', user.id)
          .maybeSingle();

      if (sub != null && mounted) {
        setState(() {
          existingSubmissionId = sub['id']?.toString();
          existingFileUrl = sub['file_url']?.toString();
          currentGrade = sub['grade'];
          currentFeedback = sub['feedback']?.toString();
          submissionDate = sub['submitted_at']?.toString();

          if (currentGrade != null) {
            widget.assignment.status = "graded";
          } else if (existingFileUrl != null) {
            widget.assignment.status = "submitted";
          }
        });
      }
    } catch (e) {
      debugPrint("Fetch submission notice: $e");
    }
  }

  // ==========================================
  // 📁 FILE PICKING VIA APP MEDIA PICKER
  // ==========================================

  Future<void> _pickFile() async {
    HapticFeedback.lightImpact();
    final file = await AppMediaPicker.instance.pickDocumentOrMedia();
    if (file != null) {
      final size = await file.length();
      final name = file.path.split(Platform.pathSeparator).last;

      setState(() {
        selectedFile = file;
        selectedFileName = name;
        selectedFileSize = size;
      });
    }
  }

  void _clearSelectedFile() {
    HapticFeedback.lightImpact();
    setState(() {
      selectedFile = null;
      selectedFileName = null;
      selectedFileSize = null;
    });
  }

  // ==========================================
  // 🚀 SUBMIT TO CLOUDFLARE R2 & SUPABASE
  // ==========================================

  Future<void> _submitAssignment() async {
    if (selectedFile == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(_DetailStrings.get('selectFileFirst')),
          backgroundColor: amberWarning,
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    HapticFeedback.mediumImpact();
    setState(() => isUploading = true);

    try {
      final user = supabase.auth.currentUser;
      if (user == null) return;

      final fileExt = selectedFileName?.split('.').last ?? 'dat';
      final fileName =
          '${user.id}-${widget.assignment.id}-${DateTime.now().millisecondsSinceEpoch}.$fileExt';

      final bytes = await selectedFile!.readAsBytes();

      // ۱. آپلود در فضای ابری ایمن Cloudflare R2
      final publicUrl = await CloudflareStorageService.instance.upload(
        bucket: 'safiacademy-media',
        path: 'assignments/$fileName',
        bytes: bytes,
      );

      // ۲. درج یا به‌روزرسانی رکورد در جدول assignment_submissions
      if (existingSubmissionId != null) {
        await supabase
            .from('assignment_submissions')
            .update({'file_url': publicUrl})
            .eq('id', existingSubmissionId!);
      } else {
        final inserted = await supabase
            .from('assignment_submissions')
            .insert({
              'assignment_id': widget.assignment.id,
              'student_id': user.id,
              'file_url': publicUrl,
            })
            .select('id')
            .maybeSingle();

        existingSubmissionId = inserted?['id']?.toString();
      }

      setState(() {
        widget.assignment.status = "submitted";
        existingFileUrl = publicUrl;
        isResubmissionMode = false;
        selectedFile = null;
        selectedFileName = null;
        selectedFileSize = null;
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                const Icon(Icons.rocket_launch_rounded, color: Colors.white),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    _DetailStrings.get('submitSuccess'),
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
            backgroundColor: emeraldGreen,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
          ),
        );
      }
    } catch (e) {
      debugPrint("Upload failed: $e");
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(_DetailStrings.get('submitFailed')),
            backgroundColor: roseDanger,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => isUploading = false);
    }
  }

  Future<void> _launchURL(String urlString) async {
    final Uri url = Uri.parse(urlString);
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      debugPrint('Could not launch $urlString');
    }
  }

  String _formatFileSize(int? bytes) {
    if (bytes == null) return '';
    if (bytes < 1024) return '$bytes B';
    if (bytes < 1024 * 1024) return '${(bytes / 1024).toStringAsFixed(1)} KB';
    return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
  }

  IconData _getFileIcon(String? name) {
    if (name == null) return Icons.insert_drive_file_rounded;
    final ext = name.split('.').last.toLowerCase();
    switch (ext) {
      case 'pdf':
        return Icons.picture_as_pdf_rounded;
      case 'zip':
      case 'rar':
      case '7z':
        return Icons.folder_zip_rounded;
      case 'jpg':
      case 'jpeg':
      case 'png':
      case 'webp':
        return Icons.image_rounded;
      case 'doc':
      case 'docx':
        return Icons.description_rounded;
      case 'dart':
      case 'py':
      case 'js':
      case 'html':
      case 'ts':
        return Icons.code_rounded;
      default:
        return Icons.attach_file_rounded;
    }
  }

  // ==========================================
  // 🎨 BUILD METHOD
  // ==========================================

  @override
  Widget build(BuildContext context) {
    final status = widget.assignment.status;
    final screenWidth = MediaQuery.of(context).size.width;
    final isTablet = screenWidth >= 750;

    final leftColumn = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildAssignmentBriefingCard(),
        if (widget.assignment.attachmentUrl != null &&
            widget.assignment.attachmentUrl!.isNotEmpty) ...[
          const SizedBox(height: 18),
          _buildTeacherAttachmentCard(),
        ],
      ],
    );

    final rightColumn = _buildSubmissionOrEvaluationSection();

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
          _DetailStrings.get('pageTitle'),
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w900,
            color: textDark,
          ),
        ),
        centerTitle: false,
        actions: [
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: _getStatusColor(status).withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: _getStatusColor(status).withValues(alpha: 0.3),
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 6,
                  height: 6,
                  decoration: BoxDecoration(
                    color: _getStatusColor(status),
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 5),
                Text(
                  _getStatusLabel(status),
                  style: TextStyle(
                    color: _getStatusColor(status),
                    fontSize: 10,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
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
                  // ۱. بنر دینامیک وضعیت تکلیف (هیرو کارت)
                  _buildStatusHeroCard(),
                  const SizedBox(height: 18),

                  if (isTablet)
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(flex: 5, child: leftColumn),
                        const SizedBox(width: 20),
                        Expanded(flex: 5, child: rightColumn),
                      ],
                    )
                  else ...[
                    // ۲. کارت جامع شرح تکلیف و بارم نمره + فایل پیوست
                    leftColumn,
                    const SizedBox(height: 18),

                    // ۴. پرتال ارسال یا ارزیابی دانشجو
                    rightColumn,
                  ],
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ==========================================
  // 🌟 DYNAMIC STATUS HERO CARD
  // ==========================================

  Widget _buildStatusHeroCard() {
    final status = widget.assignment.status;
    Color c1;
    Color c2;
    IconData icon;
    String title;
    String subtitle;

    switch (status) {
      case 'graded':
        c1 = const Color(0xFF059669);
        c2 = emeraldGreen;
        icon = Icons.workspace_premium_rounded;
        title = _DetailStrings.get('gradedTitle');
        subtitle = _DetailStrings.get('gradedSubtitle');
        break;
      case 'submitted':
        c1 = const Color(0xFF0284C7);
        c2 = skyBlue;
        icon = Icons.mark_email_read_rounded;
        title = _DetailStrings.get('submittedTitle');
        subtitle = _DetailStrings.get('submittedSubtitle');
        break;
      case 'overdue':
        c1 = const Color(0xFFDC2626);
        c2 = roseDanger;
        icon = Icons.error_outline_rounded;
        title = _DetailStrings.get('overdueTitle');
        subtitle = _DetailStrings.get('overdueSubtitle');
        break;
      default: // pending
        c1 = brandDark;
        c2 = brandPrimary;
        icon = Icons.pending_actions_rounded;
        title = _DetailStrings.get('pendingTitle');
        subtitle = _DetailStrings.get('pendingSubtitle');
        break;
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [c1, c2],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: c2.withValues(alpha: 0.3),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(icon, color: Colors.white, size: 28),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14.5,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.9),
                    fontSize: 11,
                    height: 1.4,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================
  // 📚 ASSIGNMENT BRIEFING CARD
  // ==========================================

  Widget _buildAssignmentBriefingCard() {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: cardSurface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: cardBorder, width: 1.5),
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
        children: [
          // برچسب دوره و بارم نمره
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: brandPrimary.withValues(alpha: 0.09),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  widget.assignment.courseName,
                  style: const TextStyle(
                    color: brandPrimary,
                    fontSize: 11,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: amberWarning.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.star_rounded,
                      color: amberWarning,
                      size: 15,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      "${widget.assignment.maxScore} ${_DetailStrings.get('points')}",
                      style: const TextStyle(
                        color: amberWarning,
                        fontSize: 11,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // عنوان تکلیف
          Text(
            widget.assignment.title,
            style: const TextStyle(
              color: textDark,
              fontWeight: FontWeight.w900,
              fontSize: 18,
              height: 1.3,
            ),
          ),
          const SizedBox(height: 14),

          // سربرگ توضیحات
          Row(
            children: [
              Container(
                width: 3,
                height: 14,
                decoration: BoxDecoration(
                  color: brandPrimary,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(width: 6),
              Text(
                _DetailStrings.get('instructions'),
                style: const TextStyle(
                  color: textDark,
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),

          // متن کامل شرح تکلیف
          Text(
            widget.assignment.description,
            style: const TextStyle(
              color: Color(0xFF334155),
              fontSize: 12.5,
              height: 1.5,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 20),

          // خط جداکننده
          Container(height: 1, color: cardBorder.withValues(alpha: 0.8)),
          const SizedBox(height: 16),

          // شبکه مشخصات (تاریخ تحویل، فرمت‌های مجاز و ...)
          Row(
            children: [
              Expanded(
                child: _buildSpecificationItem(
                  icon: Icons.calendar_month_rounded,
                  title: _DetailStrings.get('dueDate'),
                  value: widget.assignment.deadline.split('T')[0],
                ),
              ),
              Expanded(
                child: _buildSpecificationItem(
                  icon: Icons.file_present_rounded,
                  title: _DetailStrings.get('allowedFormats'),
                  value: _DetailStrings.get('allowedFormatsValue'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSpecificationItem({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 16, color: brandPrimary),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: textGrey,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: const TextStyle(
                  color: textDark,
                  fontSize: 11,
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
  // 📎 TEACHER ATTACHMENT CARD
  // ==========================================

  Widget _buildTeacherAttachmentCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: brandPrimary.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: brandPrimary.withValues(alpha: 0.2)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: brandPrimary,
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Icon(
              Icons.download_for_offline_rounded,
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
                  _DetailStrings.get('teacherAttachment'),
                  style: const TextStyle(
                    color: textDark,
                    fontWeight: FontWeight.w900,
                    fontSize: 12.5,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  _DetailStrings.get('downloadAttachment'),
                  style: const TextStyle(color: textGrey, fontSize: 10.5),
                ),
              ],
            ),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: brandPrimary,
              foregroundColor: Colors.white,
              elevation: 0,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            onPressed: () => _launchURL(widget.assignment.attachmentUrl!),
            child: Text(
              _DetailStrings.get('downloadAttachment'),
              style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================
  // 🚀 SUBMISSION / EVALUATION SECTION
  // ==========================================

  Widget _buildSubmissionOrEvaluationSection() {
    final status = widget.assignment.status;

    // ۱. حالت نمره‌داده‌شده
    if (status == "graded") {
      return _buildGradedEvaluationCard();
    }

    // ۲. حالت ارسال‌شده (در انتظار نمره استاد) مگر اینکه دانشجو بخواهد ویرایش کند
    if (status == "submitted" && !isResubmissionMode) {
      return _buildSubmittedStatusCard();
    }

    // ۳. حالت ارسال یا ویرایش (Pending, Overdue, or Resubmission Mode)
    return _buildUploadPortalCard();
  }

  // ==========================================
  // 🌟 GRADED EVALUATION CARD
  // ==========================================

  Widget _buildGradedEvaluationCard() {
    final score = currentGrade ?? widget.assignment.grade ?? 0;
    final max = widget.assignment.maxScore;

    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: cardSurface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: emeraldGreen.withValues(alpha: 0.3),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: emeraldGreen.withValues(alpha: 0.08),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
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
                      color: emeraldGreen.withValues(alpha: 0.12),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.verified_rounded,
                      color: emeraldGreen,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    _DetailStrings.get('scoreEarned'),
                    style: const TextStyle(
                      color: textDark,
                      fontWeight: FontWeight.w900,
                      fontSize: 15,
                    ),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF059669), emeraldGreen],
                  ),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Text(
                  "$score / $max ⭐",
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w900,
                    fontSize: 16,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),

          // بازخورد و یادداشت استاد
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: surfaceWhite,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: cardBorder),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.rate_review_rounded,
                      size: 16,
                      color: brandPrimary,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      _DetailStrings.get('feedbackTitle'),
                      style: const TextStyle(
                        color: textDark,
                        fontWeight: FontWeight.w900,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  (currentFeedback ?? widget.assignment.feedback)?.isNotEmpty ==
                          true
                      ? (currentFeedback ?? widget.assignment.feedback)!
                      : _DetailStrings.get('noFeedback'),
                  style: const TextStyle(
                    color: Color(0xFF475569),
                    fontSize: 12,
                    height: 1.5,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // لینک مشاهده فایل ارسال شده دانشجو
          if (existingFileUrl != null && existingFileUrl!.isNotEmpty)
            OutlinedButton.icon(
              style: OutlinedButton.styleFrom(
                foregroundColor: textDark,
                side: const BorderSide(color: cardBorder, width: 1.3),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                padding: const EdgeInsets.symmetric(
                  vertical: 12,
                  horizontal: 16,
                ),
              ),
              onPressed: () => _launchURL(existingFileUrl!),
              icon: const Icon(Icons.file_open_rounded, size: 18),
              label: Text(
                _DetailStrings.get('viewSubmittedFile'),
                style: const TextStyle(
                  fontWeight: FontWeight.w800,
                  fontSize: 11,
                ),
              ),
            ),
        ],
      ),
    );
  }

  // ==========================================
  // 📩 SUBMITTED STATUS CARD
  // ==========================================

  Widget _buildSubmittedStatusCard() {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: cardSurface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: skyBlue.withValues(alpha: 0.3), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: skyBlue.withValues(alpha: 0.05),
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
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: skyBlue.withValues(alpha: 0.12),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.hourglass_top_rounded,
                  color: skyBlue,
                  size: 24,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _DetailStrings.get('submittedTitle'),
                      style: const TextStyle(
                        color: textDark,
                        fontWeight: FontWeight.w900,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      _DetailStrings.get('submittedSubtitle'),
                      style: const TextStyle(color: textGrey, fontSize: 10.5),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),

          // دکمه مشاهده فایل ارسال شده
          if (existingFileUrl != null && existingFileUrl!.isNotEmpty) ...[
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: surfaceWhite,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: cardBorder),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.check_circle_rounded,
                    color: emeraldGreen,
                    size: 20,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      _DetailStrings.get('viewSubmittedFile'),
                      style: const TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: 11,
                        color: textDark,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(
                      Icons.open_in_new_rounded,
                      size: 18,
                      color: brandPrimary,
                    ),
                    onPressed: () => _launchURL(existingFileUrl!),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
          ],

          // دکمه ویرایش و ارسال مجدد قبل از تصحیح
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              style: OutlinedButton.styleFrom(
                foregroundColor: brandPrimary,
                side: const BorderSide(color: brandPrimary, width: 1.5),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              onPressed: () => setState(() => isResubmissionMode = true),
              icon: const Icon(Icons.replay_rounded, size: 18),
              label: Text(
                _DetailStrings.get('resubmitBtn'),
                style: const TextStyle(
                  fontWeight: FontWeight.w900,
                  fontSize: 11.5,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================
  // 📤 UPLOAD & SUBMISSION PORTAL CARD
  // ==========================================

  Widget _buildUploadPortalCard() {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: cardSurface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: cardBorder, width: 1.5),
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
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    width: 3,
                    height: 14,
                    decoration: BoxDecoration(
                      color: brandPrimary,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    _DetailStrings.get('submissionZone'),
                    style: const TextStyle(
                      color: textDark,
                      fontSize: 13,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ],
              ),
              if (isResubmissionMode)
                TextButton(
                  onPressed: () => setState(() => isResubmissionMode = false),
                  child: Text(
                    _DetailStrings.get('cancelResubmit'),
                    style: const TextStyle(
                      color: roseDanger,
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
            ],
          ),
          if (isResubmissionMode) ...[
            const SizedBox(height: 6),
            Text(
              _DetailStrings.get('resubmitNotice'),
              style: const TextStyle(
                color: amberWarning,
                fontSize: 10.5,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
          const SizedBox(height: 14),

          // باکس انتخاب فایل (Dotted / Active)
          GestureDetector(
            onTap: isUploading ? null : _pickFile,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: selectedFile != null
                    ? brandPrimary.withValues(alpha: 0.04)
                    : surfaceWhite,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: selectedFile != null ? brandPrimary : cardBorder,
                  width: 1.6,
                ),
              ),
              child: selectedFile != null
                  ? Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: brandPrimary.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Icon(
                            _getFileIcon(selectedFileName),
                            color: brandPrimary,
                            size: 26,
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                selectedFileName ?? 'Selected File',
                                style: const TextStyle(
                                  color: textDark,
                                  fontWeight: FontWeight.w900,
                                  fontSize: 12,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 2),
                              Text(
                                _formatFileSize(selectedFileSize),
                                style: const TextStyle(
                                  color: textGrey,
                                  fontSize: 10,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          icon: const Icon(
                            Icons.delete_outline_rounded,
                            color: roseDanger,
                            size: 20,
                          ),
                          onPressed: _clearSelectedFile,
                          tooltip: _DetailStrings.get('removeFile'),
                        ),
                      ],
                    )
                  : Column(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: brandPrimary.withValues(alpha: 0.1),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.cloud_upload_rounded,
                            color: brandPrimary,
                            size: 32,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          _DetailStrings.get('tapToUpload'),
                          style: const TextStyle(
                            color: textDark,
                            fontWeight: FontWeight.w900,
                            fontSize: 12.5,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          _DetailStrings.get('supportedFileTypes'),
                          style: const TextStyle(
                            color: textGrey,
                            fontSize: 10,
                            fontWeight: FontWeight.w500,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          _DetailStrings.get('maxSize'),
                          style: TextStyle(
                            color: brandPrimary.withValues(alpha: 0.9),
                            fontSize: 9.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
            ),
          ),
          const SizedBox(height: 20),

          // دکمه نهایی ارسال تکلیف
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: brandPrimary,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              onPressed: (selectedFile == null || isUploading)
                  ? null
                  : _submitAssignment,
              child: isUploading
                  ? Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2.2,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Text(
                          _DetailStrings.get('submittingBtn'),
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ],
                    )
                  : Text(
                      _DetailStrings.get('submitBtn'),
                      style: const TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 0.5,
                      ),
                    ),
            ),
          ),
        ],
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case "overdue":
        return roseDanger;
      case "submitted":
        return skyBlue;
      case "graded":
        return emeraldGreen;
      default:
        return amberWarning;
    }
  }

  String _getStatusLabel(String status) {
    switch (status) {
      case "overdue":
        return _DetailStrings.get('overdueTitle');
      case "submitted":
        return _DetailStrings.get('submittedTitle');
      case "graded":
        return _DetailStrings.get('gradedTitle');
      default:
        return _DetailStrings.get('pendingTitle');
    }
  }
}
