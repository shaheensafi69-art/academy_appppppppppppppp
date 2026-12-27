import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../core/services/language_service.dart';
import '../../../core/widgets/fast_cached_image.dart';
import '../../../core/widgets/unity_ad_banner_widget.dart';
import 'blog_detail_screen.dart';

/// Dictionary for 19 supported languages in Safi Academy
/// Ensures English is 100% in English, Persian in Persian, Pashto in Pashto, Arabic in Arabic, etc.
class _BlogStrings {
  static String get(
    String key,
    String langCode, {
    Map<String, String>? params,
  }) {
    final Map<String, Map<String, String>> dict = {
      'en': {
        'blogsTitle': 'Articles & Research',
        'publishedArticles': 'articles published',
        'searchHint': 'Search articles, tutorials, or guides...',
        'all': 'All',
        'refresh': 'Refresh',
        'noArticlesFound': 'No articles found',
        'noArticlesDesc':
            'No articles match your search query or selected filter.',
        'viewAll': 'View All Articles',
        'minRead': 'min read',
        'untitled': 'Untitled Article',
        'general': 'General',
        'authorDefault': 'Safi Academy',
      },
      'fa': {
        'blogsTitle': 'مقالات و پژوهش‌ها',
        'publishedArticles': 'مقاله تخصصی و پژوهشی',
        'searchHint': 'جستجو در مقالات، آموزش‌ها و اخبار...',
        'all': 'همه',
        'refresh': 'تازه‌سازی',
        'noArticlesFound': 'مقاله‌ای یافت نشد',
        'noArticlesDesc': 'مقاله‌ای مطابق با فیلتر یا واژه جستجوشده یافت نشد.',
        'viewAll': 'مشاهده تمام مقالات',
        'minRead': 'دقیقه مطالعه',
        'untitled': 'بدون عنوان',
        'general': 'عمومی',
        'authorDefault': 'سافی آکادمی',
      },
      'ps': {
        'blogsTitle': 'مقالې او څیړنې',
        'publishedArticles': 'خپرې شوې مقالې',
        'searchHint': 'په مقالو، ښوونو او لارښودونو کې لټون...',
        'all': 'ټول',
        'refresh': 'تازه کول',
        'noArticlesFound': 'هیڅ مقاله ونه موندل شوه',
        'noArticlesDesc':
            'د پلټل شوې کلمې یا ټاکل شوي فلټر مطابق مقاله ونه موندل شوه.',
        'viewAll': 'ټولې مقالې کتل',
        'minRead': 'دقیقې لوستل',
        'untitled': 'بې سرلیکه',
        'general': 'عمومي',
        'authorDefault': 'صافي اکاډمي',
      },
      'ar': {
        'blogsTitle': 'المقالات والبحوث',
        'publishedArticles': 'مقالة منشورة',
        'searchHint': 'البحث في المقالات والشروحات والأخبار...',
        'all': 'الكل',
        'refresh': 'تحديث',
        'noArticlesFound': 'لم يتم العثور على مقالات',
        'noArticlesDesc': 'لا توجد مقالات تطابق بحثك أو التصنيف المحدد.',
        'viewAll': 'عرض جميع المقالات',
        'minRead': 'دقائق للقراءة',
        'untitled': 'بدون عنوان',
        'general': 'عام',
        'authorDefault': 'أكاديمية صافي',
      },
      'ru': {
        'blogsTitle': 'Статьи и исследования',
        'publishedArticles': 'опубликованных статей',
        'searchHint': 'Поиск статей, уроков или руководств...',
        'all': 'Все',
        'refresh': 'Обновить',
        'noArticlesFound': 'Статьи не найдены',
        'noArticlesDesc': 'Нет статей, соответствующих вашему запросу.',
        'viewAll': 'Показать все статьи',
        'minRead': 'мин чтения',
        'untitled': 'Без названия',
        'general': 'Общие',
        'authorDefault': 'Академия Сафи',
      },
      'tr': {
        'blogsTitle': 'Makaleler ve Araştırmalar',
        'publishedArticles': 'yayınlanan makale',
        'searchHint': 'Makalelerde, eğitimlerde veya rehberlerde ara...',
        'all': 'Tümü',
        'refresh': 'Yenile',
        'noArticlesFound': 'Makale bulunamadı',
        'noArticlesDesc': 'Aramanızla eşleşen makale bulunamadı.',
        'viewAll': 'Tüm Makaleleri Gör',
        'minRead': 'dk okuma',
        'untitled': 'Başlıksız Makale',
        'general': 'Genel',
        'authorDefault': 'Safi Akademi',
      },
      'de': {
        'blogsTitle': 'Artikel & Forschung',
        'publishedArticles': 'veröffentlichte Artikel',
        'searchHint': 'Artikel, Tutorials oder Anleitungen durchsuchen...',
        'all': 'Alle',
        'refresh': 'Aktualisieren',
        'noArticlesFound': 'Keine Artikel gefunden',
        'noArticlesDesc': 'Keine Artikel entsprechen Ihren Suchkriterien.',
        'viewAll': 'Alle Artikel anzeigen',
        'minRead': 'Min. Lesezeit',
        'untitled': 'Ohne Titel',
        'general': 'Allgemein',
        'authorDefault': 'Safi Akademie',
      },
      'fr': {
        'blogsTitle': 'Articles et Recherches',
        'publishedArticles': 'articles publiés',
        'searchHint': 'Rechercher des articles, tutoriels ou guides...',
        'all': 'Tous',
        'refresh': 'Actualiser',
        'noArticlesFound': 'Aucun article trouvé',
        'noArticlesDesc': 'Aucun article ne correspond à votre recherche.',
        'viewAll': 'Voir tous les articles',
        'minRead': 'min de lecture',
        'untitled': 'Article sans titre',
        'general': 'Général',
        'authorDefault': 'Académie Safi',
      },
      'es': {
        'blogsTitle': 'Artículos e Investigaciones',
        'publishedArticles': 'artículos publicados',
        'searchHint': 'Buscar artículos, tutoriales o guías...',
        'all': 'Todos',
        'refresh': 'Actualizar',
        'noArticlesFound': 'No se encontraron artículos',
        'noArticlesDesc': 'Ningún artículo coincide con tu búsqueda.',
        'viewAll': 'Ver todos los artículos',
        'minRead': 'min de lectura',
        'untitled': 'Artículo sin título',
        'general': 'General',
        'authorDefault': 'Academia Safi',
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

/// Safi Academy Blogs List Screen
/// Fully responsive, high-performance, disk & memory cached images,
/// custom animated shimmer skeleton loader, and 19-language support.
class BlogsScreen extends StatefulWidget {
  const BlogsScreen({super.key});

  @override
  State<BlogsScreen> createState() => _BlogsScreenState();
}

class _BlogsScreenState extends State<BlogsScreen> {
  final supabase = Supabase.instance.client;
  final TextEditingController _searchController = TextEditingController();

  bool _isLoading = true;
  List<Map<String, dynamic>> _allBlogs = [];
  List<Map<String, dynamic>> _filteredBlogs = [];
  String _searchQuery = '';
  String _selectedCategory = 'All';
  List<String> _categories = ['All'];

  // Branded Modern Palette
  static const Color brandPrimary = Color(0xFF6C5CE7);
  static const Color brandSecondary = Color(0xFF6366F1);
  static const Color cardSurface = Color(0xFFFFFFFF);
  static const Color surfaceWhite = Color(0xFFF8F9FE);
  static const Color textDark = Color(0xFF0F172A);
  static const Color textBody = Color(0xFF334155);
  static const Color textGrey = Color(0xFF64748B);
  static const Color cardBorder = Color(0xFFE2E8F0);
  static const Color accentHeart = Color(0xFFEF4444);

  String get _currentLangCode => LanguageService.instance.currentLanguage.code;

  String _s(String key, {Map<String, String>? params}) =>
      _BlogStrings.get(key, _currentLangCode, params: params);

  @override
  void initState() {
    super.initState();
    _fetchBlogs();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _fetchBlogs() async {
    try {
      final response = await supabase
          .from('blogs')
          .select('*')
          .eq('is_published', true)
          .order('created_at', ascending: false);

      final List<Map<String, dynamic>> blogs = List<Map<String, dynamic>>.from(
        response,
      );

      final catSet = <String>{'All'};
      for (final b in blogs) {
        final cat = b['category']?.toString().trim();
        if (cat != null && cat.isNotEmpty) {
          catSet.add(cat);
        }
      }

      if (mounted) {
        setState(() {
          _allBlogs = blogs;
          _categories = catSet.toList();
          _applyFilter();
          _isLoading = false;
        });
      }
    } catch (e) {
      debugPrint('Error fetching blogs: $e');
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  void _applyFilter() {
    final query = _searchQuery.trim().toLowerCase();
    setState(() {
      _filteredBlogs = _allBlogs.where((b) {
        final title = (b['title'] ?? '').toString().toLowerCase();
        final content = (b['content'] ?? '').toString().toLowerCase();
        final summary = (b['summary'] ?? b['description'] ?? '')
            .toString()
            .toLowerCase();
        final category = (b['category'] ?? '').toString();

        final matchesSearch =
            query.isEmpty ||
            title.contains(query) ||
            summary.contains(query) ||
            content.contains(query);

        final matchesCategory =
            _selectedCategory == 'All' || category == _selectedCategory;

        return matchesSearch && matchesCategory;
      }).toList();
    });
  }

  int _countForCategory(String cat) {
    if (cat == 'All') return _allBlogs.length;
    return _allBlogs
        .where((b) => (b['category'] ?? '').toString() == cat)
        .length;
  }

  int _calculateReadingTime(String? content) {
    if (content == null || content.isEmpty) return 3;
    final words = content.trim().split(RegExp(r'\s+')).length;
    return math.max(2, (words / 170).ceil());
  }

  String _formatDate(dynamic dateVal) {
    if (dateVal == null) return '';
    try {
      final dt = DateTime.parse(dateVal.toString()).toLocal();
      const months = [
        'Jan',
        'Feb',
        'Mar',
        'Apr',
        'May',
        'Jun',
        'Jul',
        'Aug',
        'Sep',
        'Oct',
        'Nov',
        'Dec',
      ];
      return "${dt.day} ${months[dt.month - 1]} ${dt.year}";
    } catch (_) {
      return dateVal.toString().split('T').first;
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final bool isTablet = screenWidth >= 700;
    final int crossAxisCount = screenWidth >= 1150 ? 3 : (isTablet ? 2 : 1);
    final double horizontalPadding = isTablet ? 24.0 : 16.0;

    return Scaffold(
      backgroundColor: surfaceWhite,
      appBar: AppBar(
        backgroundColor: surfaceWhite,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              _s('blogsTitle'),
              style: TextStyle(
                color: textDark,
                fontSize: isTablet ? 22 : 18,
                fontWeight: FontWeight.w900,
                letterSpacing: -0.2,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              "${_allBlogs.length} ${_s('publishedArticles')}",
              style: TextStyle(
                color: textGrey,
                fontSize: isTablet ? 13 : 11.5,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        iconTheme: const IconThemeData(color: textDark),
        actions: [
          IconButton(
            tooltip: _s('refresh'),
            icon: const Icon(Icons.refresh_rounded, color: textDark),
            onPressed: () {
              HapticFeedback.lightImpact();
              _fetchBlogs();
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: _isLoading
          ? const _BlogsLoadingSkeleton()
          : RefreshIndicator(
              color: brandPrimary,
              onRefresh: _fetchBlogs,
              child: CustomScrollView(
                physics: const AlwaysScrollableScrollPhysics(
                  parent: BouncingScrollPhysics(),
                ),
                slivers: [
                  // 1. Search Bar & Horizontal Category Pills
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.fromLTRB(horizontalPadding, 8, horizontalPadding, 12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              color: cardSurface,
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
                            child: TextField(
                              controller: _searchController,
                              onChanged: (val) {
                                _searchQuery = val;
                                _applyFilter();
                              },
                              style: const TextStyle(
                                color: textDark,
                                fontSize: 13.5,
                                fontWeight: FontWeight.w600,
                              ),
                              decoration: InputDecoration(
                                hintText: _s('searchHint'),
                                hintStyle: const TextStyle(
                                  color: textGrey,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w400,
                                ),
                                prefixIcon: const Icon(
                                  Icons.search_rounded,
                                  color: brandPrimary,
                                  size: 22,
                                ),
                                suffixIcon: _searchQuery.isNotEmpty
                                    ? IconButton(
                                        icon: const Icon(
                                          Icons.cancel_rounded,
                                          size: 18,
                                          color: textGrey,
                                        ),
                                        onPressed: () {
                                          _searchController.clear();
                                          _searchQuery = '';
                                          _applyFilter();
                                        },
                                      )
                                    : null,
                                border: InputBorder.none,
                                contentPadding: const EdgeInsets.symmetric(
                                  vertical: 14,
                                  horizontal: 14,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 14),

                          // Category Chips
                          if (_categories.length > 1)
                            SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              physics: const BouncingScrollPhysics(),
                              child: Row(
                                children: _categories.map((cat) {
                                  final isSelected = _selectedCategory == cat;
                                  final count = _countForCategory(cat);
                                  final label = cat == 'All' ? _s('all') : cat;

                                  return Padding(
                                    padding: const EdgeInsets.only(right: 8),
                                    child: Material(
                                      color: Colors.transparent,
                                      child: InkWell(
                                        borderRadius: BorderRadius.circular(14),
                                        onTap: () {
                                          HapticFeedback.selectionClick();
                                          setState(() {
                                            _selectedCategory = cat;
                                            _applyFilter();
                                          });
                                        },
                                        child: AnimatedContainer(
                                          duration: const Duration(
                                            milliseconds: 200,
                                          ),
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 14,
                                            vertical: 8,
                                          ),
                                          decoration: BoxDecoration(
                                            gradient: isSelected
                                                ? const LinearGradient(
                                                    colors: [
                                                      brandPrimary,
                                                      brandSecondary,
                                                    ],
                                                    begin: Alignment.topLeft,
                                                    end: Alignment.bottomRight,
                                                  )
                                                : null,
                                            color: isSelected
                                                ? null
                                                : cardSurface,
                                            borderRadius: BorderRadius.circular(
                                              14,
                                            ),
                                            border: Border.all(
                                              color: isSelected
                                                  ? brandPrimary
                                                  : cardBorder,
                                              width: 1.2,
                                            ),
                                            boxShadow: isSelected
                                                ? [
                                                    BoxShadow(
                                                      color: brandPrimary
                                                          .withValues(
                                                            alpha: 0.25,
                                                          ),
                                                      blurRadius: 10,
                                                      offset: const Offset(
                                                        0,
                                                        3,
                                                      ),
                                                    ),
                                                  ]
                                                : null,
                                          ),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Text(
                                                label,
                                                style: TextStyle(
                                                  color: isSelected
                                                      ? Colors.white
                                                      : textDark,
                                                  fontSize: 12.5,
                                                  fontWeight: isSelected
                                                      ? FontWeight.w800
                                                      : FontWeight.w600,
                                                ),
                                              ),
                                              const SizedBox(width: 6),
                                              Container(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                      horizontal: 6,
                                                      vertical: 1.5,
                                                    ),
                                                decoration: BoxDecoration(
                                                  color: isSelected
                                                      ? Colors.white.withValues(
                                                          alpha: 0.22,
                                                        )
                                                      : surfaceWhite,
                                                  borderRadius:
                                                      BorderRadius.circular(10),
                                                ),
                                                child: Text(
                                                  "$count",
                                                  style: TextStyle(
                                                    color: isSelected
                                                        ? Colors.white
                                                        : textGrey,
                                                    fontSize: 11,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  );
                                }).toList(),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),

                  // Unity Ad Banner
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
                      child: const UnityAdBannerWidget(
                        margin: EdgeInsets.fromLTRB(0, 4, 0, 14),
                      ),
                    ),
                  ),

                  // Blog Cards List / Empty State
                  if (_filteredBlogs.isEmpty)
                    SliverFillRemaining(
                      hasScrollBody: false,
                      child: _buildEmptyState(),
                    )
                  else if (crossAxisCount > 1)
                    SliverPadding(
                      padding: EdgeInsets.symmetric(
                        horizontal: horizontalPadding,
                        vertical: 6,
                      ),
                      sliver: SliverGrid(
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: crossAxisCount,
                          crossAxisSpacing: 18,
                          mainAxisSpacing: 18,
                          mainAxisExtent: 385,
                        ),
                        delegate: SliverChildBuilderDelegate((context, index) {
                          final blog = _filteredBlogs[index];
                          return _buildBlogCard(blog, isTablet: true);
                        }, childCount: _filteredBlogs.length),
                      ),
                    )
                  else
                    SliverPadding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 4,
                      ),
                      sliver: SliverList(
                        delegate: SliverChildBuilderDelegate((context, index) {
                          final blog = _filteredBlogs[index];
                          return _buildBlogCard(blog, isTablet: false);
                        }, childCount: _filteredBlogs.length),
                      ),
                    ),
                  const SliverToBoxAdapter(child: SizedBox(height: 32)),
                ],
              ),
            ),
    );
  }

  Widget _buildBlogCard(Map<String, dynamic> blog, {bool isTablet = false}) {
    final title = (blog['title'] ?? _s('untitled')).toString().trim();
    final author =
        (blog['author_name'] ?? blog['author'] ?? _s('authorDefault'))
            .toString()
            .trim();
    final category = (blog['category'] ?? _s('general')).toString().trim();
    final coverImage = blog['cover_image'] ?? blog['image_url'];
    final createdAt = _formatDate(blog['created_at']);
    final rawContent = blog['content']?.toString() ?? '';
    final summary = (blog['summary'] ?? blog['description'] ?? '')
        .toString()
        .trim();
    final readingTime = _calculateReadingTime(rawContent);

    final likesCount = blog['likes_count'] ?? blog['likes'] ?? 0;
    final commentsCount = blog['comments_count'] ?? 0;
    final viewsCount = blog['views_count'] ?? blog['views'] ?? 0;

    return Container(
      margin: isTablet ? EdgeInsets.zero : const EdgeInsets.only(bottom: 18),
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
        child: InkWell(
          borderRadius: BorderRadius.circular(22),
          onTap: () async {
            HapticFeedback.lightImpact();
            await Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => BlogDetailScreen(blog: blog)),
            );
            _fetchBlogs();
          },
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Hero Image with cached disk/mem limits & badge overlays
              Stack(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(22),
                    ),
                    child: FastCachedImage(
                      imageUrl: coverImage?.toString(),
                      height: 195,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      memCacheWidth: 600,
                      errorWidget: _buildPlaceholderHeader(category),
                    ),
                  ),
                  Positioned.fill(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(22),
                        ),
                        gradient: LinearGradient(
                          colors: [
                            Colors.black.withValues(alpha: 0.45),
                            Colors.transparent,
                            Colors.black.withValues(alpha: 0.25),
                          ],
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 12,
                    right: 12,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.55),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.2),
                          width: 1,
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.local_offer_rounded,
                            size: 11,
                            color: Colors.white,
                          ),
                          const SizedBox(width: 5),
                          Text(
                            category,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 11.5,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 12,
                    left: 12,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4.5,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.6),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.timer_outlined,
                            size: 12,
                            color: Colors.white,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            "$readingTime ${_s('minRead')}",
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),

              // Content details & stats
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: textDark,
                        fontSize: 15.5,
                        fontWeight: FontWeight.w900,
                        height: 1.4,
                        letterSpacing: -0.2,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 8),

                    if (summary.isNotEmpty && summary != title)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: Text(
                          summary,
                          style: TextStyle(
                            color: textBody.withValues(alpha: 0.85),
                            fontSize: 12.5,
                            height: 1.6,
                            fontWeight: FontWeight.w400,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),

                    const Divider(height: 20, thickness: 1, color: cardBorder),

                    Row(
                      children: [
                        CircleAvatar(
                          radius: 13,
                          backgroundColor: brandPrimary.withValues(alpha: 0.12),
                          child: Text(
                            author.isNotEmpty ? author[0].toUpperCase() : 'S',
                            style: const TextStyle(
                              color: brandPrimary,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(width: 7),
                        Expanded(
                          child: Text(
                            author,
                            style: const TextStyle(
                              color: textDark,
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),

                        _buildStatChip(
                          icon: Icons.favorite_rounded,
                          iconColor: accentHeart,
                          count: likesCount,
                        ),
                        const SizedBox(width: 10),

                        _buildStatChip(
                          icon: Icons.chat_bubble_outline_rounded,
                          iconColor: brandSecondary,
                          count: commentsCount,
                        ),
                        const SizedBox(width: 10),

                        _buildStatChip(
                          icon: Icons.visibility_outlined,
                          iconColor: textGrey,
                          count: viewsCount,
                        ),
                        const SizedBox(width: 10),

                        if (createdAt.isNotEmpty)
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                Icons.calendar_today_rounded,
                                size: 11,
                                color: textGrey,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                createdAt,
                                style: const TextStyle(
                                  color: textGrey,
                                  fontSize: 11,
                                  fontWeight: FontWeight.w500,
                                ),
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
    );
  }

  Widget _buildStatChip({
    required IconData icon,
    required Color iconColor,
    required dynamic count,
  }) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 13, color: iconColor),
        const SizedBox(width: 4),
        Text(
          "$count",
          style: const TextStyle(
            color: textGrey,
            fontSize: 11.5,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Widget _buildPlaceholderHeader(String category) {
    return Container(
      height: 195,
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            brandPrimary.withValues(alpha: 0.8),
            brandSecondary.withValues(alpha: 0.9),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(22)),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.article_rounded,
              size: 48,
              color: Colors.white.withValues(alpha: 0.4),
            ),
            const SizedBox(height: 8),
            Text(
              category,
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.8),
                fontSize: 13,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 28),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: brandPrimary.withValues(alpha: 0.08),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.search_off_rounded,
                size: 52,
                color: brandPrimary,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              _s('noArticlesFound'),
              style: const TextStyle(
                color: textDark,
                fontSize: 16.5,
                fontWeight: FontWeight.w900,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              _s('noArticlesDesc'),
              style: const TextStyle(color: textGrey, fontSize: 12.5),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () {
                _searchController.clear();
                setState(() {
                  _searchQuery = '';
                  _selectedCategory = 'All';
                  _applyFilter();
                });
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: brandPrimary,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 11,
                ),
              ),
              icon: const Icon(Icons.refresh_rounded, size: 16),
              label: Text(
                _s('viewAll'),
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 13,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Custom Animated Shimmer Skeleton for ultra-smooth loading experience
class _BlogsLoadingSkeleton extends StatefulWidget {
  const _BlogsLoadingSkeleton();

  @override
  State<_BlogsLoadingSkeleton> createState() => _BlogsLoadingSkeletonState();
}

class _BlogsLoadingSkeletonState extends State<_BlogsLoadingSkeleton>
    with SingleTickerProviderStateMixin {
  late AnimationController _animController;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..repeat();
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animController,
      builder: (context, child) {
        return SingleChildScrollView(
          physics: const NeverScrollableScrollPhysics(),
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildShimmerBox(height: 48, borderRadius: 16),
              const SizedBox(height: 14),

              Row(
                children: [
                  Expanded(flex: 8, child: _buildShimmerBox(height: 34, borderRadius: 12)),
                  const SizedBox(width: 8),
                  Expanded(flex: 9, child: _buildShimmerBox(height: 34, borderRadius: 12)),
                  const SizedBox(width: 8),
                  Expanded(flex: 11, child: _buildShimmerBox(height: 34, borderRadius: 12)),
                  const SizedBox(width: 8),
                  Expanded(flex: 7, child: _buildShimmerBox(height: 34, borderRadius: 12)),
                ],
              ),
              const SizedBox(height: 20),

              ...List.generate(3, (index) => _buildSkeletonCard()),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSkeletonCard() {
    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: const Color(0xFFE2E8F0), width: 1.2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildShimmerBox(height: 180, borderRadius: 0, topRadiusOnly: true),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildShimmerBox(
                  width: double.infinity,
                  height: 16,
                  borderRadius: 6,
                ),
                const SizedBox(height: 8),
                _buildShimmerBox(width: 220, height: 16, borderRadius: 6),
                const SizedBox(height: 14),
                _buildShimmerBox(
                  width: double.infinity,
                  height: 12,
                  borderRadius: 4,
                ),
                const SizedBox(height: 6),
                _buildShimmerBox(width: 170, height: 12, borderRadius: 4),
                const SizedBox(height: 16),
                Row(
                  children: [
                    _buildShimmerBox(width: 26, height: 26, borderRadius: 13),
                    const SizedBox(width: 8),
                    _buildShimmerBox(width: 90, height: 12, borderRadius: 4),
                    const Spacer(),
                    _buildShimmerBox(width: 45, height: 12, borderRadius: 4),
                    const SizedBox(width: 10),
                    _buildShimmerBox(width: 45, height: 12, borderRadius: 4),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildShimmerBox({
    double? width,
    required double height,
    required double borderRadius,
    bool topRadiusOnly = false,
  }) {
    final value = _animController.value;
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        borderRadius: topRadiusOnly
            ? const BorderRadius.vertical(top: Radius.circular(22))
            : BorderRadius.circular(borderRadius),
        gradient: LinearGradient(
          begin: Alignment(-1.5 + (value * 3), 0),
          end: Alignment(0.5 + (value * 3), 0),
          colors: const [
            Color(0xFFEBEFF5),
            Color(0xFFF8FAFC),
            Color(0xFFEBEFF5),
          ],
        ),
      ),
    );
  }
}
