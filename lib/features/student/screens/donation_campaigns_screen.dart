import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../core/services/language_service.dart';
import '../../../core/services/app_translations.dart';

class DonationCampaignsScreen extends StatefulWidget {
  const DonationCampaignsScreen({super.key});

  @override
  State<DonationCampaignsScreen> createState() => _DonationCampaignsScreenState();
}

class _DonationCampaignsScreenState extends State<DonationCampaignsScreen> {
  final supabase = Supabase.instance.client;

  bool _isLoading = true;
  List<Map<String, dynamic>> _campaigns = [];

  static const Color brandPrimary = Color(0xFF6C5CE7);
  static const Color brandPrimaryDark = Color(0xFF48CFAD);
  static const Color cardSurface = Color(0xFFFFFFFF);
  static const Color surfaceWhite = Color(0xFFF8F9FE);
  static const Color textDark = Color(0xFF1E293B);
  static const Color textGrey = Color(0xFF64748B);
  static const Color cardBorder = Color(0xFFE2E8F0);

  @override
  void initState() {
    super.initState();
    _fetchCampaigns();
  }

  Future<void> _fetchCampaigns() async {
    setState(() => _isLoading = true);
    try {
      final response = await supabase
          .from('donation_campaigns')
          .select('*')
          .order('created_at', ascending: false);

      if (mounted) {
        setState(() {
          _campaigns = List<Map<String, dynamic>>.from(response);
          _isLoading = false;
        });
      }
    } catch (e) {
      debugPrint('Error fetching donation campaigns: $e');
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _openDonationCheckout(Map<String, dynamic> campaign) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => _DonationPaymentSheet(
        campaign: campaign,
        onDonationSuccess: () {
          _fetchCampaigns();
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isRtl = LanguageService.instance.isCurrentRtl;

    return Directionality(
      textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        backgroundColor: surfaceWhite,
        appBar: AppBar(
          backgroundColor: surfaceWhite,
          elevation: 0,
          centerTitle: true,
          title: Text(
            context.tr('donationsTitle'),
            style: const TextStyle(
              color: textDark,
              fontSize: 16,
              fontWeight: FontWeight.w900,
            ),
          ),
          iconTheme: const IconThemeData(color: textDark),
        ),
        body: _isLoading
            ? const Center(child: CircularProgressIndicator(color: brandPrimary))
            : RefreshIndicator(
                color: brandPrimary,
                onRefresh: _fetchCampaigns,
                child: ListView(
                  physics: const AlwaysScrollableScrollPhysics(
                    parent: BouncingScrollPhysics(),
                  ),
                  padding: const EdgeInsets.all(16),
                  children: [
                    // Hero Card
                    _buildHeroHeader(),
                    const SizedBox(height: 20),

                    // Campaigns List
                    if (_campaigns.isEmpty)
                      Center(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 40),
                          child: Column(
                            children: [
                              Icon(Icons.volunteer_activism_outlined, size: 50, color: textGrey.withOpacity(0.5)),
                              const SizedBox(height: 12),
                              Text(
                                context.tr('donationsTitle'),
                                style: const TextStyle(fontWeight: FontWeight.bold, color: textDark),
                              ),
                            ],
                          ),
                        ),
                      )
                    else
                      ..._campaigns.map((camp) => _buildCampaignCard(camp)),
                  ],
                ),
              ),
      ),
    );
  }

