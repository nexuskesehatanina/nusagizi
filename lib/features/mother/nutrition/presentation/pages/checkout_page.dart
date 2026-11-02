import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nusagizi/core/di/service_locator.dart';
import 'package:nusagizi/core/utils/image_helper.dart';
import 'package:nusagizi/core/widgets/headers/header_basic.dart';
import 'package:nusagizi/features/mother/home/presentation/cubit/children_cache_cubit.dart';
import 'package:nusagizi/features/mother/nutrition/domain/entities/catering_order_entity.dart';
import 'package:nusagizi/features/mother/nutrition/domain/usecases/send_whatsapp_message_usecase.dart';
import 'package:nusagizi/features/mother/nutrition/presentation/cubit/whatssapp_cubit.dart';
import 'package:nusagizi/features/mother/nutrition/presentation/cubit/whatssapp_state.dart';
import 'package:nusagizi/features/mother/nutrition/presentation/widgets/recipe_fallback_image.dart';
import 'package:nusagizi/features/mother/profile/presentation/cubit/user_profile_cubit.dart';
import 'package:nusagizi/features/mother/profile/presentation/cubit/user_profile_state.dart';

class CheckoutPageArguments {
  final String menuName;
  final String? imageUrl;

  const CheckoutPageArguments({required this.menuName, this.imageUrl});
}

class CheckoutPage extends StatefulWidget {
  final String menuName;
  final String? imageUrl;

  const CheckoutPage({super.key, required this.menuName, this.imageUrl});

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  static const _backgroundColor = Color(0xFFFAFAFA);
  static const _primaryColor = Color(0xFF00A735);
  static const _textColor = Color(0xFF202020);
  static const _mutedTextColor = Color(0xFF6A6A6A);
  static const _schedules = [
    _DeliveryOption('Sekarang', '30-60 menit', Duration(minutes: 30)),
    _DeliveryOption('2 jam lagi', 'Â±2 jam', Duration(hours: 2)),
    _DeliveryOption('Besok pagi', '07.00-09.00', Duration(days: 1, hours: 8)),
    _DeliveryOption('Besok siang', '11.00-13.00', Duration(days: 1, hours: 12)),
  ];

  final _addressController = TextEditingController();
  final _notesController = TextEditingController();
  late final WhatsAppCubit _whatsAppCubit;
  late final UserProfileCubit _userProfileCubit;
  int _portions = 1;
  int _selectedSchedule = 0;

  @override
  void initState() {
    super.initState();
    _whatsAppCubit = sl<WhatsAppCubit>();
    _userProfileCubit = sl<UserProfileCubit>()..loadProfile();
    sl<ChildrenCacheCubit>().fetchIfEmpty();
  }

