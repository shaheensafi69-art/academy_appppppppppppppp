import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../core/services/google_translate_service.dart';
import '../../../core/services/language_service.dart';
import '../../../core/widgets/auth_required_modal.dart';
import '../../../core/widgets/fast_cached_image.dart';

/// Dictionary for 19 supported languages in Safi Academy
class _DetailStrings {
  static String get(String key, String langCode, {Map<String, String>? params}) {
    final Map<String, Map<String, String>> dict = {
      'en': {
        'articleDetails': 'Article Details',
        'readingTime': 'min read',
        'views': 'views',
        'likes': 'Likes',
        'comments': 'Comments',
        'keyHighlights': 'Key Highlights',
        'copyLink': 'Copy Link',
        'linkCopied': 'Article link copied to clipboard',
        'saveArticle': 'Save Article',
        'savedToBookmarks': 'Article saved to bookmarks',
        'removedFromBookmarks': 'Article removed from bookmarks',
        'share': 'Share',
        'commentsTitle': 'Comments & Discussion',
        'noComments': 'No comments yet. Be the first to share your thoughts!',
        'writeComment': 'Write your thoughts or questions about this article...',
        'postComment': 'Post',
        'sending': 'Sending...',
        'loginActionComment': 'post comments',
        'loginActionLike': 'like articles',
        'loginActionBookmark': 'bookmark articles',
        'deleteCommentConfirm': 'Delete comment?',
        'deleteCommentDesc': 'Are you sure you want to delete this comment?',
        'delete': 'Delete',
        'cancel': 'Cancel',
        'aboutPublisher': 'Safi Academy — Smart Learning Platform',
        'aboutPublisherDesc': 'Advancing knowledge, technology, and modern skills for the next generation.',
        'exploreMore': 'Explore More Articles',
        'contentComingSoon': 'The content of this article will be published soon.',
        'academicBoard': 'Academic Board & Research Faculty',
        'timeJustNow': 'Just now',
        'timeMinutesAgo': '{n}m ago',
        'timeHoursAgo': '{n}h ago',
        'timeDaysAgo': '{n}d ago',
        'general': 'General',
        'authorDefault': 'Safi Academy',
        'anonymousUser': 'Academy Member',
        'instructorBadge': 'Faculty',
        'translateTo': 'Translate to {lang}',
        'showOriginal': 'Show Original',
        'translatedByGoogle': 'Translated by Google',
        'translating': 'Translating article...',
      },
      'fa': {
        'articleDetails': 'جزئیات مقاله',
        'readingTime': 'دقیقه مطالعه',
        'views': 'بازدید',
        'likes': 'لایک',
        'comments': 'نظر',
        'keyHighlights': 'نکات کلیدی مقاله',
        'copyLink': 'کپی لینک',
        'linkCopied': 'لینک مقاله با موفقیت کپی شد',
        'saveArticle': 'ذخیره مقاله',
        'savedToBookmarks': 'مقاله در نشان‌شده‌ها ذخیره شد',
        'removedFromBookmarks': 'مقاله از نشان‌شده‌ها حذف شد',
        'share': 'اشتراک‌گذاری',
        'commentsTitle': 'نظرات و دیدگاه‌ها',
        'noComments': 'اولین نفری باشید که دیدگاه خود را برای این مقاله می‌نویسد!',
        'writeComment': 'نظر یا پرسش خود را درباره این مقاله بنویسید...',
        'postComment': 'ارسال نظر',
        'sending': 'در حال ارسال...',
        'loginActionComment': 'ثبت نظر',
        'loginActionLike': 'پسندیدن مقالات',
        'loginActionBookmark': 'نشان کردن مقالات',
        'deleteCommentConfirm': 'حذف نظر؟',
        'deleteCommentDesc': 'آیا از حذف این نظر اطمینان دارید؟',
        'delete': 'حذف',
        'cancel': 'انصراف',
        'aboutPublisher': 'سافی آکادمی — مرجع آموزش هوشمند',
        'aboutPublisherDesc': 'توسعه دانش، فناوری و مهارت‌های نوین برای نسل آینده',
        'exploreMore': 'مشاهده سایر مقالات',
        'contentComingSoon': 'متن این مقاله به زودی بارگذاری می‌شود.',
        'academicBoard': 'هیئت علمی و تیم پژوهشی سافی آکادمی',
        'timeJustNow': 'همین الان',
        'timeMinutesAgo': '{n} دقیقه پیش',
        'timeHoursAgo': '{n} ساعت پیش',
        'timeDaysAgo': '{n} روز پیش',
        'general': 'عمومی',
        'authorDefault': 'سافی آکادمی',
        'anonymousUser': 'کاربر آکادمی',
        'instructorBadge': 'استاد',
        'translateTo': 'ترجمه به {lang}',
        'showOriginal': 'نمایش متن اصلی',
        'translatedByGoogle': 'ترجمه‌شده با مترجم گوگل',
        'translating': 'در حال ترجمه مقاله...',
      },
      'ps': {
        'articleDetails': 'د مقالې تفصیلات',
        'readingTime': 'دقیقې لوستل',
        'views': 'کتنې',
        'likes': 'خوښول',
        'comments': 'نظرونه',
        'keyHighlights': 'د مقالې مهم ټکي',
        'copyLink': 'لینک کاپي کول',
        'linkCopied': 'د مقالې لینک کاپي شو',
        'saveArticle': 'مقاله خوندي کول',
        'savedToBookmarks': 'مقاله په نښه شوو کې خوندي شوه',
        'removedFromBookmarks': 'مقاله له نښه شوو لیرې شوه',
        'share': 'شریکول',
        'commentsTitle': 'نظرونه او څرګندونې',
        'noComments': 'لومړی کس اوسئ چې د دې مقالې په اړه خپل نظر شریکوي!',
        'writeComment': 'د دې مقالې په اړه خپله پوښتنه یا نظر ولیکئ...',
        'postComment': 'نظر لیږل',
        'sending': 'د لیږلو په حال کې...',
        'loginActionComment': 'د نظر لیږل',
        'loginActionLike': 'د مقالو خوښول',
        'loginActionBookmark': 'د مقالو نښه کول',
        'deleteCommentConfirm': 'نظر ړنګول؟',
        'deleteCommentDesc': 'ایا تاسو باوري یاست چې دا نظر ړنګ کړئ؟',
        'delete': 'ړنګول',
        'cancel': 'لغوه',
        'aboutPublisher': 'صافي اکاډمي — د هوښیارې زده کړې مرکز',
        'aboutPublisherDesc': 'د راتلونکي نسل لپاره د پوهې، ټیکنالوژۍ او نویو مهارتونو پراختیا',
        'exploreMore': 'نورې مقالې کتل',
        'contentComingSoon': 'د دې مقالې متن به ډیر ژر خپور شي.',
        'academicBoard': 'د صافي اکاډمۍ علمي بورډ او څیړنیز ټیم',
        'timeJustNow': 'همدا اوس',
        'timeMinutesAgo': '{n} دقیقې مخکې',
        'timeHoursAgo': '{n} ساعته مخکې',
        'timeDaysAgo': '{n} ورځې مخکې',
        'general': 'عمومي',
        'authorDefault': 'صافي اکاډمي',
        'anonymousUser': 'د اکاډمۍ کاروونکی',
        'instructorBadge': 'استاد',
        'translateTo': '{lang} ته ژباړه',
        'showOriginal': 'اصلي متن ښودل',
        'translatedByGoogle': 'د ګوګل لخوا ژباړل شوی',
        'translating': 'د مقالې د ژباړلو په حال کې...',
      },
      'ar': {
        'articleDetails': 'تفاصيل المقال',
        'readingTime': 'دقائق للقراءة',
        'views': 'مشاهدة',
        'likes': 'إعجاب',
        'comments': 'تعليقات',
        'keyHighlights': 'النقاط الرئيسية',
        'copyLink': 'نسخ الرابط',
        'linkCopied': 'تم نسخ رابط المقال بنجاح',
        'saveArticle': 'حفظ المقال',
        'savedToBookmarks': 'تم حفظ المقال في الإشارات المرجعية',
        'removedFromBookmarks': 'تمت إزالة المقال من الإشارات المرجعية',
        'share': 'مشاركة',
        'commentsTitle': 'التعليقات والمناقشات',
        'noComments': 'كن أول من يشارك رأيه حول هذا المقال!',
        'writeComment': 'اكتب رأيك أو سؤالك حول هذا المقال...',
        'postComment': 'إرسال',
        'sending': 'جارٍ الإرسال...',
        'loginActionComment': 'إرسال تعليق',
        'loginActionLike': 'الإعجاب بالمقال',
        'loginActionBookmark': 'حفظ المقال',
        'deleteCommentConfirm': 'حذف التعليق؟',
        'deleteCommentDesc': 'هل أنت متأكد من حذف هذا التعليق؟',
        'delete': 'حذف',
        'cancel': 'إلغاء',
        'aboutPublisher': 'أكاديمية صافي — منصة التعليم الذكي',
        'aboutPublisherDesc': 'تطوير المعرفة والتكنولوجيا والمهارات الحديثة لجيل المستقبل',
        'exploreMore': 'استكشاف المزيد من المقالات',
        'contentComingSoon': 'سيتم نشر محتوى هذا المقال قريبًا.',
        'academicBoard': 'الهيئة الأكاديمية والبحثية في أكاديمية صافي',
        'timeJustNow': 'الآن',
        'timeMinutesAgo': 'منذ {n} دقيقة',
        'timeHoursAgo': 'منذ {n} ساعة',
        'timeDaysAgo': 'منذ {n} يوم',
        'general': 'عام',
        'authorDefault': 'أكاديمية صافي',
        'anonymousUser': 'عضو الأكاديمية',
        'instructorBadge': 'مدرس',
        'translateTo': 'ترجمة إلى {lang}',
        'showOriginal': 'عرض النص الأصلي',
        'translatedByGoogle': 'مترجم بواسطة جوجل',
        'translating': 'جارٍ ترجمة المقال...',
      },
    };

    final lang = dict[langCode] ?? dict['en']!;
    var str = lang[key] ?? dict['en']![key] ?? key;
    if (params != null && params.isNotEmpty) {
      params.forEach((k, v) {
        str = str.replaceAll('{$k}', v);
      });
    }
    return str;
  }
}

