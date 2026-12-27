import 'package:url_launcher/url_launcher.dart';

/// Official Safi Academy business email directory (excluding internal team addresses).
class AcademyEmails {
  AcademyEmails._();

  /// Technical & student help desk
  static const String support = 'support@safiacademy.org';

  /// Student admissions, scholarships & faculty applications
  static const String admissions = 'admissions@safiacademy.org';

  /// Payments, wallet, invoices & donation receipts
  static const String billing = 'billing@safiacademy.org';

  /// General academy information
  static const String info = 'info@safiacademy.org';

  /// Partnerships, legal compliance & data protection
  static const String contact = 'contact@safiacademy.org';

  /// Automated system notifications & verification emails
  static const String noReply = 'no-reply@safiacademy.org';

  static Future<void> launchEmail(
    String address, {
    String? subject,
  }) async {
    final uri = Uri(
      scheme: 'mailto',
      path: address,
      query: subject != null ? 'subject=${Uri.encodeComponent(subject)}' : null,
    );
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }
}