  Widget _buildHeroHeader() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [cardSurface, surfaceWhite],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: cardBorder, width: 1.5),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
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
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: brandPrimary.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.favorite_rounded, color: brandPrimaryDark, size: 14),
                    SizedBox(width: 4),
                    Text(
                      'Global Education Fund',
                      style: TextStyle(
                        color: brandPrimaryDark,
                        fontSize: 11,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            context.tr('donationsTitle'),
            style: const TextStyle(
              color: textDark,
              fontSize: 18,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            context.tr('donationsSubtitle'),
            style: const TextStyle(
              color: textGrey,
              fontSize: 12,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCampaignCard(Map<String, dynamic> camp) {
    final title = camp['title'] ?? 'Aid Campaign';
    final goal = (camp['goal_amount'] ?? 10000).toDouble();
    final raised = (camp['raised_amount'] ?? 0).toDouble();
    final currency = (camp['currency'] ?? 'USD').toString().toUpperCase();
    final progress = goal > 0 ? (raised / goal).clamp(0.0, 1.0) : 0.0;
    final percent = (progress * 100).toInt();

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: surfaceWhite,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: cardBorder, width: 1.5),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: textDark,
              fontSize: 16,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 14),

          // Progress Bar
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 10,
              backgroundColor: cardSurface,
              valueColor: const AlwaysStoppedAnimation<Color>(brandPrimary),
            ),
          ),
          const SizedBox(height: 12),

          // Stats Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '\$${raised.toStringAsFixed(0)} $currency',
                    style: const TextStyle(
                      color: brandPrimaryDark,
                      fontWeight: FontWeight.w900,
                      fontSize: 15,
                    ),
                  ),
                  Text(
                    '${context.tr('raisedOf')} \$${goal.toStringAsFixed(0)}',
                    style: const TextStyle(color: textGrey, fontSize: 11),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: cardSurface,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  '$percent%',
                  style: const TextStyle(
                    color: brandPrimaryDark,
                    fontWeight: FontWeight.w900,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Donate Button
          SizedBox(
            width: double.infinity,
            height: 46,
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: brandPrimary,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                elevation: 0,
              ),
              onPressed: () => _openDonationCheckout(camp),
              icon: const Icon(Icons.volunteer_activism_rounded, color: Colors.white, size: 18),
              label: Text(
                context.tr('supportCampaign'),
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ================= PAYMENT SHEET MODAL =================
class _DonationPaymentSheet extends StatefulWidget {
  final Map<String, dynamic> campaign;
  final VoidCallback onDonationSuccess;

  const _DonationPaymentSheet({
    required this.campaign,
    required this.onDonationSuccess,
  });

  @override
  State<_DonationPaymentSheet> createState() => _DonationPaymentSheetState();
}

class _DonationPaymentSheetState extends State<_DonationPaymentSheet> {
  final supabase = Supabase.instance.client;

  int _selectedAmount = 75;
  bool _isCustom = false;
  final _customAmountController = TextEditingController();
  final _refController = TextEditingController();

  String _selectedGateway = 'hesabpay'; // 'hesabpay', 'stripe', 'crypto', 'bank'
  bool _isSubmitting = false;
  bool _isSuccess = false;
  String _receiptCode = '';

  static const Color brandPrimary = Color(0xFF6C5CE7);
  static const Color brandPrimaryDark = Color(0xFF48CFAD);
  static const Color cardSurface = Color(0xFFFFFFFF);
  static const Color surfaceWhite = Color(0xFFF8F9FE);
  static const Color textDark = Color(0xFF1E293B);
  static const Color textGrey = Color(0xFF64748B);
  static const Color cardBorder = Color(0xFFE2E8F0);

  final List<Map<String, dynamic>> _tiers = [
    {'amount': 15, 'key': 'tier1', 'descKey': 'tier1Desc'},
    {'amount': 35, 'key': 'tier2', 'descKey': 'tier2Desc'},
    {'amount': 75, 'key': 'tier3', 'descKey': 'tier3Desc'},
    {'amount': 150, 'key': 'tier4', 'descKey': 'tier4Desc'},
    {'amount': 350, 'key': 'tier5', 'descKey': 'tier5Desc'},
    {'amount': 500, 'key': 'tier6', 'descKey': 'tier6Desc'},
  ];

  @override
  void dispose() {
    _customAmountController.dispose();
    _refController.dispose();
    super.dispose();
  }

  int get _finalAmount {
    if (_isCustom) {
      return int.tryParse(_customAmountController.text.trim()) ?? 0;
    }
    return _selectedAmount;
  }

  void _copyToClipboard(String text) {
    Clipboard.setData(ClipboardData(text: text));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(context.tr('copied')),
        backgroundColor: brandPrimary,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  Future<void> _submitDonation() async {
    final amt = _finalAmount;
    if (amt <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.tr('enterAmount')), backgroundColor: Colors.red),
      );
      return;
    }

    setState(() => _isSubmitting = true);

    final user = supabase.auth.currentUser;
    final ref = _refController.text.trim().isNotEmpty
        ? _refController.text.trim()
        : 'DON-${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}';

    try {
      // 1. Record transaction in Supabase
      await supabase.from('transactions').insert({
        'student_id': user?.id,
        'amount': amt,
        'currency': 'USD',
        'transaction_type': 'donation',
        'payment_gateway': _selectedGateway,
        'reference_id': ref,
        'status': 'completed',
      });

      // 2. Increment raised amount on campaign
      final campId = widget.campaign['id'];
      if (campId != null) {
        final currentRaised = (widget.campaign['raised_amount'] ?? 0).toDouble();
        await supabase
            .from('donation_campaigns')
            .update({'raised_amount': currentRaised + amt})
            .eq('id', campId);
      }

      if (mounted) {
        setState(() {
          _isSubmitting = false;
          _isSuccess = true;
          _receiptCode = ref;
        });
        widget.onDonationSuccess();
      }
    } catch (e) {
      debugPrint('Error recording donation: $e');
      if (mounted) {
        setState(() => _isSubmitting = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${context.tr('error')}: $e'), backgroundColor: Colors.red),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isRtl = LanguageService.instance.isCurrentRtl;

    return Directionality(
      textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
      child: Container(
        height: MediaQuery.of(context).size.height * 0.88,
        decoration: const BoxDecoration(
          color: surfaceWhite,
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom + 16,
          top: 16,
          left: 18,
          right: 18,
        ),
        child: _isSuccess ? _buildSuccessContent() : _buildSheetContent(),
      ),
    );
  }

  Widget _buildSuccessContent() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.green.shade50,
            shape: BoxShape.circle,
            border: Border.all(color: Colors.green.shade200, width: 2),
          ),
          child: const Icon(Icons.check_circle_rounded, color: Colors.green, size: 60),
        ),
        const SizedBox(height: 20),
        Text(
          context.tr('donationSuccess'),
          textAlign: TextAlign.center,
          style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 18, color: textDark),
        ),
        const SizedBox(height: 8),
        Text(
          context.tr('donationThanks'),
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 13, color: textGrey, height: 1.4),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: cardSurface,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: brandPrimary.withOpacity(0.3)),
          ),
          child: Text(
            '${context.tr('donationRefId')}: $_receiptCode',
            style: const TextStyle(color: brandPrimaryDark, fontWeight: FontWeight.bold, fontSize: 13),
          ),
        ),
        const SizedBox(height: 28),
        SizedBox(
          width: double.infinity,
          height: 48,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: brandPrimary,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
              elevation: 0,
            ),
            onPressed: () => Navigator.pop(context),
            child: Text(
              context.tr('close'),
              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSheetContent() {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Drag handle
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Title
          Text(
            widget.campaign['title'] ?? context.tr('supportCampaign'),
            style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16, color: textDark),
          ),
          const SizedBox(height: 14),

          // Tiers Grid
          Text(
            context.tr('selectAmount'),
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: textDark),
          ),
          const SizedBox(height: 8),
          GridView.count(
            crossAxisCount: 3,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 8,
            crossAxisSpacing: 8,
            childAspectRatio: 2.2,
            children: _tiers.map((t) {
              final amt = t['amount'] as int;
              final isSel = !_isCustom && _selectedAmount == amt;
              return GestureDetector(
                onTap: () {
                  setState(() {
                    _isCustom = false;
                    _selectedAmount = amt;
                  });
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: isSel ? brandPrimary : cardSurface,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: isSel ? brandPrimary : cardBorder),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    '\$$amt',
                    style: TextStyle(
                      color: isSel ? Colors.white : textDark,
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 10),

          // Custom Amount Checkbox & Field
          Row(
            children: [
              Checkbox(
                value: _isCustom,
                activeColor: brandPrimary,
                onChanged: (v) => setState(() => _isCustom = v ?? false),
              ),
              Text(
                context.tr('customAmount'),
                style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: textDark),
              ),
            ],
          ),
          if (_isCustom) ...[
            TextField(
              controller: _customAmountController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: context.tr('enterAmount'),
                filled: true,
                fillColor: cardSurface,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              ),
            ),
            const SizedBox(height: 10),
          ],
          const SizedBox(height: 14),

          // Payment Gateway Selection
          Text(
            context.tr('chooseGateway'),
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: textDark),
          ),
          const SizedBox(height: 8),
          _buildGatewayTile(
            id: 'hesabpay',
            name: context.tr('gatewayHesabPay'),
            desc: context.tr('gatewayHesabPayDesc'),
            icon: Icons.phone_android_rounded,
          ),
          _buildGatewayTile(
            id: 'stripe',
            name: context.tr('gatewayStripe'),
            desc: context.tr('gatewayStripeDesc'),
            icon: Icons.credit_card_rounded,
          ),
          _buildGatewayTile(
            id: 'crypto',
            name: context.tr('gatewayCrypto'),
            desc: context.tr('gatewayCryptoDesc'),
            icon: Icons.currency_bitcoin_rounded,
          ),
          _buildGatewayTile(
            id: 'bank',
            name: context.tr('gatewayBank'),
            desc: context.tr('gatewayBankDesc'),
            icon: Icons.account_balance_rounded,
          ),
          const SizedBox(height: 14),

          // Selected Gateway Details Box
          _buildGatewayDetailsBox(),
          const SizedBox(height: 14),

          // Reference Input Field
          Text(
            context.tr('transactionRef'),
            style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: textDark),
          ),
          const SizedBox(height: 6),
          TextField(
            controller: _refController,
            decoration: InputDecoration(
              hintText: context.tr('enterRef'),
              filled: true,
              fillColor: cardSurface.withOpacity(0.5),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: cardBorder)),
              contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            ),
          ),
          const SizedBox(height: 20),

          // Submit Donation Button
          SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: brandPrimary,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                elevation: 0,
              ),
              onPressed: _isSubmitting ? null : _submitDonation,
              child: _isSubmitting
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                    )
                  : Text(
                      '${context.tr('confirmDonation')} (\$$_finalAmount)',
                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14),
                    ),
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildGatewayTile({
    required String id,
    required String name,
    required String desc,
    required IconData icon,
  }) {
    final isSel = _selectedGateway == id;
    return GestureDetector(
      onTap: () => setState(() => _selectedGateway = id),
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isSel ? cardSurface : surfaceWhite,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: isSel ? brandPrimary : cardBorder, width: isSel ? 1.5 : 1),
        ),
        child: Row(
          children: [
            Icon(icon, color: isSel ? brandPrimary : textGrey, size: 22),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                      color: isSel ? brandPrimaryDark : textDark,
                    ),
                  ),
                  Text(
                    desc,
                    style: const TextStyle(fontSize: 10, color: textGrey),
                  ),
                ],
              ),
            ),
            Radio<String>(
              value: id,
              groupValue: _selectedGateway,
              activeColor: brandPrimary,
              onChanged: (v) => setState(() => _selectedGateway = v!),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGatewayDetailsBox() {
    String content = '';
    String copyValue = '';

    if (_selectedGateway == 'hesabpay') {
      content = context.tr('hesabPayDetails');
      copyValue = '+93796040415';
    } else if (_selectedGateway == 'crypto') {
      content = context.tr('cryptoDetails');
      copyValue = 'TLwFvBkJq7zG3PzK9vN2y9sJg4qZ8Yx7wM';
    } else if (_selectedGateway == 'stripe') {
      content = 'Visa, MasterCard, Apple Pay, Google Pay\nSecure 256-bit SSL encrypted donation processing.';
      copyValue = '';
    } else {
      content = 'SafiPay Official ID: safi-intl-academy\nBank Wire: International Swift / SEPA available.';
      copyValue = 'safi-intl-academy';
    }

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: cardSurface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: brandPrimary.withOpacity(0.3)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Text(
              content,
              style: const TextStyle(fontSize: 11, color: textDark, fontWeight: FontWeight.w600, height: 1.4),
            ),
          ),
          if (copyValue.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.copy_rounded, color: brandPrimary, size: 18),
              onPressed: () => _copyToClipboard(copyValue),
            ),
        ],
      ),
    );
  }
}
