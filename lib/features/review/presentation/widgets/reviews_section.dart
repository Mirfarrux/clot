import 'package:clot/core/app/recources/styles/app_color.dart';
import 'package:clot/features/review/presentation/bloc/review_bloc.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ReviewsSection extends StatefulWidget {
  final String productId;
  const ReviewsSection({super.key, required this.productId});

  @override
  State<ReviewsSection> createState() => _ReviewsSectionState();
}

class _ReviewsSectionState extends State<ReviewsSection> {
  bool _expanded = false;
  bool _showAddForm = false;
  int _selectedRating = 5;
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggleExpanded() {
    setState(() => _expanded = !_expanded);
    if (_expanded) {
      context.read<ReviewBloc>().add(SubscribeReviewsEvent(widget.productId));
    } else {
      context.read<ReviewBloc>().add(UnsubscribeReviewsEvent());
    }
  }

  void _submit() {
    final comment = _controller.text.trim();
    if (_selectedRating == 0 || comment.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('please_provide'.tr())));
      return;
    }
    context.read<ReviewBloc>().add(
      AddReviewEvent(widget.productId, _selectedRating, comment),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 12.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          InkWell(
            borderRadius: BorderRadius.circular(10.r),
            onTap: _toggleExpanded,
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 5.w),
              child: Row(
                children: [
                  Text(
                    "review".tr(),
                    style: TextStyle(
                      fontSize: 20.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(width: 10.w),
                  BlocBuilder<ReviewBloc, ReviewState>(
                    builder: (context, state) {
                      final count = state is ReviewLoaded
                          ? state.reviews.length
                          : 0;
                      return Text(
                        '($count)',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15.sp,
                        ),
                      );
                    },
                  ),
                  Spacer(),
                  Icon(
                    _expanded
                        ? Icons.keyboard_arrow_up
                        : Icons.keyboard_arrow_down,
                    size: 28.sp,
                  ),
                ],
              ),
            ),
          ),
          if (_expanded)
            BlocConsumer<ReviewBloc, ReviewState>(
              listener: (context, state) {
                if (state is ReviewAdded) {
                  _controller.clear();
                  setState(() {
                    _showAddForm = false;
                    _selectedRating = 5;
                  });
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('added_success'.tr()),
                      backgroundColor: AppColors.deepPurple,
                    ),
                  );
                } else if (state is ReviewError) {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text(state.message)));
                }
              },
              builder: (context, state) {
                if (state is ReviewLoading) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state is ReviewLoaded) {
                  final reviews = state.reviews;
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (reviews.isEmpty)
                        Padding(
                          padding: EdgeInsets.symmetric(vertical: 12.h),
                          child: Text(
                            'no_reviews'.tr(),
                            style: TextStyle(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        )
                      else
                        ListView.separated(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: reviews.length,
                          separatorBuilder: (_, __) =>
                              Divider(color: AppColors.black54),
                          itemBuilder: (context, idx) {
                            final r = reviews[idx];
                            final formatted = DateFormat(
                              'MMM d, yyyy',
                            ).format(r.createdAt);
                            return Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(15.r),
                                color: AppColors.mainGrey,
                              ),
                              padding: EdgeInsets.all(10.w),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  ClipOval(
                                    child: CachedNetworkImage(
                                      imageUrl:
                                          r.userImage ??
                                          'https://cdn-icons-png.flaticon.com/512/847/847969.png',
                                      width: 40.w,
                                      height: 40.w,
                                      fit: BoxFit.cover,
                                      errorWidget: (_, __, ___) =>
                                          Icon(Icons.person),
                                    ),
                                  ),
                                  SizedBox(width: 10.w),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              r.userName,
                                              style: TextStyle(
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                            Text(
                                              formatted,
                                              style: TextStyle(
                                                fontSize: 12.sp,
                                                color: AppColors.grey,
                                              ),
                                            ),
                                          ],
                                        ),
                                        SizedBox(height: 5.h),
                                        Row(
                                          children: List.generate(
                                            5,
                                            (i) => Icon(
                                              i < r.rating
                                                  ? Icons.star
                                                  : Icons.star_border,
                                              size: 16.sp,
                                              color: AppColors.amber,
                                            ),
                                          ),
                                        ),
                                        SizedBox(height: 5.h),
                                        Text(
                                          r.comment,
                                          style: TextStyle(
                                            fontSize: 13.sp,
                                            color: AppColors.black54,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      SizedBox(height: 30.h),
                      Row(
                        children: [
                          ElevatedButton.icon(
                            onPressed: () =>
                                setState(() => _showAddForm = !_showAddForm),
                            icon: Icon(
                              Icons.add_comment,
                              color: AppColors.mainWhite,
                            ),
                            label: Text(
                              _showAddForm ? 'cancel'.tr() : 'add_review'.tr(),
                              style: TextStyle(
                                color: AppColors.mainWhite,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.mainPurple,
                              padding: EdgeInsets.symmetric(
                                horizontal: 15.w,
                                vertical: 10.h,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10.r),
                              ),
                            ),
                          ),
                          SizedBox(width: 15.w),
                          if (reviews.isNotEmpty)
                            Text(
                              '${'average'.tr()}: ${_avgRating(reviews).toStringAsFixed(1)} ⭐',
                              style: TextStyle(
                                color: Colors.black54,
                                fontSize: 15.sp,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                        ],
                      ),
                      if (_showAddForm) _buildAddForm(),
                    ],
                  );
                } else if (state is ReviewError) {
                  return Text('Error: ${state.message}');
                } else {
                  return const SizedBox.shrink();
                }
              },
            ),
        ],
      ),
    );
  }

  double _avgRating(List reviews) {
    if (reviews.isEmpty) return 0;
    final sum = reviews.fold<int>(0, (prev, r) => prev + (r.rating as int));
    return sum / reviews.length;
  }

  Widget _buildAddForm() {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 15.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'your_rating'.tr(),
            style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16.sp),
          ),
          Row(
            children: List.generate(5, (i) {
              final idx = i + 1;
              return IconButton(
                onPressed: () => setState(() => _selectedRating = idx),
                icon: Icon(
                  idx <= _selectedRating ? Icons.star : Icons.star_border,
                  color: AppColors.amber,
                ),
              );
            }),
          ),
          SizedBox(height: 10.h),
          TextField(
            controller: _controller,
            maxLines: 3,
            decoration: InputDecoration(
              hintText: 'write_hint'.tr(),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10.r),
              ),
            ),
          ),
          SizedBox(height: 15.h),
          Row(
            children: [
              ElevatedButton.icon(
                onPressed: _submit,
                icon: Icon(Icons.send, color: AppColors.mainWhite),
                label: Text(
                  'send'.tr(),
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: AppColors.mainWhite,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.mainPurple,
                  padding: EdgeInsets.symmetric(
                    horizontal: 20.w,
                    vertical: 10.h,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                ),
              ),
              SizedBox(width: 20.w),
              OutlinedButton(
                onPressed: () {
                  _controller.clear();
                  setState(() {
                    _selectedRating = 5;
                    _showAddForm = false;
                  });
                },
                child: Text('cancel'.tr()),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