  @override
  void dispose() {
    _addressController.dispose();
    _notesController.dispose();
    _whatsAppCubit.close();
    _userProfileCubit.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<UserProfileCubit, UserProfileState>(
      bloc: _userProfileCubit,
      listener: (context, state) {
        if (!mounted || state is! UserProfileError) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Gagal memuat profil: ${state.message}'),
            backgroundColor: Colors.red,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8.r),
            ),
          ),
        );
      },
      child: Scaffold(
        backgroundColor: _backgroundColor,
        appBar: HeaderBasic(
          title: 'Detail Pemesanan',
          backgroundColor: _backgroundColor,
          textColor: _textColor,
          iconColor: _textColor,
          onBackPressed: () => Navigator.maybePop(context),
        ),
        body: SafeArea(
          top: false,
          child: ListView(
            padding: EdgeInsets.fromLTRB(22.w, 0, 22.w, 0),
            children: [
              _buildMenuCard(),
              SizedBox(height: 24.h),
              _buildAddressSection(),
              SizedBox(height: 24.h),
              _buildScheduleSection(),
              SizedBox(height: 24.h),
              _buildNotesSection(),
            ],
          ),
        ),
        bottomNavigationBar: _buildOrderButton(),
      ),
    );
  }

  Widget _buildMenuCard() => DecoratedBox(
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16.r),
      boxShadow: const [BoxShadow(color: Color(0x0D000000), blurRadius: 10)],
    ),
    child: Padding(
      padding: EdgeInsets.all(16.r),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8.r),
            child: SizedBox(
              width: 56.w,
              height: 56.w,
              child: _buildMenuImage(),
            ),
          ),
          SizedBox(width: 16.w),
          Expanded(child: Text(widget.menuName, style: _menuNameStyle)),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text('$_portions porsi', style: _mutedTextStyle),
              SizedBox(height: 6.h),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _buildPortionButton(Icons.remove, _decreasePortion),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 9.w),
                    child: Text('$_portions', style: _portionCountStyle),
                  ),
                  _buildPortionButton(Icons.add, _increasePortion),
                ],
              ),
            ],
          ),
        ],
      ),
    ),
  );

  Widget _buildMenuImage() {
    final imageProvider = ImageHelper.getSafeImageProvider(widget.imageUrl);
    if (imageProvider == null) {
      return RecipeFallbackImage(width: 56.w, height: 56.w, iconSize: 24.sp);
    }

    return Image(
      image: imageProvider,
      fit: BoxFit.cover,
      errorBuilder: (_, __, ___) =>
          RecipeFallbackImage(width: 56.w, height: 56.w, iconSize: 24.sp),
    );
  }

  Widget _buildPortionButton(IconData icon, VoidCallback onTap) => InkWell(
    key: Key('portion_${icon == Icons.add ? 'add' : 'remove'}_button'),
    onTap: onTap,
    borderRadius: BorderRadius.circular(20.r),
    child: Container(
      width: 26.w,
      height: 26.w,
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFD2D2D2)),
        shape: BoxShape.circle,
      ),
      child: Icon(icon, size: 16.sp, color: _primaryColor),
    ),
  );

  Widget _buildAddressSection() => _buildTextSection(
    title: 'Alamat Pengiriman (Khusus Kota Malang)',
    fieldKey: const Key('checkout_address_field'),
    controller: _addressController,
    hintText: 'Contoh: Jalan Sigura gura V No.16B',
    minLines: 4,
    maxLines: 4,
  );

  Widget _buildNotesSection() => _buildTextSection(
    title: 'Catatan Pesanan',
    fieldKey: const Key('checkout_notes_field'),
    controller: _notesController,
    hintText: 'Contoh: tanpa pedas, alergi bahan tertentu, dll.',
    minLines: 3,
    maxLines: 3,
  );

  Widget _buildTextSection({
    required String title,
    required Key fieldKey,
    required TextEditingController controller,
    required String hintText,
    required int minLines,
    required int maxLines,
  }) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(title, style: _sectionTitleStyle),
      SizedBox(height: 10.h),
      TextField(
        key: fieldKey,
        controller: controller,
        minLines: minLines,
        maxLines: maxLines,
        textInputAction: TextInputAction.newline,
        style: TextStyle(fontFamily: 'PlusJakartaSans', fontSize: 14.sp),
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: TextStyle(color: Colors.grey.shade500, fontSize: 12.sp),
          filled: true,
          fillColor: Colors.white,
          contentPadding: EdgeInsets.all(16.r),
          border: _fieldBorder(const Color(0xFFD2D2D2)),
          enabledBorder: _fieldBorder(const Color(0xFFD2D2D2)),
          focusedBorder: _fieldBorder(_primaryColor, width: 1.5),
        ),
      ),
    ],
  );

  Widget _buildScheduleSection() => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text('Jadwal Antar', style: _sectionTitleStyle),
      SizedBox(height: 12.h),
      GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: _schedules.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 16.w,
          mainAxisSpacing: 12.h,
          childAspectRatio: 1.55,
        ),
        itemBuilder: (_, index) => _buildScheduleOption(index),
      ),
    ],
  );

  Widget _buildScheduleOption(int index) {
    final option = _schedules[index];
    final isSelected = _selectedSchedule == index;
    return InkWell(
      key: Key('schedule_$index'),
      onTap: () => setState(() => _selectedSchedule = index),
      borderRadius: BorderRadius.circular(12.r),
      child: Container(
        padding: EdgeInsets.all(12.r),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0x26F97316) : Colors.white,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(
            color: isSelected ? const Color(0xFFF97316) : Colors.transparent,
          ),
          boxShadow: const [
            BoxShadow(color: Color(0x0D000000), blurRadius: 10),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              option.label,
              style: _scheduleTitleStyle.copyWith(
                color: isSelected ? const Color(0xFFF97316) : _textColor,
              ),
            ),
            SizedBox(height: 8.h),
            Text(option.description, style: _mutedTextStyle),
          ],
        ),
      ),
    );
  }

  Widget _buildOrderButton() => BlocBuilder<UserProfileCubit, UserProfileState>(
    bloc: _userProfileCubit,
    builder: (context, profileState) =>
        BlocConsumer<WhatsAppCubit, WhatsAppState>(
          bloc: _whatsAppCubit,
          listener: (context, state) {
            final message = switch (state) {
              WhatsAppSuccess() => 'Pesanan berhasil dikirim ke WhatsApp',
              WhatsAppFailure() => state.message,
              _ => null,
            };
            if (message == null) return;
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(message),
                backgroundColor: state is WhatsAppSuccess
                    ? _primaryColor
                    : Colors.red,
                behavior: SnackBarBehavior.floating,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.r),
                ),
              ),
            );
          },
          builder: (context, state) {
            final isLoading = state is WhatsAppLoading;
            final isProfileLoading =
                profileState is UserProfileInitial ||
                profileState is UserProfileLoading;
            final canSubmit =
                profileState is UserProfileLoaded &&
                profileState.profile.fullName.trim().isNotEmpty;
            return SafeArea(
              top: false,
              child: Padding(
                padding: EdgeInsets.fromLTRB(22.w, 12.h, 22.w, 24.h),
                child: SizedBox(
                  height: 48.h,
                  child: ElevatedButton(
                    key: const Key('create_order_button'),
                    onPressed: isLoading || !canSubmit
                        ? null
                        : _sendOrderToWhatsApp,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _primaryColor,
                      foregroundColor: Colors.white,
                      disabledBackgroundColor: _primaryColor,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                    ),
                    child: isLoading || isProfileLoading
                        ? SizedBox(
                            width: 20.w,
                            height: 20.w,
                            child: const CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 2,
                            ),
                          )
                        : Text('Buat Pesanan', style: _buttonTextStyle),
                  ),
                ),
              ),
            );
          },
        ),
  );

  TextStyle get _menuNameStyle => TextStyle(
    fontFamily: 'PlusJakartaSans',
    fontSize: 14.sp,
    fontWeight: FontWeight.w600,
    color: _textColor,
  );
  TextStyle get _portionCountStyle => TextStyle(
    fontFamily: 'PlusJakartaSans',
    fontSize: 14.sp,
    fontWeight: FontWeight.w600,
    color: _textColor,
  );
  TextStyle get _sectionTitleStyle => TextStyle(
    fontFamily: 'PlusJakartaSans',
    fontSize: 14.sp,
    fontWeight: FontWeight.w600,
    color: _textColor,
  );
  TextStyle get _scheduleTitleStyle => TextStyle(
    fontFamily: 'PlusJakartaSans',
    fontSize: 14.sp,
    fontWeight: FontWeight.w600,
    color: _textColor,
  );
  TextStyle get _mutedTextStyle => TextStyle(
    fontFamily: 'PlusJakartaSans',
    fontSize: 12.sp,
    fontWeight: FontWeight.w500,
    color: _mutedTextColor,
  );
  TextStyle get _buttonTextStyle => TextStyle(
    fontFamily: 'PlusJakartaSans',
    fontSize: 16.sp,
    fontWeight: FontWeight.w600,
  );

  OutlineInputBorder _fieldBorder(Color color, {double width = 1}) =>
      OutlineInputBorder(
        borderRadius: BorderRadius.circular(16.r),
        borderSide: BorderSide(color: color, width: width),
      );

  void _increasePortion() => setState(() => _portions++);

  void _decreasePortion() {
    if (_portions > 1) setState(() => _portions--);
  }

  void _sendOrderToWhatsApp() {
    final deliveryAddress = _addressController.text.trim();
    if (deliveryAddress.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Alamat pengiriman wajib diisi.'),
          backgroundColor: Colors.red,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.r),
          ),
        ),
      );
      return;
    }

    final profileState = _userProfileCubit.state;
    if (profileState is! UserProfileLoaded ||
        profileState.profile.fullName.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Data profil belum siap. Silakan coba lagi.'),
          backgroundColor: Colors.red,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.r),
          ),
        ),
      );
      return;
    }

    final children = sl<ChildrenCacheCubit>().state;
    if (children.isEmpty || children.first.name.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Data anak belum tersedia. Silakan coba lagi.'),
          backgroundColor: Colors.red,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.r),
          ),
        ),
      );
      return;
    }

    final order = CateringOrderEntity(
      parentName: profileState.profile.fullName.trim(),
      childName: children.first.name.trim(),
      menuName: widget.menuName,
      portionCount: _portions,
      deliverySchedule: DateTime.now().add(_schedules[_selectedSchedule].delay),
      deliveryAddress: deliveryAddress,
      additionalNotes: _notesController.text.trim(),
    );
    _whatsAppCubit.sendMessage(
      phoneNumber: SendWhatsAppMessageUseCase.cateringPhoneNumber,
      message: SendWhatsAppMessageUseCase.buildCateringOrderMessage(order),
    );
  }
}

class _DeliveryOption {
  final String label;
  final String description;
  final Duration delay;

  const _DeliveryOption(this.label, this.description, this.delay);
}
