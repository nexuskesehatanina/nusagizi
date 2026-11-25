import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nusagizi/features/mother/note/domain/entities/medical_restriction_entity.dart';
import 'package:nusagizi/features/mother/note/domain/entities/priority_item_entity.dart';

enum AddPriorityMode {
  ingredients,
  cookingMethods,
  prohibitedIngredients,
  prohibitedSpices,
  prohibitedCookingMethods,
}

class AddPriorityBottomSheet extends StatefulWidget {
  final ValueChanged<PriorityItemEntity>? onAddPriorityItem;
  final ValueChanged<MedicalRestrictionEntity>? onAddRestriction;
  final String title;
  final String description;
  final AddPriorityMode mode;

  // For ingredients mode
  final List<String>? categories;
  final Map<String, List<String>>? categoryItems;
  final String? initialCategory;
  final ValueChanged<String>? onCategoryChanged;

  // For cooking methods mode
  final List<String>? cookingMethods;

  // For restrictions mode
  final List<String>? restrictionItems;
  final bool hasSearch;
  final String? searchHint;
  final int? maxSelection;

  const AddPriorityBottomSheet._({
    super.key,
    this.onAddPriorityItem,
    this.onAddRestriction,
    required this.title,
    required this.description,
    required this.mode,
    this.categories,
    this.categoryItems,
    this.initialCategory,
    this.onCategoryChanged,
    this.cookingMethods,
    this.restrictionItems,
    this.hasSearch = false,
    this.searchHint,
    this.maxSelection,
  });

  const AddPriorityBottomSheet.ingredients({
    Key? key,
    required ValueChanged<PriorityItemEntity> onAdd,
    required String title,
    required String description,
    required List<String> categories,
    required Map<String, List<String>> categoryItems,
    required String initialCategory,
    required ValueChanged<String> onCategoryChanged,
  }) : this._(
         key: key,
         onAddPriorityItem: onAdd,
         title: title,
         description: description,
         mode: AddPriorityMode.ingredients,
         categories: categories,
         categoryItems: categoryItems,
         initialCategory: initialCategory,
         onCategoryChanged: onCategoryChanged,
       );

  const AddPriorityBottomSheet.cookingMethods({
    Key? key,
    required ValueChanged<PriorityItemEntity> onAdd,
    required String title,
    required String description,
    required List<String> cookingMethods,
  }) : this._(
         key: key,
         onAddPriorityItem: onAdd,
         title: title,
         description: description,
         mode: AddPriorityMode.cookingMethods,
         cookingMethods: cookingMethods,
       );

  const AddPriorityBottomSheet.prohibitedIngredients({
    Key? key,
    required ValueChanged<MedicalRestrictionEntity> onAdd,
    required String title,
    required String description,
    required List<String> restrictionItems,
    required String searchHint,
    int? maxSelection,
  }) : this._(
         key: key,
         onAddRestriction: onAdd,
         title: title,
         description: description,
         mode: AddPriorityMode.prohibitedIngredients,
         restrictionItems: restrictionItems,
         hasSearch: true,
         searchHint: searchHint,
         maxSelection: maxSelection,
       );

  const AddPriorityBottomSheet.prohibitedSpices({
    Key? key,
    required ValueChanged<MedicalRestrictionEntity> onAdd,
    required String title,
    required String description,
    required List<String> restrictionItems,
    required String searchHint,
    int? maxSelection,
  }) : this._(
         key: key,
         onAddRestriction: onAdd,
         title: title,
         description: description,
         mode: AddPriorityMode.prohibitedSpices,
         restrictionItems: restrictionItems,
         hasSearch: true,
         searchHint: searchHint,
         maxSelection: maxSelection,
       );

  const AddPriorityBottomSheet.prohibitedCookingMethods({
    Key? key,
    required ValueChanged<MedicalRestrictionEntity> onAdd,
    required String title,
    required String description,
    required List<String> restrictionItems,
    int? maxSelection,
  }) : this._(
         key: key,
         onAddRestriction: onAdd,
         title: title,
         description: description,
         mode: AddPriorityMode.prohibitedCookingMethods,
         restrictionItems: restrictionItems,
         maxSelection: maxSelection,
       );

  @override
  State<AddPriorityBottomSheet> createState() => _AddPriorityBottomSheetState();
}