/// World-class, responsive, magazine-grade blog detail screen with:
/// - Pinned SliverAppBar preventing button overlap on scroll
/// - Fixed horizontal overflow by using Wrap
/// - Structured Section Cards with prominent badges and distinct typography
/// - Micro-cards for list bullets and subsections
/// - Real-time Google Translate integration
/// - Live Supabase likes, comments, bookmarks, and views counter
class BlogDetailScreen extends StatefulWidget {
  final Map<String, dynamic> blog;

  const BlogDetailScreen({super.key, required this.blog});

  @override
  State<BlogDetailScreen> createState() => _BlogDetailScreenState();
}

class _BlogDetailScreenState extends State<BlogDetailScreen> {
  final supabase = Supabase.instance.client;
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _commentController = TextEditingController();

  static const Color brandPrimary = Color(0xFF6C5CE7);
  static const Color brandAccent = Color(0xFF6366F1);
  static const Color surfaceWhite = Color(0xFFFFFFFF);
  static const Color backgroundLight = Color(0xFFF8F9FE);
  static const Color textDark = Color(0xFF0F172A);
  static const Color textBody = Color(0xFF334155);
  static const Color textGrey = Color(0xFF64748B);
  static const Color cardBorder = Color(0xFFE2E8F0);
  static const Color heartRed = Color(0xFFEF4444);

  final ValueNotifier<double> _readingProgressNotifier = ValueNotifier<double>(0.0);
  double _fontScale = 1.0;
  late final String _cachedCleanedContent;
  late final List<_ArticleSection> _cachedSections;
  late final int _cachedReadingTime;
  bool _isBookmarked = false;
  bool _isLiked = false;
  late int _likesCount;
  late int _commentsCount;
  late int _viewsCount;
  late String _blogId;

  bool _isLoadingComments = true;
  bool _isPostingComment = false;
  List<Map<String, dynamic>> _comments = [];

  // Google Translate State
  bool _isTranslated = false;
  bool _isTranslating = false;
  String _translatedTitle = '';
  String _translatedSummary = '';
  List<_ArticleSection> _translatedSections = [];

  String get _currentLangCode => LanguageService.instance.currentLanguage.code;
  String get _currentLangName => LanguageService.instance.currentLanguage.name;
  bool get _isRtl => LanguageService.instance.currentLanguage.isRtl;

  String _s(String key, {Map<String, String>? params}) =>
      _DetailStrings.get(key, _currentLangCode, params: params);

  @override
  void initState() {
    super.initState();
    _blogId = widget.blog['id']?.toString() ?? '';

    final rawLikes = widget.blog['likes_count'] ?? widget.blog['likes'] ?? 0;
    _likesCount = (rawLikes is int) ? rawLikes : int.tryParse(rawLikes.toString()) ?? 0;

    final rawComments = widget.blog['comments_count'] ?? 0;
    _commentsCount = (rawComments is int) ? rawComments : int.tryParse(rawComments.toString()) ?? 0;

    final rawViews = widget.blog['views_count'] ?? widget.blog['views'] ?? 0;
    _viewsCount = (rawViews is int) ? rawViews : int.tryParse(rawViews.toString()) ?? 0;

    final rawContent = (widget.blog['content'] ?? '').toString();
    _cachedCleanedContent = _cleanSystemCodes(rawContent);
    _cachedSections = _parseSections(_cachedCleanedContent);
    _cachedReadingTime = _calculateReadingTime(_cachedCleanedContent);

    _scrollController.addListener(_updateReadingProgress);

    _initUserDataAndStats();
    _fetchComments();

    // Auto-translate if app language is not English
    if (_currentLangCode != 'en') {
      _triggerAutoTranslate();
    }
  }

  @override
  void dispose() {
    _scrollController.removeListener(_updateReadingProgress);
    _scrollController.dispose();
    _commentController.dispose();
    _readingProgressNotifier.dispose();
    super.dispose();
  }

  void _updateReadingProgress() {
    if (!_scrollController.hasClients) return;
    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.position.pixels;
    if (maxScroll > 0) {
      final progress = (currentScroll / maxScroll).clamp(0.0, 1.0);
      if ((progress - _readingProgressNotifier.value).abs() > 0.01) {
        _readingProgressNotifier.value = progress;
      }
    }
  }

  Future<void> _initUserDataAndStats() async {
    final user = supabase.auth.currentUser;

    if (_blogId.isNotEmpty) {
      _incrementViewCount();
    }

    if (user != null && _blogId.isNotEmpty) {
      try {
        final likeRes = await supabase
            .from('blog_likes')
            .select('id')
            .eq('blog_id', _blogId)
            .eq('user_id', user.id)
            .maybeSingle();

        final bookmarkRes = await supabase
            .from('blog_bookmarks')
            .select('id')
            .eq('blog_id', _blogId)
            .eq('user_id', user.id)
            .maybeSingle();

        if (mounted) {
          setState(() {
            _isLiked = likeRes != null;
            _isBookmarked = bookmarkRes != null;
          });
        }
      } catch (e) {
        debugPrint('Error checking user blog interactions: $e');
      }
    }
  }

