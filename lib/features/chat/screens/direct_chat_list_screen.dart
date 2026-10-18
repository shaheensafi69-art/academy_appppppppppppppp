import 'dart:async';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../core/services/language_service.dart';
import 'direct_chat_screen.dart';

class ChatThreadItem {
  final String peerId;
  final String peerName;
  final String peerAvatar;
  final String role;
  final String lastMessage;
  final String time;
  final DateTime? lastMessageTime;
  final int unreadCount;
  final bool isOnline;

  ChatThreadItem({
    required this.peerId,
    required this.peerName,
    required this.peerAvatar,
    required this.role,
    required this.lastMessage,
    required this.time,
    this.lastMessageTime,
    required this.unreadCount,
    required this.isOnline,
  });
}

class DirectChatListScreen extends StatefulWidget {
  final VoidCallback? onBack;
  const DirectChatListScreen({super.key, this.onBack});

  @override
  State<DirectChatListScreen> createState() => _DirectChatListScreenState();
}

class _DirectChatListScreenState extends State<DirectChatListScreen> {
  final supabase = Supabase.instance.client;
  final TextEditingController _searchController = TextEditingController();

  bool isLoading = true;
  bool isSearchingLive = false;
  List<ChatThreadItem> threads = [];
  List<ChatThreadItem> searchResults = [];

  // Modern Coursee / Safi Academy Design System Palette
  static const Color brandPrimary = Color(0xFF6C5CE7);
  static const Color brandAccent = Color(0xFF4F46E5);
  static const Color bgLight = Color(0xFFF8F9FE);
  static const Color surfaceWhite = Colors.white;
  static const Color textDark = Color(0xFF0F172A);
  static const Color textGrey = Color(0xFF64748B);
  static const Color cardBorder = Color(0xFFE2E8F0);
  static const Color emeraldGreen = Color(0xFF10B981);

  Timer? _refreshTimer;

  @override
  void initState() {
    super.initState();
    _fetchExistingChatThreads();
    _refreshTimer = Timer.periodic(const Duration(milliseconds: 2500), (_) {
      if (mounted && !isSearchingLive) {
        _fetchExistingChatThreads(showLoading: false);
      }
    });
  }

  @override
  void dispose() {
    _refreshTimer?.cancel();
    _searchController.dispose();
    super.dispose();
  }

  /// دریافت فقط گفتگوهایی که کاربر قبلاً با آنها پیام رد و بدل کرده است (دیتابیس واقعی)
  Future<void> _fetchExistingChatThreads({bool showLoading = true}) async {
    if (showLoading) setState(() => isLoading = true);
    try {
      final user = supabase.auth.currentUser;
      if (user == null) {
        if (mounted) setState(() => isLoading = false);
        return;
      }
      final currentUserId = user.id;

      // دریافت پیام‌ها برای همه گفتگوهای این کاربر
      final messagesRes = await supabase
          .from("direct_messages")
          .select("id, sender_id, receiver_id, message_text, created_at, is_read")
          .or("sender_id.eq.$currentUserId,receiver_id.eq.$currentUserId")
          .order("created_at", ascending: false);

      Map<String, Map<String, dynamic>> activePeersMap = {};

      for (var m in (messagesRes as List)) {
        final senderId = m['sender_id']?.toString() ?? '';
        final receiverId = m['receiver_id']?.toString() ?? '';
        final peerId = (senderId == currentUserId) ? receiverId : senderId;

        if (peerId.isEmpty || peerId == currentUserId) continue;

        if (!activePeersMap.containsKey(peerId)) {
          activePeersMap[peerId] = {
            'lastMessage': m['message_text'] ?? '',
            'created_at': m['created_at'] ?? '',
            'unreadCount': 0,
          };
        }

        // شمارش پیام‌های خوانده‌نشده
        if (senderId == peerId && receiverId == currentUserId && m['is_read'] == false) {
          activePeersMap[peerId]!['unreadCount'] =
              (activePeersMap[peerId]!['unreadCount'] as int) + 1;
        }
      }

      List<ChatThreadItem> loadedThreads = [];

      for (var entry in activePeersMap.entries) {
        final peerId = entry.key;
        final data = entry.value;

        String fullName = "Academy Member";
        String avatar = "";
        String role = "STUDENT";

        try {
          final profileRes = await supabase
              .from("profiles")
              .select("first_name, last_name, avatar_url, role")
              .eq("id", peerId)
              .maybeSingle();

          if (profileRes != null) {
            final fName = profileRes['first_name'] ?? '';
            final lName = profileRes['last_name'] ?? '';
            fullName = "$fName $lName".trim();
            if (fullName.isEmpty) fullName = "Academy Member";
            avatar = profileRes['avatar_url'] ?? '';
            role = (profileRes['role'] ?? 'STUDENT').toString().toUpperCase();
          }
        } catch (_) {}

        String timeStr = "";
        DateTime? msgDt;
        final dtStr = data['created_at']?.toString() ?? '';
        if (dtStr.isNotEmpty) {
          try {
            msgDt = DateTime.parse(dtStr);
            timeStr =
                "${msgDt.hour.toString().padLeft(2, '0')}:${msgDt.minute.toString().padLeft(2, '0')}";
          } catch (_) {}
        }

        loadedThreads.add(
          ChatThreadItem(
            peerId: peerId,
            peerName: fullName,
            peerAvatar: avatar,
            role: role,
            lastMessage: data['lastMessage'],
            time: timeStr,
            lastMessageTime: msgDt,
            unreadCount: data['unreadCount'] as int,
            isOnline: true,
          ),
        );
      }

      loadedThreads.sort((a, b) {
        if (a.lastMessageTime == null) return 1;
        if (b.lastMessageTime == null) return -1;
        return b.lastMessageTime!.compareTo(a.lastMessageTime!);
      });

      if (mounted) {
        setState(() {
          threads = loadedThreads;
          isLoading = false;
        });
      }
    } catch (e) {
      debugPrint("Error fetching existing chat threads: $e");
      if (mounted) setState(() => isLoading = false);
    }
  }