class _AddPriorityBottomSheetState extends State<AddPriorityBottomSheet> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  late String _selectedCategory;
  final Set<String> _selectedItems = {};

  @override
  void initState() {
    super.initState();
    if (widget.mode == AddPriorityMode.ingredients) {
      _selectedCategory = widget.initialCategory ?? widget.categories!.first;
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<String> get _filteredItems {
    List<String> items = [];

    switch (widget.mode) {
      case AddPriorityMode.cookingMethods:
        items = widget.cookingMethods ?? [];
        break;
      case AddPriorityMode.prohibitedCookingMethods:
      case AddPriorityMode.prohibitedIngredients:
      case AddPriorityMode.prohibitedSpices:
        items = widget.restrictionItems ?? [];
        break;
      case AddPriorityMode.ingredients:
        items = widget.categoryItems?[_selectedCategory] ?? [];
        break;
    }

    if (_searchQuery.isEmpty) return items;
    return items
        .where(
          (item) => item.toLowerCase().contains(_searchQuery.toLowerCase()),
        )
        .toList();
  }

  int get _totalItemsInCurrentCategory {
    switch (widget.mode) {
      case AddPriorityMode.cookingMethods:
        return widget.cookingMethods?.length ?? 0;
      case AddPriorityMode.prohibitedCookingMethods:
      case AddPriorityMode.prohibitedIngredients:
      case AddPriorityMode.prohibitedSpices:
        return widget.restrictionItems?.length ?? 0;
      case AddPriorityMode.ingredients:
        return widget.categoryItems?[_selectedCategory]?.length ?? 0;
    }
  }

  bool get _isSelectionMaxed {
    final max = widget.maxSelection;
    if (max == null) return false;
    return _selectedItems.length >= max;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.85,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
      ),
      child: Column(
        children: [
          _buildHandleBar(),
          _buildHeader(),
          _buildDescription(),
          SizedBox(height: 16.h),
          if (widget.mode == AddPriorityMode.ingredients ||
              widget.hasSearch) ...[
            _buildSearchField(),
            SizedBox(height: 12.h),
          ],
          if (widget.mode == AddPriorityMode.ingredients) ...[
            _buildCategoryTabs(),
            SizedBox(height: 12.h),
          ],
          _buildSelectedCount(),
          SizedBox(height: 8.h),
          _buildItemsGrid(),
          _buildBottomButton(),
        ],
      ),
    );
  }

  Widget _buildHandleBar() {
    return Container(
      margin: EdgeInsets.only(top: 12.h),
      width: 40.w,
      height: 4.h,
      decoration: BoxDecoration(
        color: const Color(0xFFD2D2D2),
        borderRadius: BorderRadius.circular(2.r),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: EdgeInsets.fromLTRB(20.w, 16.h, 20.w, 8.h),
      child: Row(
        children: [
          Text(
            widget.title,
            style: TextStyle(
              fontFamily: 'PlusJakartaSans',
              fontSize: 16.sp,
              fontWeight: FontWeight.w700,
              color: const Color(0xFF202020),
            ),
          ),
          const Spacer(),
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              width: 24.w,
              height: 24.w,
              decoration: BoxDecoration(
                color: const Color(0xFFF3F4F6),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: const Icon(
                Icons.close,
                size: 12,
                color: Color(0xFF909090),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDescription() {
    return Padding(
      padding: EdgeInsets.fromLTRB(20.w, 0, 20.w, 0),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          widget.description,
          textAlign: TextAlign.left,
          style: TextStyle(
            fontFamily: 'PlusJakartaSans',
            fontSize: 12.sp,
            fontWeight: FontWeight.w400,
            color: const Color(0xFF909090),
          ),
        ),
      ),
    );
  }

  Widget _buildSearchField() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Container(
        height: 44.h,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8.r),
          border: Border.all(color: const Color(0xFFD2D2D2)),
        ),
        child: TextField(
          controller: _searchController,
          textAlignVertical: TextAlignVertical.center,
          onChanged: (value) {
            setState(() {
              _searchQuery = value;
            });
          },
          decoration: InputDecoration(
            isDense: true,
            hintText:
                widget.searchHint ?? 'Cari bahan, contoh pisang atau tahu',
            hintStyle: TextStyle(
              fontFamily: 'PlusJakartaSans',
              fontSize: 12.sp,
              fontWeight: FontWeight.w400,
              color: const Color(0xFF909090),
            ),
            prefixIcon: Icon(
              Icons.search,
              size: 16.sp,
              color: const Color(0xFF909090),
            ),
            prefixIconConstraints: BoxConstraints(
              minWidth: 44.w,
              minHeight: 44.h,
            ),
            border: InputBorder.none,
            contentPadding: EdgeInsets.zero,
          ),
          style: TextStyle(
            fontFamily: 'PlusJakartaSans',
            fontSize: 14.sp,
            color: const Color(0xFF202020),
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryTabs() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Row(
        children: widget.categories!.map((category) {
          final isSelected = category == _selectedCategory;
          return Expanded(
            child: GestureDetector(
              onTap: () {
                setState(() {
                  _selectedCategory = category;
                  _searchQuery = '';
                  _searchController.clear();
                });
                widget.onCategoryChanged!(category);
              },
              child: Container(
                height: 32.h,
                margin: EdgeInsets.only(right: 8.w),
                decoration: BoxDecoration(
                  color: isSelected
                      ? const Color(0xFFE3F3E8)
                      : const Color(0xFFF5F5F5),
                  borderRadius: BorderRadius.circular(16.r),
                  border: Border.all(
                    color: isSelected
                        ? const Color(0xFF2BB673)
                        : const Color(0xFFE5E5E5),
                    width: 1.2,
                  ),
                ),
                alignment: Alignment.center,
                child: Text(
                  category,
                  style: TextStyle(
                    fontFamily: 'PlusJakartaSans',
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w500,
                    color: isSelected
                        ? const Color(0xFF2BB673)
                        : const Color(0xFF6A6A6A),
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildSelectedCount() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            '$_totalItemsInCurrentCategory pilihan',
            style: TextStyle(
              fontFamily: 'PlusJakartaSans',
              fontSize: 10.sp,
              fontWeight: FontWeight.w500,
              color: const Color(0xFF6A6A6A),
            ),
          ),
          Text(
            '${_selectedItems.length} dipilih',
            style: TextStyle(
              fontFamily: 'PlusJakartaSans',
              fontSize: 10.sp,
              fontWeight: FontWeight.w500,
              color: const Color(0xFF00A735),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildItemsGrid() {
    return Expanded(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 20.w,
            mainAxisSpacing: 16.h,
            childAspectRatio: 174 / 46,
          ),
          itemCount: _filteredItems.length,
          itemBuilder: (context, index) {
            final item = _filteredItems[index];
            final isSelected = _selectedItems.contains(item);
            final isDisabled = _isSelectionMaxed && !isSelected;

            return _buildGridItem(
              item: item,
              isSelected: isSelected,
              isDisabled: isDisabled,
              onTap: isDisabled
                  ? null
                  : () {
                      setState(() {
                        if (isSelected) {
                          _selectedItems.remove(item);
                        } else {
                          _selectedItems.add(item);
                        }
                      });
                    },
            );
          },
        ),
      ),
    );
  }

  Widget _buildGridItem({
    required String item,
    required bool isSelected,
    required bool isDisabled,
    required VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        decoration: BoxDecoration(
          color: isSelected
              ? const Color(0xFFE3F3E8)
              : isDisabled
              ? const Color(0xFFF5F5F5)
              : Colors.white,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(
            color: isSelected
                ? const Color(0xFF2BB673)
                : isDisabled
                ? const Color(0xFFE5E5E5)
                : const Color(0xFFE5E5E5),
            width: 1.2,
          ),
        ),
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(
              child: Text(
                item,
                style: TextStyle(
                  fontFamily: 'PlusJakartaSans',
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w500,
                  color: isSelected
                      ? const Color(0xFF2BB673)
                      : isDisabled
                      ? const Color(0xFF909090)
                      : const Color(0xFF202020),
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            _buildSelectionIndicator(
              isSelected: isSelected,
              isDisabled: isDisabled,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSelectionIndicator({
    required bool isSelected,
    required bool isDisabled,
  }) {
    return Container(
      width: 18.w,
      height: 18.w,
      margin: EdgeInsets.only(left: 8.w),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isSelected ? const Color(0xFF2BB673) : Colors.white,
        border: Border.all(
          color: isSelected
              ? const Color(0xFF2BB673)
              : isDisabled
              ? const Color(0xFFD2D2D2)
              : const Color(0xFFD2D2D2),
          width: 1.2,
        ),
      ),
      child: isSelected
          ? Icon(Icons.check, size: 12.sp, color: Colors.white)
          : null,
    );
  }

  Widget _buildBottomButton() {
    return Padding(
      padding: EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 24.h),
      child: SizedBox(
        width: double.infinity,
        height: 48.h,
        child: ElevatedButton(
          onPressed: _selectedItems.isEmpty ? null : _onConfirmPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: _selectedItems.isEmpty
                ? const Color(0xFFD2D2D2)
                : const Color(0xFF00A735),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8.r),
            ),
            elevation: 0,
          ),
          child: Text(
            'Selesai Memilih (${_selectedItems.length})',
            style: TextStyle(
              fontFamily: 'PlusJakartaSans',
              fontSize: 14.sp,
              fontWeight: FontWeight.w600,
              color: _selectedItems.isEmpty
                  ? const Color(0xFF909090)
                  : Colors.white,
            ),
          ),
        ),
      ),
    );
  }

  void _onConfirmPressed() {
    for (final item in _selectedItems) {
      if (widget.mode == AddPriorityMode.ingredients ||
          widget.mode == AddPriorityMode.cookingMethods) {
        final priorityItem = PriorityItemEntity(
          id: _generateId(item),
          name: item,
          quantity: widget.mode == AddPriorityMode.ingredients ? 1 : 0,
        );
        widget.onAddPriorityItem?.call(priorityItem);
      } else {
        final restrictionItem = MedicalRestrictionEntity(
          id: _generateId(item),
          type: widget.mode == AddPriorityMode.prohibitedIngredients
              ? 'pantangan'
              : widget.mode == AddPriorityMode.prohibitedSpices
              ? 'bumbu'
              : 'cara_masak',
          restrictionName: item,
        );
        widget.onAddRestriction?.call(restrictionItem);
      }
    }
    Navigator.pop(context);
  }

  String _generateId(String item) {
    return DateTime.now().millisecondsSinceEpoch.toString() +
        item.hashCode.toString();
  }
}
