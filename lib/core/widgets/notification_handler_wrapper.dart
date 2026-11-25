import 'package:flutter/material.dart';
import 'package:nusagizi/core/services/onesignal_service.dart';
import 'package:nusagizi/router.dart';

class NotificationHandlerWrapper extends StatefulWidget {
  final Widget child;

  const NotificationHandlerWrapper({super.key, required this.child});

  @override
  State<NotificationHandlerWrapper> createState() =>
      _NotificationHandlerWrapperState();
}

class _NotificationHandlerWrapperState
    extends State<NotificationHandlerWrapper> {
  @override
  void initState() {
    super.initState();
    OneSignalService().setNotificationClickListener(_onNotificationClicked);
  }

  void _onNotificationClicked(event) {
    debugPrint('Push Clicked: ${event.notification.title}');

    final data = event.notification.additionalData;
    debugPrint('Push additional data: $data');
    if (data == null) return;

    final page = data['page']?.toString();
    final childId = data['child_id']?.toString();
    debugPrint('Notification page value: "$page"');

    if (page == null || page.isEmpty) {
      debugPrint(
        'Push notification ignored: payload has no supported page value.',
      );
      return;
    }

    _handleNotificationRouting(page, childId);
  }

  @override
  Widget build(BuildContext context) => widget.child;

  void _handleNotificationRouting(String page, String? childId) {
    final router = AppRouter.instance.router;
    debugPrint(
      'Current route before notification navigation: ${router.state.uri}',
    );

    switch (page) {
      // Checklist update mother sender caregiver receiver.
      case 'home_caregiver_page':
        router.goNamed(AppRoutes.homeCaregiver.name);
        break;

      // Checklist update caregiver sender mother receiver.
      case 'home_mother_page':
        router.goNamed(AppRoutes.homeMother.name);
        break;

      // Photo reminder mother / caregiver upload activity.
      case 'social_mother_page':
        router.goNamed(AppRoutes.socialMother.name);
        break;

      // Photo reminder caregiver.
      case 'social_caregiver_page':
        router.goNamed(AppRoutes.socialCaregiver.name);
        break;

      // Doctor clinic pages (mother).
      case 'growth_page':
        router.goNamed(AppRoutes.growth.name, extra: childId);
        break;

      case 'development_page':
        router.goNamed(AppRoutes.development.name, extra: childId);
        break;

      // Meal reminder (mother).
      case 'nutrition_page':
        router.goNamed(AppRoutes.nutrition.name, extra: childId);
        break;

      default:
        debugPrint('Unknown notification page: "$page"');
        return;
    }

    debugPrint('Notification navigation requested for page: "$page"');
  }
}