  /// جستجوی زنده بین تمام کاربران آکادمی
  void _onSearchChanged(String query) async {
    final q = query.trim();
    if (q.isEmpty) {
      setState(() {
        isSearchingLive = false;
        searchResults = [];
      });
      return;
    }

    setState(() => isSearchingLive = true);

    try {
      final user = supabase.auth.currentUser;
      final currentUserId = user?.id ?? '';

      final res = await supabase
          .from("profiles")
          .select("id, first_name, last_name, avatar_url, role")
          .or("first_name.ilike.%$q%,last_name.ilike.%$q%")
          .limit(20);

      List<ChatThreadItem> found = [];
      for (var p in (res as List)) {
        final pId = p['id'].toString();
        if (pId == currentUserId) continue;

        final fName = p['first_name'] ?? '';
        final lName = p['last_name'] ?? '';
        String fullName = "$fName $lName".trim();
        if (fullName.isEmpty) fullName = "Academy Member";

        found.add(
          ChatThreadItem(
            peerId: pId,
            peerName: fullName,
            peerAvatar: p['avatar_url'] ?? '',
            role: (p['role'] ?? 'STUDENT').toString().toUpperCase(),
            lastMessage: "start_conversation_placeholder",
            time: "",
            unreadCount: 0,
            isOnline: true,
          ),
        );
      }

      if (mounted) {
        setState(() => searchResults = found);
      }
    } catch (e) {
      debugPrint("Error searching users for chat: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    final displayList = _searchController.text.trim().isNotEmpty
        ? searchResults
        : threads;

    return Scaffold(
      backgroundColor: bgLight,
      appBar: AppBar(
        backgroundColor: surfaceWhite,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new_rounded,
            color: textDark,
            size: 18,
          ),
          onPressed: () {
            if (widget.onBack != null) {
              widget.onBack!();
            } else if (Navigator.canPop(context)) {
              Navigator.pop(context);
            }
          },
        ),
        title: Text(
          "${context.l10n.directMessages} 💬",
          style: const TextStyle(
            color: textDark,
            fontSize: 17,
            fontWeight: FontWeight.w900,
            letterSpacing: -0.3,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh_rounded, color: brandPrimary, size: 22),
            tooltip: context.l10n.refresh,
            onPressed: () => _fetchExistingChatThreads(showLoading: true),
          ),
          const SizedBox(width: 8),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(color: cardBorder, height: 1),
        ),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: Column(
            children: [
              // نوار جستجوی کانتکت‌ها
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 12),
                child: TextField(
                  controller: _searchController,
                  onChanged: _onSearchChanged,
                  cursorColor: brandPrimary,
                  style: const TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w600,
                    color: textDark,
                  ),
                  decoration: InputDecoration(
                    hintText: "${context.l10n.search}...",
                    hintStyle: const TextStyle(color: textGrey, fontSize: 13),
                    prefixIcon: const Icon(
                      Icons.search_rounded,
                      color: brandPrimary,
                      size: 20,
                    ),
                    suffixIcon: _searchController.text.isNotEmpty
                        ? IconButton(
                            icon: const Icon(
                              Icons.close_rounded,
                              color: textGrey,
                              size: 18,
                            ),
                            onPressed: () {
                              _searchController.clear();
                              _onSearchChanged("");
                            },
                          )
                        : null,
                    filled: true,
                    fillColor: surfaceWhite,
                    contentPadding: const EdgeInsets.symmetric(
                      vertical: 12,
                      horizontal: 16,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: const BorderSide(color: cardBorder, width: 1.2),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: const BorderSide(color: cardBorder, width: 1.2),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: const BorderSide(color: brandPrimary, width: 1.5),
                    ),
                  ),
                ),
              ),

              // لیست گفتگوها یا حالت خالی (Empty State)
              Expanded(
                child: isLoading
                    ? const Center(
                        child: CircularProgressIndicator(
                          color: brandPrimary,
                          strokeWidth: 2.5,
                        ),
                      )
                    : displayList.isEmpty
                        ? Center(
                            child: SingleChildScrollView(
                              padding: const EdgeInsets.all(24),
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
                                      Icons.chat_bubble_outline_rounded,
                                      color: brandPrimary,
                                      size: 44,
                                    ),
                                  ),
                                  const SizedBox(height: 16),
                                  Text(
                                    _searchController.text.trim().isNotEmpty
                                        ? "${context.l10n.search}: '${_searchController.text}'"
                                        : context.l10n.noConversationsYet,
                                    style: const TextStyle(
                                      color: textDark,
                                      fontSize: 16,
                                      fontWeight: FontWeight.w900,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    context.l10n.startLiveChatHint,
                                    style: const TextStyle(
                                      color: textGrey,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                ],
                              ),
                            ),
                          )
                        : RefreshIndicator(
                            color: brandPrimary,
                            backgroundColor: surfaceWhite,
                            onRefresh: _fetchExistingChatThreads,
                            child: ListView.separated(
                              physics: const AlwaysScrollableScrollPhysics(
                                parent: BouncingScrollPhysics(),
                              ),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 8,
                              ),
                              itemCount: displayList.length,
                              separatorBuilder: (_, _) => const SizedBox(height: 8),
                              itemBuilder: (context, index) {
                                final item = displayList[index];
                                return _buildThreadItem(item);
                              },
                            ),
                          ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildThreadItem(ChatThreadItem item) {
    Color roleBadgeColor = brandPrimary;
    if (item.role == 'ADMIN') {
      roleBadgeColor = const Color(0xFFEF4444);
    } else if (item.role == 'TEACHER') {
      roleBadgeColor = const Color(0xFF3B82F6);
    }

    return Container(
      decoration: BoxDecoration(
        color: surfaceWhite,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: item.unreadCount > 0 ? brandPrimary.withValues(alpha: 0.3) : cardBorder,
          width: item.unreadCount > 0 ? 1.5 : 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: item.unreadCount > 0
                ? brandPrimary.withValues(alpha: 0.05)
                : Colors.black.withValues(alpha: 0.015),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ListTile(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
        onTap: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => DirectChatScreen(
                peerId: item.peerId,
                peerName: item.peerName,
                peerAvatar: item.peerAvatar,
              ),
            ),
          );
          _fetchExistingChatThreads(showLoading: false);
        },
        leading: Stack(
          children: [
            CircleAvatar(
              radius: 24,
              backgroundColor: bgLight,
              backgroundImage: item.peerAvatar.isNotEmpty
                  ? NetworkImage(item.peerAvatar)
                  : null,
              child: item.peerAvatar.isEmpty
                  ? Text(
                      item.peerName.isNotEmpty ? item.peerName[0].toUpperCase() : 'U',
                      style: const TextStyle(
                        color: brandPrimary,
                        fontWeight: FontWeight.w900,
                        fontSize: 16,
                      ),
                    )
                  : null,
            ),
            Positioned(
              right: 0,
              bottom: 0,
              child: Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  color: emeraldGreen,
                  shape: BoxShape.circle,
                  border: Border.all(color: surfaceWhite, width: 2),
                ),
              ),
            ),
          ],
        ),
        title: Row(
          children: [
            Expanded(
              child: Text(
                item.peerName,
                style: const TextStyle(
                  color: textDark,
                  fontSize: 14,
                  fontWeight: FontWeight.w900,
                  letterSpacing: -0.2,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(width: 6),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
              decoration: BoxDecoration(
                color: roleBadgeColor.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(6),
                border: Border.all(color: roleBadgeColor.withValues(alpha: 0.25)),
              ),
              child: Text(
                item.role,
                style: TextStyle(
                  color: roleBadgeColor,
                  fontSize: 9,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 0.3,
                ),
              ),
            ),
          ],
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Text(
            (item.lastMessage == 'start_conversation_placeholder' ||
                    item.lastMessage == 'گفتگو را شروع کنید 💬')
                ? context.l10n.startConversation
                : item.lastMessage,
            style: TextStyle(
              color: item.unreadCount > 0 ? textDark : textGrey,
              fontSize: 12,
              fontWeight: item.unreadCount > 0 ? FontWeight.w800 : FontWeight.w500,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              item.time,
              style: TextStyle(
                color: item.unreadCount > 0 ? brandPrimary : textGrey,
                fontSize: 10,
                fontWeight: item.unreadCount > 0 ? FontWeight.w900 : FontWeight.bold,
              ),
            ),
            if (item.unreadCount > 0) ...[
              const SizedBox(height: 4),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [brandPrimary, brandAccent],
                  ),
                  shape: BoxShape.circle,
                ),
                child: Text(
                  "${item.unreadCount}",
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