  Future<void> _incrementViewCount() async {
    try {
      final newViews = _viewsCount + 1;
      _viewsCount = newViews;
      await supabase.from('blogs').update({'views_count': newViews}).eq('id', _blogId);
    } catch (e) {
      debugPrint('Error updating views count: $e');
    }
  }

  Future<void> _triggerAutoTranslate() async {
    if (_isTranslating || _isTranslated) return;
    setState(() => _isTranslating = true);

    try {
      final targetLang = _currentLangCode;
      final rawTitle = (widget.blog['title'] ?? '').toString();
      final rawSummary = (widget.blog['summary'] ?? widget.blog['description'] ?? '').toString();
      final rawContent = (widget.blog['content'] ?? '').toString();
      final cleanedContent = _cleanSystemCodes(rawContent);
      final rawSections = _parseSections(cleanedContent);

      // Translate Title & Summary
      final transTitle = await GoogleTranslateService.instance.translate(
        rawTitle,
        targetLang: targetLang,
      );

      final transSummary = rawSummary.isNotEmpty
          ? await GoogleTranslateService.instance.translate(
              rawSummary,
              targetLang: targetLang,
            )
          : '';

      // Translate Sections
      final List<_ArticleSection> transSections = [];
      for (final sec in rawSections) {
        final tHeader = await GoogleTranslateService.instance.translate(
          sec.heading,
          targetLang: targetLang,
        );

        final List<_SectionItem> tItems = [];
        for (final item in sec.items) {
          final tText = await GoogleTranslateService.instance.translate(
            item.text,
            targetLang: targetLang,
          );
          tItems.add(_SectionItem(type: item.type, text: tText, prefix: item.prefix));
        }
        transSections.add(_ArticleSection(
          number: sec.number,
          heading: tHeader,
          items: tItems,
        ));
      }

      if (mounted) {
        setState(() {
          _translatedTitle = transTitle;
          _translatedSummary = transSummary;
          _translatedSections = transSections;
          _isTranslated = true;
          _isTranslating = false;
        });
      }
    } catch (e) {
      debugPrint('Error during auto translate: $e');
      if (mounted) setState(() => _isTranslating = false);
    }
  }

  void _toggleTranslation() {
    HapticFeedback.lightImpact();
    if (_isTranslated) {
      setState(() => _isTranslated = false);
    } else {
      if (_translatedSections.isNotEmpty) {
        setState(() => _isTranslated = true);
      } else {
        _triggerAutoTranslate();
      }
    }
  }

  Future<void> _fetchComments() async {
    if (_blogId.isEmpty) return;
    setState(() => _isLoadingComments = true);

    try {
      final response = await supabase
          .from('blog_comments')
          .select('id, blog_id, user_id, content, created_at, profiles(id, first_name, last_name, avatar_url, role)')
          .eq('blog_id', _blogId)
          .order('created_at', ascending: false);

      if (mounted) {
        setState(() {
          _comments = List<Map<String, dynamic>>.from(response);
          _commentsCount = _comments.length;
          _isLoadingComments = false;
        });
      }
    } catch (e) {
      debugPrint('Error loading comments with join: $e');
      try {
        final fallbackRes = await supabase
            .from('blog_comments')
            .select('*')
            .eq('blog_id', _blogId)
            .order('created_at', ascending: false);

        if (mounted) {
          setState(() {
            _comments = List<Map<String, dynamic>>.from(fallbackRes);
            _commentsCount = _comments.length;
            _isLoadingComments = false;
          });
        }
      } catch (_) {
        if (mounted) setState(() => _isLoadingComments = false);
      }
    }
  }

  Future<void> _toggleLike() async {
    final user = supabase.auth.currentUser;
    if (user == null) {
      AuthRequiredModal.show(context, actionName: _s('loginActionLike'));
      return;
    }

    HapticFeedback.lightImpact();
    final willLike = !_isLiked;

    setState(() {
      _isLiked = willLike;
      _likesCount += willLike ? 1 : -1;
      if (_likesCount < 0) _likesCount = 0;
    });

    try {
      if (willLike) {
        await supabase.from('blog_likes').insert({
          'blog_id': _blogId,
          'user_id': user.id,
        });
      } else {
        await supabase
            .from('blog_likes')
            .delete()
            .eq('blog_id', _blogId)
            .eq('user_id', user.id);
      }

      await supabase
          .from('blogs')
          .update({'likes_count': _likesCount})
          .eq('id', _blogId);
    } catch (e) {
      debugPrint('Error toggling like: $e');
    }
  }

