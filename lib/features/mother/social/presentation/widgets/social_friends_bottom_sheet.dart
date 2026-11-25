import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter/services.dart';
import 'package:nusagizi/core/config/assets/app_images.dart';
import 'package:nusagizi/core/di/service_locator.dart';
import 'package:nusagizi/core/utils/image_helper.dart';
import 'package:nusagizi/features/mother/social/presentation/cubit/contacts_cubit.dart';
import 'package:nusagizi/features/mother/profile/presentation/cubit/mother_profile_cache_cubit.dart';
import 'package:nusagizi/features/mother/profile/domain/entities/mother_profile_entity.dart';

class SocialFriendsBottomSheet extends StatelessWidget {
  final ContactsCubit? contactsCubit;
  const SocialFriendsBottomSheet({super.key, this.contactsCubit});

  @override
  Widget build(BuildContext context) {
    final effectiveContactsCubit =
        contactsCubit ?? (sl<ContactsCubit>()..fetchContacts());

    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: effectiveContactsCubit),
        BlocProvider.value(
          value: sl<MotherProfileCacheCubit>()..fetchIfEmpty(),
        ),
      ],
      child: BlocListener<ContactsCubit, ContactsState>(
        listenWhen: (previous, current) =>
            current is ContactsDeleteSuccess ||
            current is ContactsDeleteError ||
            current is ContactsAddSuccess ||
            current is ContactsAddError,
        listener: (context, state) {
          if (state is ContactsDeleteSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text(
                  'Kontak berhasil dihapus',
                  style: TextStyle(
                    fontFamily: 'PlusJakartaSans',
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            );
          } else if (state is ContactsDeleteError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  state.message,
                  style: const TextStyle(
                    fontFamily: 'PlusJakartaSans',
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            );
          } else if (state is ContactsAddSuccess) {
            Navigator.of(context, rootNavigator: true).pop(); // tutup dialog
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text(
                  'Teman berhasil ditambahkan!',
                  style: TextStyle(
                    fontFamily: 'PlusJakartaSans',
                    fontWeight: FontWeight.w500,
                  ),
                ),
                backgroundColor: Color(0xFF00A735),
              ),
            );
          } else if (state is ContactsAddError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  state.message,
                  style: const TextStyle(
                    fontFamily: 'PlusJakartaSans',
                    fontWeight: FontWeight.w500,
                  ),
                ),
                backgroundColor: Colors.redAccent,
              ),
            );
          }
        },
        child: Container(
          decoration: BoxDecoration(
            color: const Color(0xFF1E1E1E), // Dark background matching image
            borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 12.h),
              // Handle indicator
              Center(
                child: Container(
                  width: 40.w,
                  height: 4.h,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.3),
                    borderRadius: BorderRadius.circular(2.r),
                  ),
                ),
              ),
              SizedBox(height: 20.h),

              // Title
              Center(
                child: BlocBuilder<ContactsCubit, ContactsState>(
                  buildWhen: (previous, current) =>
                      current is ContactsLoaded ||
                      current is ContactsLoading ||
                      current is ContactsError,
                  builder: (context, state) {
                    int count = 0;
                    if (state is ContactsLoaded) {
                      count = state.contacts.length;
                    }
                    return Text(
                      '$count Teman',
                      style: TextStyle(
                        fontFamily: 'PlusJakartaSans',
                        color: Colors.white,
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    );
                  },
                ),
              ),
              SizedBox(height: 30.h),

              // Friend Code Saya Card (dengan tombol Salin)
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.w),
                child: BlocBuilder<MotherProfileCacheCubit, MotherProfileEntity?>(
                  builder: (context, motherProfile) {
                    final friendCode = motherProfile?.friendCode;
                    return Container(
                      padding: EdgeInsets.symmetric(
                        vertical: 16.h,
                        horizontal: 18.w,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF2C2C2C),
                        borderRadius: BorderRadius.circular(16.r),
                        border: Border.all(
                          color: const Color(0xFF00A735).withValues(alpha: 0.3),
                          width: 1,
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.qr_code_2_rounded,
                                color: const Color(0xFF00A735),
                                size: 18.sp,
                              ),
                              SizedBox(width: 8.w),
                              Text(
                                'Friend Code Saya',
                                style: TextStyle(
                                  fontFamily: 'PlusJakartaSans',
                                  color: Colors.white70,
                                  fontSize: 13.sp,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 12.h),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                friendCode ?? '-----',
                                style: TextStyle(
                                  fontFamily: 'PlusJakartaSans',
                                  color: Colors.white,
                                  fontSize: 22.sp,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 6,
                                ),
                              ),
                              ElevatedButton.icon(
                                onPressed:
                                    (friendCode != null &&
                                        friendCode.isNotEmpty)
                                    ? () {
                                        Clipboard.setData(
                                          ClipboardData(text: friendCode),
                                        );
                                        ScaffoldMessenger.of(
                                          context,
                                        ).showSnackBar(
                                          const SnackBar(
                                            content: Text(
                                              'Friend Code berhasil disalin ke clipboard!',
                                              style: TextStyle(
                                                fontFamily: 'PlusJakartaSans',
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                            backgroundColor: Color(0xFF00A735),
                                            duration: Duration(seconds: 2),
                                          ),
                                        );
                                      }
                                    : null,
                                icon: Icon(Icons.copy_rounded, size: 15.sp),
                                label: Text(
                                  'Salin',
                                  style: TextStyle(
                                    fontFamily: 'PlusJakartaSans',
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF00A735),
                                  foregroundColor: Colors.white,
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 14.w,
                                    vertical: 8.h,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8.r),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),

              SizedBox(height: 24.h),

              // Friends Section Title
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.w),
                child: Row(
                  children: [
                    Icon(Icons.people, color: Colors.white70, size: 20.sp),
                    SizedBox(width: 12.w),
                    Text(
                      'Teman Anda',
                      style: TextStyle(
                        fontFamily: 'PlusJakartaSans',
                        color: Colors.white70,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const Spacer(),
                    // Tombol Tambah Teman via Friend Code
                    BlocBuilder<ContactsCubit, ContactsState>(
                      buildWhen: (previous, current) =>
                          current is ContactsAddLoading ||
                          current is ContactsAddSuccess ||
                          current is ContactsAddError ||
                          current is ContactsInitial ||
                          current is ContactsLoaded,
                      builder: (context, state) {
                        return TextButton.icon(
                          onPressed: () => _showAddFriendDialog(context),
                          icon: Icon(
                            Icons.person_add_alt_1,
                            size: 18.sp,
                            color: const Color(0xFF00A735),
                          ),
                          label: Text(
                            'Tambah',
                            style: TextStyle(
                              fontFamily: 'PlusJakartaSans',
                              color: const Color(0xFF00A735),
                              fontSize: 13.sp,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          style: TextButton.styleFrom(
                            padding: EdgeInsets.symmetric(
                              horizontal: 10.w,
                              vertical: 4.h,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8.r),
                              side: const BorderSide(
                                color: Color(0xFF00A735),
                                width: 1,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
              SizedBox(height: 16.h),

              // Friends List
              Expanded(
                child: BlocBuilder<ContactsCubit, ContactsState>(
                  buildWhen: (previous, current) =>
                      current is ContactsLoaded ||
                      current is ContactsLoading ||
                      current is ContactsError,
                  builder: (context, state) {
                    if (state is ContactsLoading) {
                      return const Center(child: CircularProgressIndicator());
                    } else if (state is ContactsError) {
                      return Center(
                        child: Text(
                          state.message,
                          style: const TextStyle(
                            fontFamily: 'PlusJakartaSans',
                            fontWeight: FontWeight.w500,
                            color: Colors.red,
                          ),
                        ),
                      );
                    } else if (state is ContactsLoaded) {
                      if (state.contacts.isEmpty) {
                        return Center(
                          child: Text(
                            'Mulai ikuti teman!',
                            style: TextStyle(
                              fontFamily: 'PlusJakartaSans',
                              fontWeight: FontWeight.w500,
                              color: Colors.white54,
                              fontSize: 14.sp,
                            ),
                          ),
                        );
                      }

                      return ListView.builder(
                        padding: EdgeInsets.only(bottom: 24.h),
                        itemCount: state.contacts.length,
                        itemBuilder: (context, index) {
                          final contact = state.contacts[index];
                          return BlocSelector<
                            ContactsCubit,
                            ContactsState,
                            bool
                          >(
                            selector: (state) =>
                                state is ContactsDeleteLoading &&
                                state.contactId == contact.contactId,
                            builder: (context, isDeleting) {
                              return Padding(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 24.w,
                                  vertical: 12.h,
                                ),
                                child: Row(
                                  children: [
                                    // Avatar with green border
                                    Container(
                                      padding: EdgeInsets.all(2.w),
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        border: Border.all(
                                          color: const Color(0xFF00A735),
                                          width: 2,
                                        ),
                                      ),
                                      child: CircleAvatar(
                                        radius: 20.r,
                                        backgroundImage:
                                            contact.photoUrl != null
                                            ? ImageHelper.getSafeImageProvider(
                                                contact.photoUrl!,
                                              )
                                            : const AssetImage(
                                                AppImages.childHome1,
                                              ),
                                      ),
                                    ),
                                    SizedBox(width: 16.w),
                                    Expanded(
                                      child: Text(
                                        contact.fullName,
                                        style: TextStyle(
                                          fontFamily: 'PlusJakartaSans',
                                          color: Colors.white,
                                          fontSize: 16.sp,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                    if (isDeleting)
                                      SizedBox(
                                        width: 20.w,
                                        height: 20.w,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                        ),
                                      )
                                    else
                                      IconButton(
                                        onPressed: () async {
                                          final confirm = await showDialog<bool>(
                                            context: context,
                                            builder: (BuildContext context) {
                                              return AlertDialog(
                                                title: const Text(
                                                  'Hapus Teman',
                                                  style: TextStyle(
                                                    fontFamily:
                                                        'PlusJakartaSans',
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                                content: Text(
                                                  'Apakah Anda yakin ingin menghapus ${contact.fullName} dari daftar teman?',
                                                  style: const TextStyle(
                                                    fontFamily:
                                                        'PlusJakartaSans',
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                                ),
                                                actions: [
                                                  TextButton(
                                                    onPressed: () =>
                                                        context.pop(false),
                                                    child: const Text(
                                                      'Batal',
                                                      style: TextStyle(
                                                        fontFamily:
                                                            'PlusJakartaSans',
                                                        fontWeight:
                                                            FontWeight.w500,
                                                      ),
                                                    ),
                                                  ),
                                                  TextButton(
                                                    onPressed: () =>
                                                        context.pop(true),
                                                    child: const Text(
                                                      'Hapus',
                                                      style: TextStyle(
                                                        fontFamily:
                                                            'PlusJakartaSans',
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        color: Colors.red,
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              );
                                            },
                                          );

                                          if (confirm == true &&
                                              context.mounted) {
                                            context
                                                .read<ContactsCubit>()
                                                .deleteContact(
                                                  contact.contactId,
                                                );
                                          }
                                        },
                                        icon: Icon(
                                          Icons.close,
                                          color: Colors.white70,
                                          size: 20.sp,
                                        ),
                                      ),
                                  ],
                                ),
                              );
                            },
                          );
                        },
                      );
                    }
                    return const SizedBox();
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Dialog input friend code 5 karakter untuk menambahkan teman.
  void _showAddFriendDialog(BuildContext outerContext) {
    final TextEditingController codeController = TextEditingController();
    final formKey = GlobalKey<FormState>();

    showDialog(
      context: outerContext,
      barrierDismissible: true,
      builder: (dialogContext) {
        return BlocProvider.value(
          value: BlocProvider.of<ContactsCubit>(outerContext),
          child: BlocBuilder<ContactsCubit, ContactsState>(
            buildWhen: (previous, current) =>
                current is ContactsAddLoading ||
                current is ContactsAddSuccess ||
                current is ContactsAddError ||
                current is ContactsInitial ||
                current is ContactsLoaded,
            builder: (context, state) {
              final isLoading = state is ContactsAddLoading;
              return AlertDialog(
                backgroundColor: const Color(0xFF2A2A2A),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16.r),
                ),
                title: Row(
                  children: [
                    Icon(
                      Icons.person_add_alt_1,
                      color: const Color(0xFF00A735),
                      size: 22.sp,
                    ),
                    SizedBox(width: 10.w),
                    Text(
                      'Tambah Teman',
                      style: TextStyle(
                        fontFamily: 'PlusJakartaSans',
                        fontWeight: FontWeight.w700,
                        fontSize: 16.sp,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
                content: Form(
                  key: formKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Masukkan Friend Code (5 karakter) milik teman Anda.',
                        style: TextStyle(
                          fontFamily: 'PlusJakartaSans',
                          color: Colors.white60,
                          fontSize: 13.sp,
                        ),
                      ),
                      SizedBox(height: 16.h),
                      TextFormField(
                        controller: codeController,
                        enabled: !isLoading,
                        maxLength: 5,
                        textCapitalization: TextCapitalization.characters,
                        style: TextStyle(
                          fontFamily: 'PlusJakartaSans',
                          color: Colors.white,
                          fontSize: 22.sp,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 6,
                        ),
                        decoration: InputDecoration(
                          hintText: 'A3B9K',
                          hintStyle: TextStyle(
                            color: Colors.white24,
                            letterSpacing: 6,
                            fontSize: 22.sp,
                            fontWeight: FontWeight.w700,
                          ),
                          counterText: '',
                          filled: true,
                          fillColor: const Color(0xFF3A3A3A),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10.r),
                            borderSide: BorderSide.none,
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10.r),
                            borderSide: const BorderSide(
                              color: Color(0xFF00A735),
                              width: 1.5,
                            ),
                          ),
                          contentPadding: EdgeInsets.symmetric(
                            horizontal: 16.w,
                            vertical: 14.h,
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Friend code tidak boleh kosong';
                          }
                          if (value.trim().length != 5) {
                            return 'Friend code harus tepat 5 karakter';
                          }
                          return null;
                        },
                      ),
                    ],
                  ),
                ),
                actions: [
                  TextButton(
                    onPressed: isLoading
                        ? null
                        : () => Navigator.of(dialogContext).pop(),
                    child: Text(
                      'Batal',
                      style: TextStyle(
                        fontFamily: 'PlusJakartaSans',
                        color: Colors.white54,
                        fontSize: 14.sp,
                      ),
                    ),
                  ),
                  ElevatedButton(
                    onPressed: isLoading
                        ? null
                        : () {
                            if (formKey.currentState!.validate()) {
                              outerContext
                                  .read<ContactsCubit>()
                                  .addContactByFriendCode(codeController.text);
                            }
                          },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF00A735),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                      padding: EdgeInsets.symmetric(
                        horizontal: 20.w,
                        vertical: 10.h,
                      ),
                    ),
                    child: isLoading
                        ? SizedBox(
                            width: 18.w,
                            height: 18.w,
                            child: const CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 2,
                            ),
                          )
                        : Text(
                            'Tambahkan',
                            style: TextStyle(
                              fontFamily: 'PlusJakartaSans',
                              fontWeight: FontWeight.w700,
                              fontSize: 14.sp,
                            ),
                          ),
                  ),
                ],
              );
            },
          ),
        );
      },
    );
  }
}
