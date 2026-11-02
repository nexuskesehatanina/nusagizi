import 'package:url_launcher/url_launcher.dart';
import 'package:whatsapp_unilink/whatsapp_unilink.dart';

abstract class WhatsAppService {
  Future<bool> launch({required String phoneNumber, required String message});
}

class WhatsAppServiceImpl implements WhatsAppService {
  @override
  Future<bool> launch({
    required String phoneNumber,
    required String message,
  }) async {
    final link = WhatsAppUnilink(phoneNumber: phoneNumber, text: message);

    try {
      return await launchUrl(
        link.asUri(),
        mode: LaunchMode.externalApplication,
      );
    } catch (_) {
      return false;
    }
  }
}