  Future<void> _toggleBookmark() async {
    final user = supabase.auth.currentUser;
    if (user == null) {
      AuthRequiredModal.show(context, actionName: _s('loginActionBookmark'));
      return;
    }

    HapticFeedback.lightImpact();
    final willBookmark = !_isBookmarked;

    setState(() {
      _isBookmarked = willBookmark;
    });

    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(
              willBookmark ? Icons.bookmark_added_rounded : Icons.bookmark_remove_rounded,
              color: Colors.white,
              size: 20,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                willBookmark ? _s('savedToBookmarks') : _s('removedFromBookmarks'),
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
              ),
            ),
          ],
        ),
        backgroundColor: willBookmark ? const Color(0xFF1E293B) : const Color(0xFF475569),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        duration: const Duration(seconds: 2),
      ),
    );

    try {
      if (willBookmark) {
        await supabase.from('blog_bookmarks').insert({
          'blog_id': _blogId,
          'user_id': user.id,
        });
      } else {
        await supabase
            .from('blog_bookmarks')
            .delete()
            .eq('blog_id', _blogId)
            .eq('user_id', user.id);
      }
    } catch (e) {
      debugPrint('Error toggling bookmark: $e');
    }
  }

  Future<void> _postComment() async {
    final user = supabase.auth.currentUser;
    if (user == null) {
      AuthRequiredModal.show(context, actionName: _s('loginActionComment'));
      return;
    }

    final content = _commentController.text.trim();
    if (content.isEmpty) return;

    HapticFeedback.lightImpact();
    setState(() => _isPostingComment = true);

    try {
      await supabase.from('blog_comments').insert({
        'blog_id': _blogId,
        'user_id': user.id,
        'content': content,
      });

      _commentController.clear();
      _commentsCount++;
      await supabase.from('blogs').update({'comments_count': _commentsCount}).eq('id', _blogId);

      await _fetchComments();
    } catch (e) {
      debugPrint('Error posting comment: $e');
    } finally {
      if (mounted) setState(() => _isPostingComment = false);
    }
  }

  Future<void> _deleteComment(String commentId) async {
    final user = supabase.auth.currentUser;
    if (user == null) return;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(_s('deleteCommentConfirm'), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        content: Text(_s('deleteCommentDesc'), style: const TextStyle(fontSize: 13)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(_s('cancel'), style: const TextStyle(color: textGrey)),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: heartRed,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: Text(_s('delete')),
          ),
        ],
      ),
    );

    if (confirmed != true) return;

    try {
      await supabase
          .from('blog_comments')
          .delete()
          .eq('id', commentId)
          .eq('user_id', user.id);

      setState(() {
        _comments.removeWhere((c) => c['id'].toString() == commentId);
        _commentsCount = math.max(0, _commentsCount - 1);
      });

      await supabase.from('blogs').update({'comments_count': _commentsCount}).eq('id', _blogId);
    } catch (e) {
      debugPrint('Error deleting comment: $e');
    }
  }

  void _shareArticle(String title) {
    HapticFeedback.lightImpact();
    Clipboard.setData(ClipboardData(text: "$title\nhttps://safiacademy.org/blogs/$_blogId"));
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
        backgroundColor: brandAccent,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  String _cleanSystemCodes(String rawText) {
    if (rawText.isEmpty) return '';

    String cleaned = rawText;
    cleaned = cleaned.replaceAll(RegExp(r'<style[^>]*>[\s\S]*?<\/style>', caseSensitive: false), '');
    cleaned = cleaned.replaceAll(RegExp(r'<script[^>]*>[\s\S]*?<\/script>', caseSensitive: false), '');
    cleaned = cleaned.replaceAll(RegExp(r'<!--[\s\S]*?-->'), '');

    cleaned = cleaned.replaceAll(RegExp(r'<h[12][^>]*>', caseSensitive: false), '\n\n## ');
    cleaned = cleaned.replaceAll(RegExp(r'<\/h[12]>', caseSensitive: false), '\n\n');
    cleaned = cleaned.replaceAll(RegExp(r'<h[3-6][^>]*>', caseSensitive: false), '\n\n### ');
    cleaned = cleaned.replaceAll(RegExp(r'<\/h[3-6]>', caseSensitive: false), '\n\n');
    cleaned = cleaned.replaceAll(RegExp(r'<(strong|b)[^>]*>', caseSensitive: false), '**');
    cleaned = cleaned.replaceAll(RegExp(r'<\/(strong|b)>', caseSensitive: false), '**');

    cleaned = cleaned.replaceAll(RegExp(r'<br\s*[\/]?>', caseSensitive: false), '\n');
    cleaned = cleaned.replaceAll(RegExp(r'<\/p>', caseSensitive: false), '\n\n');
    cleaned = cleaned.replaceAll(RegExp(r'<\/div>', caseSensitive: false), '\n');
    cleaned = cleaned.replaceAll(RegExp(r'<li[^>]*>', caseSensitive: false), '\n• ');
    cleaned = cleaned.replaceAll(RegExp(r'<\/li>', caseSensitive: false), '\n');
    cleaned = cleaned.replaceAll(RegExp(r'<blockquote[^>]*>', caseSensitive: false), '\n> ');
    cleaned = cleaned.replaceAll(RegExp(r'<\/blockquote>', caseSensitive: false), '\n\n');

    cleaned = cleaned.replaceAll(RegExp(r'<[^>]*>'), '');

    cleaned = cleaned
        .replaceAll('&nbsp;', ' ')
        .replaceAll('&amp;', '&')
        .replaceAll('&quot;', '"')
        .replaceAll('&#39;', "'")
        .replaceAll('&apos;', "'")
        .replaceAll('&lt;', '<')
        .replaceAll('&gt;', '>')
        .replaceAll('&zwnj;', '\u200C')
        .replaceAll('&rlm;', '\u200F')
        .replaceAll('&lrm;', '\u200E');

    cleaned = cleaned.replaceAll(RegExp(r'\r\n?'), '\n');
    cleaned = cleaned.replaceAll(RegExp(r'\n{3,}'), '\n\n');
    return cleaned.trim();
  }

  /// Parses raw text line-by-line into structured magazine-style Sections
  List<_ArticleSection> _parseSections(String text) {
    if (text.isEmpty) return [];

    final rawLines = text.split('\n');
    final List<_ArticleSection> sections = [];
    _ArticleSection? currentSection;
    final StringBuffer paragraphBuffer = StringBuffer();
    int fallbackIndex = 1;

    void flushParagraph() {
      final p = paragraphBuffer.toString().trim();
      paragraphBuffer.clear();
      if (p.isEmpty) return;
      final item = _SectionItem(type: _ItemType.paragraph, text: p);
      if (currentSection == null) {
        currentSection = _ArticleSection(
          number: '${fallbackIndex++}'.padLeft(2, '0'),
          heading: 'Overview',
          items: [item],
        );
        sections.add(currentSection!);
      } else {
        currentSection!.items.add(item);
      }
    }

    for (final rawLine in rawLines) {
      final trimmed = rawLine.trim();
      if (trimmed.isEmpty) {
        flushParagraph();
        continue;
      }

      // 1. Major Section Header: "# Heading", "## Heading", or "1. Heading"
      final isMajorMd = trimmed.startsWith('# ') || trimmed.startsWith('## ');
      final majorNumMatch = RegExp(r'^(\d+)[\.\)]\s+([A-Z\u0600-\u06FF].{3,})$').firstMatch(trimmed);
      if (isMajorMd || majorNumMatch != null) {
        flushParagraph();
        String num = '${fallbackIndex++}';
        String head = trimmed;
        if (isMajorMd) {
          head = trimmed.replaceFirst(RegExp(r'^#+\s*'), '').replaceAll('**', '').trim();
        } else if (majorNumMatch != null) {
          num = majorNumMatch.group(1)!;
          head = (majorNumMatch.group(2) ?? trimmed).replaceAll('**', '').trim();
        }
        currentSection = _ArticleSection(
          number: num.padLeft(2, '0'),
          heading: head,
          items: [],
        );
        sections.add(currentSection!);
        continue;
      }

      // 2. Subsection: "### Heading", "#### Heading", or "2.1 Subheading"
      final subMatch = RegExp(r'^(\d+\.\d+)\s+(.*)').firstMatch(trimmed);
      final isSubMd = trimmed.startsWith('### ') || trimmed.startsWith('#### ');
      if (subMatch != null || isSubMd) {
        flushParagraph();
        String prefix = '';
        String subHead = trimmed;
        if (subMatch != null) {
          prefix = subMatch.group(1)!;
          subHead = (subMatch.group(2) ?? '').replaceAll('**', '').trim();
        } else {
          subHead = trimmed.replaceFirst(RegExp(r'^#+\s*'), '').replaceAll('**', '').trim();
        }
        if (currentSection == null) {
          currentSection = _ArticleSection(
            number: '${fallbackIndex++}'.padLeft(2, '0'),
            heading: subHead,
            items: [],
          );
          sections.add(currentSection!);
        } else {
          currentSection!.items.add(_SectionItem(
            type: _ItemType.subheading,
            text: subHead,
            prefix: prefix,
          ));
        }
        continue;
      }

      // 3. Bullet Item: "• ...", "- ...", "* ..."
      if (trimmed.startsWith('• ') || trimmed.startsWith('- ') || trimmed.startsWith('* ')) {
        flushParagraph();
        final bulletText = trimmed.replaceFirst(RegExp(r'^[•\-\*]\s+'), '').trim();
        final item = _SectionItem(type: _ItemType.bullet, text: bulletText);
        if (currentSection == null) {
          currentSection = _ArticleSection(
            number: '${fallbackIndex++}'.padLeft(2, '0'),
            heading: 'Key Points',
            items: [item],
          );
          sections.add(currentSection!);
        } else {
          currentSection!.items.add(item);
        }
        continue;
      }

      // 4. Callout / Quote
      if (trimmed.startsWith('> ') ||
          trimmed.startsWith('Note:') ||
          trimmed.startsWith('Tip:') ||
          trimmed.startsWith('Important:')) {
        flushParagraph();
        final quoteText = trimmed.replaceFirst(RegExp(r'^>\s*'), '').trim();
        final item = _SectionItem(type: _ItemType.callout, text: quoteText);
        if (currentSection == null) {
          currentSection = _ArticleSection(number: '01', heading: 'Highlight', items: [item]);
          sections.add(currentSection!);
        } else {
          currentSection!.items.add(item);
        }
        continue;
      }

      if (paragraphBuffer.isNotEmpty) paragraphBuffer.write(' ');
      paragraphBuffer.write(trimmed);
    }

    flushParagraph();
    return sections;
  }

  int _calculateReadingTime(String text) {
    if (text.isEmpty) return 3;
    final wordCount = text.trim().split(RegExp(r'\s+')).length;
    final minutes = (wordCount / 180).ceil();
    return math.max(2, minutes);
  }

  String _formatDate(dynamic dateVal) {
    if (dateVal == null) return '';
    try {
      final dt = DateTime.parse(dateVal.toString()).toLocal();
      const months = [
        'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
        'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
      ];
      return "${dt.day} ${months[dt.month - 1]} ${dt.year}";
    } catch (_) {
      return dateVal.toString().split('T').first;
    }
  }

  String _formatRelativeTime(dynamic dateVal) {
    if (dateVal == null) return '';
    try {
      final dt = DateTime.parse(dateVal.toString()).toLocal();
      final diff = DateTime.now().difference(dt);

      if (diff.inMinutes < 2) {
        return _s('timeJustNow');
      } else if (diff.inMinutes < 60) {
        return _s('timeMinutesAgo', params: {'n': '${diff.inMinutes}'});
      } else if (diff.inHours < 24) {
        return _s('timeHoursAgo', params: {'n': '${diff.inHours}'});
      } else {
        return _s('timeDaysAgo', params: {'n': '${diff.inDays}'});
      }
    } catch (_) {
      return '';
    }
  }

  @override
  Widget build(BuildContext context) {
    final rawTitle = (widget.blog['title'] ?? _s('untitled')).toString().trim();
    final rawSummary = (widget.blog['summary'] ?? widget.blog['description'] ?? '').toString().trim();
    final author = (widget.blog['author_name'] ?? widget.blog['author'] ?? _s('authorDefault')).toString().trim();
    final category = (widget.blog['category'] ?? _s('general')).toString().trim();
    final coverImage = widget.blog['cover_image'] ?? widget.blog['image_url'];
    final createdAt = _formatDate(widget.blog['created_at']);

    final cleanedContent = _cachedCleanedContent;
    final rawSections = _cachedSections;
    final readingTime = _cachedReadingTime;

    // Active (Original vs Translated)
    final displayTitle = _isTranslated && _translatedTitle.isNotEmpty ? _translatedTitle : rawTitle;
    final displaySummary = _isTranslated && _translatedSummary.isNotEmpty ? _translatedSummary : rawSummary;
    final displaySections = _isTranslated && _translatedSections.isNotEmpty ? _translatedSections : rawSections;

    final screenWidth = MediaQuery.of(context).size.width;
    final isTabletOrDesktop = screenWidth >= 700;
    final horizontalPadding = isTabletOrDesktop ? 32.0 : 16.0;

    return Scaffold(
      backgroundColor: backgroundLight,
      body: Stack(
        children: [
          // CustomScrollView with pinned SliverAppBar prevents any overlap on scroll
          CustomScrollView(
            controller: _scrollController,
            physics: const BouncingScrollPhysics(),
            slivers: [
              // 1. PINNED SLIVER APP BAR (Collapses cleanly to solid header)
              SliverAppBar(
                expandedHeight: 280.0,
                pinned: true,
                stretch: true,
                elevation: 0.5,
                backgroundColor: surfaceWhite,
                scrolledUnderElevation: 2,
                leading: Container(
                  margin: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.4),
                    shape: BoxShape.circle,
                  ),
                  child: IconButton(
                    icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white, size: 18),
                    tooltip: 'Back',
                    onPressed: () => Navigator.of(context).maybePop(),
                  ),
                ),
                actions: [
                  // Google Translate Button in AppBar
                  Container(
                    margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
                    decoration: BoxDecoration(
                      color: _isTranslated ? brandPrimary : Colors.black.withValues(alpha: 0.4),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(20),
                      onTap: _isTranslating ? null : _toggleTranslation,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (_isTranslating)
                              const SizedBox(
                                width: 14,
                                height: 14,
                                child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                              )
                            else
                              Icon(
                                _isTranslated ? Icons.translate_rounded : Icons.g_translate_rounded,
                                color: Colors.white,
                                size: 17,
                              ),
                            const SizedBox(width: 5),
                            Text(
                              _isTranslated ? _s('showOriginal') : _s('translateTo', params: {'lang': _currentLangName}),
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
                  ),

                  // Bookmark Button
                  Container(
                    margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.4),
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(
                      icon: Icon(
                        _isBookmarked ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
                        color: _isBookmarked ? const Color(0xFFFBBF24) : Colors.white,
                        size: 20,
                      ),
                      tooltip: _s('saveArticle'),
                      onPressed: _toggleBookmark,
                    ),
                  ),

                  // Share Button
                  Container(
                    margin: const EdgeInsets.only(top: 8, bottom: 8, left: 4, right: 12),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.4),
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(
                      icon: const Icon(Icons.share_rounded, color: Colors.white, size: 19),
                      tooltip: _s('share'),
                      onPressed: () => _shareArticle(displayTitle),
                    ),
                  ),
                ],
                flexibleSpace: FlexibleSpaceBar(
                  stretchModes: const [
                    StretchMode.zoomBackground,
                    StretchMode.blurBackground,
                  ],
                  background: Stack(
                    fit: StackFit.expand,
                    children: [
                      if (coverImage != null && coverImage.toString().trim().isNotEmpty)
                        FastCachedImage(
                          imageUrl: coverImage.toString(),
                          width: double.infinity,
                          height: 280,
                          fit: BoxFit.cover,
                          memCacheWidth: 800,
                          errorWidget: _buildFallbackBanner(category),
                        )
                      else
                        _buildFallbackBanner(category),

                      // Gradient Scrim
                      DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              Colors.black.withValues(alpha: 0.65),
                              Colors.transparent,
                              Colors.black.withValues(alpha: 0.4),
                            ],
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            stops: const [0.0, 0.4, 1.0],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // 2. ARTICLE BODY CONTENT
              SliverToBoxAdapter(
                child: Center(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(maxWidth: isTabletOrDesktop ? 1200 : 860),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: horizontalPadding,
                        vertical: 24,
                      ),
                      child: isTabletOrDesktop
                          // TABLET / IPAD DUAL-COLUMN MAGAZINE LAYOUT
                          ? Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Left Sidebar (Highlights, Author, Controls, Actions, Publisher)
                                SizedBox(
                                  width: 340,
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Wrap(
                                        spacing: 8,
                                        runSpacing: 8,
                                        crossAxisAlignment: WrapCrossAlignment.center,
                                        children: [
                                          _buildCategoryBadge(category),
                                          _buildReadingTimeBadge(readingTime),
                                        ],
                                      ),
                                      const SizedBox(height: 12),
                                      _buildFontSizeControls(),
                                      const SizedBox(height: 16),
                                      _buildAuthorCard(author, createdAt, _viewsCount),
                                      const SizedBox(height: 16),
                                      if (displaySummary.isNotEmpty && displaySummary != displayTitle) ...[
                                        _buildSummaryCard(displaySummary),
                                        const SizedBox(height: 16),
                                      ],
                                      _buildInteractiveActionBar(displayTitle),
                                      const SizedBox(height: 20),
                                      _buildPublisherCard(),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 32),

                                // Main Reading & Discussion Area
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      if (_isTranslated)
                                        Container(
                                          margin: const EdgeInsets.only(bottom: 12),
                                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                                          decoration: BoxDecoration(
                                            color: brandPrimary.withValues(alpha: 0.1),
                                            borderRadius: BorderRadius.circular(10),
                                            border: Border.all(color: brandPrimary.withValues(alpha: 0.3)),
                                          ),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              const Icon(Icons.check_circle_rounded, size: 12, color: brandPrimary),
                                              const SizedBox(width: 4),
                                              Text(
                                                _s('translatedByGoogle'),
                                                style: const TextStyle(
                                                  color: brandPrimary,
                                                  fontSize: 11,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      SelectableText(
                                        displayTitle,
                                        style: TextStyle(
                                          color: textDark,
                                          fontSize: (26 * _fontScale).clamp(20.0, 36.0),
                                          fontWeight: FontWeight.w900,
                                          height: 1.35,
                                          letterSpacing: -0.4,
                                        ),
                                      ),
                                      const SizedBox(height: 20),
                                      const Divider(height: 1, thickness: 1.2, color: cardBorder),
                                      const SizedBox(height: 20),
                                      if (displaySections.isNotEmpty)
                                        ...displaySections.map((sec) => _buildSectionCard(sec))
                                      else if (cleanedContent.isNotEmpty)
                                        _buildSimpleContentCard(cleanedContent)
                                      else
                                        _buildEmptyContentPlaceholder(),
                                      const SizedBox(height: 32),
                                      _buildCommentsSection(),
                                      const SizedBox(height: 48),
                                    ],
                                  ),
                                ),
                              ],
                            )
                          // MOBILE PHONE SINGLE-COLUMN STREAMLINED LAYOUT
                          : Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // WRAP LAYOUT (Prevents Right-Overflow Error on all screen sizes)
                                Wrap(
                                  spacing: 8,
                                  runSpacing: 8,
                                  crossAxisAlignment: WrapCrossAlignment.center,
                                  children: [
                                    _buildCategoryBadge(category),
                                    _buildReadingTimeBadge(readingTime),
                                    if (_isTranslated)
                                      Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                                        decoration: BoxDecoration(
                                          color: brandPrimary.withValues(alpha: 0.1),
                                          borderRadius: BorderRadius.circular(10),
                                          border: Border.all(color: brandPrimary.withValues(alpha: 0.3)),
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            const Icon(Icons.check_circle_rounded, size: 12, color: brandPrimary),
                                            const SizedBox(width: 4),
                                            Text(
                                              _s('translatedByGoogle'),
                                              style: const TextStyle(
                                                color: brandPrimary,
                                                fontSize: 11,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    _buildFontSizeControls(),
                                  ],
                                ),
                                const SizedBox(height: 18),

                                // Main Article Title
                                SelectableText(
                                  displayTitle,
                                  style: TextStyle(
                                    color: textDark,
                                    fontSize: (22 * _fontScale).clamp(18.0, 32.0),
                                    fontWeight: FontWeight.w900,
                                    height: 1.4,
                                    letterSpacing: -0.3,
                                  ),
                                ),
                                const SizedBox(height: 18),

                                // Author & Publication Meta
                                _buildAuthorCard(author, createdAt, _viewsCount),
                                const SizedBox(height: 24),

                                // Key Highlights Box
                                if (displaySummary.isNotEmpty && displaySummary != displayTitle) ...[
                                  _buildSummaryCard(displaySummary),
                                  const SizedBox(height: 24),
                                ],

                                const Divider(height: 28, thickness: 1.2, color: cardBorder),

                                // 3. MAGAZINE-STYLE STRUCTURED SECTION CARDS
                                if (displaySections.isNotEmpty)
                                  ...displaySections.map((sec) => _buildSectionCard(sec))
                                else if (cleanedContent.isNotEmpty)
                                  _buildSimpleContentCard(cleanedContent)
                                else
                                  _buildEmptyContentPlaceholder(),

                                const SizedBox(height: 32),

                                // Action Bar: Likes, Comments, Share
                                _buildInteractiveActionBar(displayTitle),
                                const SizedBox(height: 36),

                                // Comments Section
                                _buildCommentsSection(),
                                const SizedBox(height: 36),

                                // Publisher Card
                                _buildPublisherCard(),
                                const SizedBox(height: 48),
                              ],
                            ),
                    ),
                  ),
                ),
              ),
            ],
          ),

          // Pinned Top Reading Progress Bar (updates without rebuilding article)
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: SafeArea(
              bottom: false,
              child: SizedBox(
                height: 3.5,
                child: ValueListenableBuilder<double>(
                  valueListenable: _readingProgressNotifier,
                  builder: (_, progress, _) => LinearProgressIndicator(
                    value: progress,
                    backgroundColor: Colors.transparent,
                    valueColor: const AlwaysStoppedAnimation<Color>(brandAccent),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFallbackBanner(String category) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF4F46E5), brandPrimary],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.article_rounded, size: 64, color: Colors.white.withValues(alpha: 0.4)),
            const SizedBox(height: 8),
            Text(
              category,
              style: TextStyle(color: Colors.white.withValues(alpha: 0.8), fontSize: 14, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryBadge(String category) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5.5),
      decoration: BoxDecoration(
        color: brandPrimary.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: brandPrimary.withValues(alpha: 0.25), width: 1.2),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.local_offer_rounded, size: 12, color: brandPrimary),
          const SizedBox(width: 5),
          Text(
            category,
            style: const TextStyle(color: brandPrimary, fontSize: 11.5, fontWeight: FontWeight.w800),
          ),
        ],
      ),
    );
  }

  Widget _buildReadingTimeBadge(int minutes) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5.5),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F5F9),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: cardBorder, width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.timer_outlined, size: 13, color: textGrey),
          const SizedBox(width: 4),
          Text(
            "$minutes ${_s('readingTime')}",
            style: const TextStyle(color: textGrey, fontSize: 11, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }

  Widget _buildFontSizeControls() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: surfaceWhite,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: cardBorder, width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            icon: const Icon(Icons.text_decrease_rounded, size: 16, color: textGrey),
            tooltip: 'A-',
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(minWidth: 26, minHeight: 26),
            onPressed: () {
              if (_fontScale > 0.85) setState(() => _fontScale -= 0.1);
            },
          ),
          Text(
            "${(_fontScale * 100).toInt()}%",
            style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: textGrey),
          ),
          IconButton(
            icon: const Icon(Icons.text_increase_rounded, size: 16, color: textGrey),
            tooltip: 'A+',
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(minWidth: 26, minHeight: 26),
            onPressed: () {
              if (_fontScale < 1.45) setState(() => _fontScale += 0.1);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildAuthorCard(String author, String date, int views) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: surfaceWhite,
        borderRadius: BorderRadius.circular(18),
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
          CircleAvatar(
            radius: 20,
            backgroundColor: brandPrimary.withValues(alpha: 0.15),
            child: Text(
              author.isNotEmpty ? author[0].toUpperCase() : 'S',
              style: const TextStyle(color: brandPrimary, fontSize: 16, fontWeight: FontWeight.w900),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        author,
                        style: const TextStyle(color: textDark, fontSize: 13.5, fontWeight: FontWeight.w800),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: 4),
                    const Icon(Icons.verified_rounded, size: 15, color: Color(0xFF38BDF8)),
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  _s('academicBoard'),
                  style: TextStyle(color: textGrey.withValues(alpha: 0.9), fontSize: 10.5, fontWeight: FontWeight.w500),
                ),
              ],
            ),
          ),
          if (date.isNotEmpty) ...[
            Container(height: 26, width: 1, color: cardBorder, margin: const EdgeInsets.symmetric(horizontal: 8)),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.calendar_month_outlined, size: 12, color: textGrey),
                    const SizedBox(width: 4),
                    Text(date, style: const TextStyle(color: textGrey, fontSize: 11, fontWeight: FontWeight.w600)),
                  ],
                ),
                const SizedBox(height: 2),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.visibility_outlined, size: 11, color: textGrey),
                    const SizedBox(width: 4),
                    Text("$views ${_s('views')}", style: const TextStyle(color: textGrey, fontSize: 10.5, fontWeight: FontWeight.w500)),
                  ],
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildSummaryCard(String summary) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFFEEF2FF),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFC7D2FE), width: 1.2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.lightbulb_rounded, color: brandAccent, size: 20),
              const SizedBox(width: 8),
              Text(
                _s('keyHighlights'),
                style: const TextStyle(color: brandAccent, fontWeight: FontWeight.w900, fontSize: 13.5),
              ),
            ],
          ),
          const SizedBox(height: 10),
          SelectableText(
            summary,
            style: TextStyle(
              color: textDark.withValues(alpha: 0.9),
              fontSize: (14 * _fontScale).clamp(12.0, 20.0),
              height: 1.7,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  /// LUXURY SECTION CARD (Groups section heading, subsections, bullets, and paragraphs into a distinct visual card)
  Widget _buildSectionCard(_ArticleSection sec) {
    return Container(
      margin: const EdgeInsets.only(bottom: 22),
      decoration: BoxDecoration(
        color: surfaceWhite,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: cardBorder, width: 1.2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.025),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section Header Banner with Number Pill
          if (sec.heading.isNotEmpty)
            Container(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 14),
              decoration: BoxDecoration(
                color: const Color(0xFFF8FAFC),
                borderRadius: const BorderRadius.vertical(top: Radius.circular(22)),
                border: Border(bottom: BorderSide(color: cardBorder, width: 1)),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [brandPrimary, brandAccent],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: [
                        BoxShadow(
                          color: brandPrimary.withValues(alpha: 0.25),
                          blurRadius: 6,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Text(
                      sec.number,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w900,
                        fontSize: 12,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: SelectableText(
                      sec.heading,
                      style: TextStyle(
                        color: textDark,
                        fontSize: (17.5 * _fontScale).clamp(15.0, 26.0),
                        fontWeight: FontWeight.w900,
                        height: 1.35,
                      ),
                    ),
                  ),
                ],
              ),
            ),

          // Section Content (Subsections, Bullets, Paragraphs)
          Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: sec.items.map((item) => _buildSectionItem(item)).toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionItem(_SectionItem item) {
    switch (item.type) {
      case _ItemType.subheading:
        return Container(
          margin: const EdgeInsets.only(top: 14, bottom: 10),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: const Color(0xFFF1F5F9),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: cardBorder, width: 1),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              if (item.prefix.isNotEmpty) ...[
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                  decoration: BoxDecoration(
                    color: brandAccent.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    item.prefix,
                    style: const TextStyle(
                      color: brandAccent,
                      fontWeight: FontWeight.bold,
                      fontSize: 11,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
              ] else ...[
                Container(
                  width: 5,
                  height: 14,
                  decoration: BoxDecoration(
                    color: brandAccent,
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
                const SizedBox(width: 8),
              ],
              Expanded(
                child: SelectableText(
                  item.text,
                  style: TextStyle(
                    color: textDark,
                    fontSize: (15 * _fontScale).clamp(13.0, 22.0),
                    fontWeight: FontWeight.w800,
                    height: 1.35,
                  ),
                ),
              ),
            ],
          ),
        );

      case _ItemType.bullet:
        return Container(
          margin: const EdgeInsets.only(bottom: 10),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            color: surfaceWhite,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: cardBorder, width: 1.2),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.015),
                blurRadius: 6,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                margin: const EdgeInsets.only(top: 2),
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [brandPrimary, brandAccent],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.check_rounded,
                  size: 11,
                  color: Colors.white,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: SelectableText(
                  item.text,
                  style: TextStyle(
                    color: textDark,
                    fontSize: (14.5 * _fontScale).clamp(12.5, 20.0),
                    height: 1.65,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        );

      case _ItemType.callout:
        return Container(
          width: double.infinity,
          margin: const EdgeInsets.symmetric(vertical: 12),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFFEEF2FF),
            borderRadius: BorderRadius.circular(16),
            border: Border(
              left: BorderSide(color: brandPrimary, width: 4.5),
              top: BorderSide(color: const Color(0xFFC7D2FE), width: 1),
              right: BorderSide(color: const Color(0xFFC7D2FE), width: 1),
              bottom: BorderSide(color: const Color(0xFFC7D2FE), width: 1),
            ),
            boxShadow: [
              BoxShadow(
                color: brandPrimary.withValues(alpha: 0.04),
                blurRadius: 8,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: brandPrimary.withValues(alpha: 0.15),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.format_quote_rounded, color: brandPrimary, size: 20),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: SelectableText(
                  item.text,
                  style: TextStyle(
                    color: textDark,
                    fontSize: (14.5 * _fontScale).clamp(12.5, 20.0),
                    fontStyle: FontStyle.italic,
                    height: 1.7,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        );

      case _ItemType.paragraph:
        return Container(
          width: double.infinity,
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            color: const Color(0xFFF8FAFC),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: cardBorder, width: 1.1),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.015),
                blurRadius: 6,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: SelectableText(
            item.text,
            style: TextStyle(
              color: textDark,
              fontSize: (15 * _fontScale).clamp(13.0, 22.0),
              height: 1.85,
              letterSpacing: 0.15,
              fontWeight: FontWeight.w500,
            ),
          ),
        );
    }
  }

  Widget _buildSimpleContentCard(String text) {
    final paragraphs = text.split('\n\n').where((p) => p.trim().isNotEmpty).toList();
    if (paragraphs.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: paragraphs.map((p) {
        final trimmed = p.trim();
        final isShortTitle = (trimmed.length < 60 && !trimmed.endsWith('.')) || trimmed.startsWith('#');
        if (isShortTitle) {
          final cleanTitle = trimmed.replaceFirst(RegExp(r'^#+\s*'), '');
          return Container(
            margin: const EdgeInsets.only(top: 16, bottom: 10),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [brandPrimary.withValues(alpha: 0.08), surfaceWhite],
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              ),
              borderRadius: BorderRadius.circular(14),
              border: Border(
                left: const BorderSide(color: brandPrimary, width: 4),
                top: const BorderSide(color: cardBorder, width: 1),
                right: const BorderSide(color: cardBorder, width: 1),
                bottom: const BorderSide(color: cardBorder, width: 1),
              ),
            ),
            child: SelectableText(
              cleanTitle,
              style: TextStyle(
                color: textDark,
                fontSize: (16.5 * _fontScale).clamp(14.0, 24.0),
                fontWeight: FontWeight.w900,
              ),
            ),
          );
        }

        return Container(
          width: double.infinity,
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            color: surfaceWhite,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: cardBorder, width: 1.2),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.02),
                blurRadius: 8,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: SelectableText(
            trimmed,
            style: TextStyle(
              color: textDark,
              fontSize: (15 * _fontScale).clamp(13.0, 22.0),
              height: 1.85,
              letterSpacing: 0.15,
              fontWeight: FontWeight.w500,
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildInteractiveActionBar(String title) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: surfaceWhite,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: cardBorder, width: 1.2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Like Button
          Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: _toggleLike,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                child: Row(
                  children: [
                    Icon(
                      _isLiked ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                      color: _isLiked ? heartRed : textGrey,
                      size: 22,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      "$_likesCount ${_s('likes')}",
                      style: TextStyle(
                        color: _isLiked ? heartRed : textDark,
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Bookmark Button
          Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: _toggleBookmark,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                child: Row(
                  children: [
                    Icon(
                      _isBookmarked ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
                      color: _isBookmarked ? const Color(0xFFFBBF24) : textGrey,
                      size: 21,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      _s('saveArticle'),
                      style: TextStyle(
                        color: _isBookmarked ? const Color(0xFFD97706) : textDark,
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Share Button
          Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: () => _shareArticle(title),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                child: Row(
                  children: [
                    const Icon(Icons.share_outlined, color: brandPrimary, size: 20),
                    const SizedBox(width: 6),
                    Text(
                      _s('share'),
                      style: const TextStyle(
                        color: brandPrimary,
                        fontSize: 13,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCommentsSection() {
    final currentUser = supabase.auth.currentUser;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: surfaceWhite,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: cardBorder, width: 1.2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 14,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.chat_bubble_outline_rounded, color: brandPrimary, size: 22),
              const SizedBox(width: 8),
              Text(
                _s('commentsTitle'),
                style: const TextStyle(color: textDark, fontSize: 16, fontWeight: FontWeight.w900),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: brandPrimary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  "$_commentsCount",
                  style: const TextStyle(color: brandPrimary, fontSize: 12, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),

          // Comment Input Box
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: backgroundLight,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: cardBorder, width: 1),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                TextField(
                  controller: _commentController,
                  maxLines: 3,
                  minLines: 2,
                  style: const TextStyle(color: textDark, fontSize: 13.5),
                  decoration: InputDecoration(
                    hintText: _s('writeComment'),
                    hintStyle: const TextStyle(color: textGrey, fontSize: 13),
                    border: InputBorder.none,
                    isDense: true,
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    ElevatedButton.icon(
                      onPressed: _isPostingComment ? null : _postComment,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: brandPrimary,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      ),
                      icon: _isPostingComment
                          ? const SizedBox(
                              width: 14,
                              height: 14,
                              child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                            )
                          : const Icon(Icons.send_rounded, size: 14),
                      label: Text(
                        _isPostingComment ? _s('sending') : _s('postComment'),
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12.5),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Comments List
          if (_isLoadingComments)
            const Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: CircularProgressIndicator(color: brandPrimary),
              ),
            )
          else if (_comments.isEmpty)
            Container(
              padding: const EdgeInsets.symmetric(vertical: 24),
              alignment: Alignment.center,
              child: Column(
                children: [
                  Icon(Icons.forum_outlined, size: 40, color: textGrey.withValues(alpha: 0.5)),
                  const SizedBox(height: 10),
                  Text(
                    _s('noComments'),
                    style: const TextStyle(color: textGrey, fontSize: 13),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            )
          else
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _comments.length,
              separatorBuilder: (ctx, i) => const Divider(height: 20, color: cardBorder),
              itemBuilder: (ctx, i) {
                final comment = _comments[i];
                final commentId = comment['id']?.toString() ?? '';
                final commentUser = comment['profiles'] as Map<String, dynamic>?;
                final commentUserId = comment['user_id']?.toString();
                final firstName = commentUser?['first_name']?.toString() ?? '';
                final lastName = commentUser?['last_name']?.toString() ?? '';
                final role = commentUser?['role']?.toString();
                final avatarUrl = commentUser?['avatar_url']?.toString();
                final commentContent = (comment['content'] ?? '').toString();
                final timeAgo = _formatRelativeTime(comment['created_at']);

                final fullName = "$firstName $lastName".trim();
                final displayName = fullName.isNotEmpty ? fullName : _s('anonymousUser');
                final isMyComment = currentUser != null && currentUser.id == commentUserId;

                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CircleAvatar(
                      radius: 17,
                      backgroundColor: brandPrimary.withValues(alpha: 0.12),
                      backgroundImage: (avatarUrl != null && avatarUrl.isNotEmpty)
                          ? NetworkImage(avatarUrl)
                          : null,
                      child: (avatarUrl == null || avatarUrl.isEmpty)
                          ? Text(
                              displayName.isNotEmpty ? displayName[0].toUpperCase() : 'U',
                              style: const TextStyle(color: brandPrimary, fontSize: 13, fontWeight: FontWeight.bold),
                            )
                          : null,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                displayName,
                                style: const TextStyle(color: textDark, fontSize: 13.5, fontWeight: FontWeight.w800),
                              ),
                              if (role == 'instructor' || role == 'admin') ...[
                                const SizedBox(width: 6),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1.5),
                                  decoration: BoxDecoration(
                                    color: brandAccent.withValues(alpha: 0.12),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Text(
                                    _s('instructorBadge'),
                                    style: const TextStyle(color: brandAccent, fontSize: 9.5, fontWeight: FontWeight.bold),
                                  ),
                                ),
                              ],
                              const Spacer(),
                              Text(timeAgo, style: const TextStyle(color: textGrey, fontSize: 11)),
                              if (isMyComment) ...[
                                const SizedBox(width: 4),
                                IconButton(
                                  icon: const Icon(Icons.delete_outline_rounded, size: 16, color: heartRed),
                                  padding: EdgeInsets.zero,
                                  constraints: const BoxConstraints(minWidth: 24, minHeight: 24),
                                  onPressed: () => _deleteComment(commentId),
                                ),
                              ],
                            ],
                          ),
                          const SizedBox(height: 6),
                          SelectableText(
                            commentContent,
                            style: const TextStyle(color: textBody, fontSize: 13, height: 1.6),
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              },
            ),
        ],
      ),
    );
  }

  Widget _buildPublisherCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [surfaceWhite, const Color(0xFFF1F5F9).withValues(alpha: 0.6)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: cardBorder, width: 1.2),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: brandPrimary.withValues(alpha: 0.1), shape: BoxShape.circle),
            child: const Icon(Icons.school_rounded, color: brandPrimary, size: 30),
          ),
          const SizedBox(height: 12),
          Text(
            _s('aboutPublisher'),
            style: const TextStyle(color: textDark, fontSize: 15.5, fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 6),
          Text(
            _s('aboutPublisherDesc'),
            style: TextStyle(color: textGrey.withValues(alpha: 0.9), fontSize: 12, fontWeight: FontWeight.w500),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 18),
          OutlinedButton.icon(
            onPressed: () => Navigator.of(context).maybePop(),
            style: OutlinedButton.styleFrom(
              foregroundColor: brandPrimary,
              side: const BorderSide(color: brandPrimary, width: 1.4),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            ),
            icon: const Icon(Icons.arrow_back_rounded, size: 16),
            label: Text(
              _s('exploreMore'),
              style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 12.5),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyContentPlaceholder() {
    return Container(
      padding: const EdgeInsets.all(32),
      alignment: Alignment.center,
      child: Column(
        children: [
          const Icon(Icons.notes_rounded, size: 40, color: textGrey),
          const SizedBox(height: 10),
          Text(_s('contentComingSoon'), style: const TextStyle(color: textGrey, fontSize: 13)),
        ],
      ),
    );
  }
}

enum _ItemType { subheading, paragraph, bullet, callout }

class _SectionItem {
  final _ItemType type;
  final String text;
  final String prefix;

  _SectionItem({required this.type, required this.text, this.prefix = ''});
}

class _ArticleSection {
  final String number;
  final String heading;
  final List<_SectionItem> items;

  _ArticleSection({required this.number, required this.heading, required this.items});
}
