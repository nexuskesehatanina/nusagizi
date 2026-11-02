import 'package:dartz/dartz.dart';
import 'package:nusagizi/core/error/failures.dart';
import 'package:nusagizi/features/mother/nutrition/domain/entities/catering_order_entity.dart';
import 'package:nusagizi/features/mother/nutrition/domain/repositories/whatsapp_repository.dart';

class SendWhatsAppMessageUseCase {
  static const cateringPhoneNumber = '6287791152573';

  final WhatsAppRepository repository;

  SendWhatsAppMessageUseCase({required this.repository});

  Future<Either<Failure, void>> call({
    required String phoneNumber,
    required String message,
  }) {
    return repository.sendMessage(phoneNumber: phoneNumber, message: message);
  }

  /// Builds the formatted WhatsApp message for catering order
  static String buildCateringOrderMessage(CateringOrderEntity order) {
    final schedule = _formatDeliverySchedule(order.deliverySchedule);
    final additionalNotesText = order.additionalNotes?.trim().isNotEmpty == true
        ? order.additionalNotes!.trim()
        : '-';

    return '''Halo, Kak! 👋😊

Saya ingin memesan menu makanan anak melalui NusaGizi. Berikut detail pesanan saya:

🍱 *Detail Pesanan Catering NusaGizi*
• Nama orang tua: ${order.parentName}
• Nama anak: ${order.childName}
• Menu: ${order.menuName}
• Jumlah porsi: ${order.portionCount}
• Jadwal pengantaran: $schedule
• Alamat pengantaran: ${order.deliveryAddress}

📝 Catatan tambahan: $additionalNotesText

Mohon konfirmasi ketersediaan menu, total harga, dan biaya pengantaran jika ada.

Terima kasih! Saya menunggu konfirmasi pesanannya. 🙏💚''';
  }

  static String _formatDeliverySchedule(DateTime dateTime) {
    final date =
        '${dateTime.day.toString().padLeft(2, '0')}/${dateTime.month.toString().padLeft(2, '0')}/${dateTime.year}';
    final time =
        '${dateTime.hour.toString().padLeft(2, '0')}:${dateTime.minute.toString().padLeft(2, '0')}';

    return '$date, $time WIB';
  }
}
