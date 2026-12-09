import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/app_theme.dart';
import '../../../../core/utils/functions/build_error_bar.dart';
import '../../../../core/utils/text_styles.dart';
import '../../../../core/utils/widgets/custom_button.dart';
import '../../../../generated/l10n.dart';
import '../../domain/entities/product_review_entity.dart';
import '../cubits/add_review_cubit/add_review_cubit.dart';
import 'star_rating_picker.dart';

/// Sheet content: star picker, optional comment and the submit button.
class WriteReviewForm extends StatefulWidget {
  const WriteReviewForm({super.key, required this.productId, this.existing});

  final String productId;
  final ProductReviewEntity? existing;

  @override
  State<WriteReviewForm> createState() => _WriteReviewFormState();
}

class _WriteReviewFormState extends State<WriteReviewForm> {
  late int _rating = widget.existing?.rating ?? 0;
  late final _commentController =
      TextEditingController(text: widget.existing?.comment ?? '');

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_rating == 0) {
      showSnackBar(context, S.of(context).chooseRatingFirst,
          type: AppSnackBarType.error);
      return;
    }
    FocusScope.of(context).unfocus();
    context.read<AddReviewCubit>().submit(
          productId: widget.productId,
          rating: _rating,
          comment: _commentController.text,
        );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return BlocConsumer<AddReviewCubit, AddReviewState>(
      listener: (context, state) {
        if (state is AddReviewSuccess) Navigator.pop(context, true);
        if (state is AddReviewFailure) {
          showSnackBar(context, state.message, type: AppSnackBarType.error);
        }
      },
      builder: (context, state) => Padding(
        // Lift the sheet above the keyboard.
        padding: EdgeInsets.fromLTRB(
            20, 0, 20, MediaQuery.viewInsetsOf(context).bottom + 20),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                widget.existing == null
                    ? S.of(context).writeReview
                    : S.of(context).editReview,
                style: TextStyles.textStyle19Bold,
              ),
              const SizedBox(height: 6),
              Text(
                S.of(context).tapToRate,
                style: TextStyles.textStyle13Regular
                    .copyWith(color: colors.onSurfaceVariant),
              ),
              const SizedBox(height: 14),
              StarRatingPicker(
                rating: _rating,
                onChanged: (value) => setState(() => _rating = value),
              ),
              const SizedBox(height: 20),
              TextField(
                controller: _commentController,
                minLines: 3,
                maxLines: 5,
                maxLength: 500,
                textCapitalization: TextCapitalization.sentences,
                decoration: InputDecoration(hintText: S.of(context).reviewHint),
              ),
              const SizedBox(height: 12),
              CustomButton(
                text: S.of(context).submitReview,
                icon: Icons.send_rounded,
                isLoading: state is AddReviewLoading,
                onPressed: _submit,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
